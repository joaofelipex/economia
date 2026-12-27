"""Gera os EPUB das apostilas CFA Nível I (HTML do Typst, com fórmulas em MathML).

Uso (raiz do repositório):  python cfa_nivel1/epub.py [completo|simulado|01..10|tudo]
Requer: pip install typst lxml
"""
import base64, copy, hashlib, os, sys, uuid, zipfile
from concurrent.futures import ProcessPoolExecutor
os.environ["TYPST_FEATURES"] = "html"
import typst
from lxml import etree, html as lhtml
from compilar import AQUI, RAIZ, TOPICOS, corpo, partes

XHTML, MATHML = "http://www.w3.org/1999/xhtml", "http://www.w3.org/1998/Math/MathML"
DATA = "2026-12-27T00:00:00Z"
CSS = """body{font-family:serif;line-height:1.45;color:#1c1f26}
h1,h2,h3,h4,h5{font-family:sans-serif;color:#1f3a5f;line-height:1.2;page-break-after:avoid;text-align:left}
h2{border-bottom:2px solid #b8902f;padding-bottom:.3em}h3{border-left:4px solid #b8902f;padding-left:.4em}
.caixa{border-top:3px solid;padding:.5em .7em;margin:1em 0}
.caixa-titulo{font-family:sans-serif;font-weight:bold;font-size:.8em;text-transform:uppercase;letter-spacing:.04em}
table{border-collapse:collapse;width:100%;font-size:.85em;margin:1em 0}
th,td{border-bottom:1px solid #ccc;padding:.3em .4em;text-align:left;vertical-align:top}
th{border-top:2px solid #1f3a5f;background:#f1f4f9}
figure{margin:1em 0;text-align:center}img{max-width:100%;height:auto}figcaption{font-size:.85em;color:#555}
.questao{margin:1em 0}.alt{margin-left:1.6em}.gabarito{margin:.7em 0;font-size:.95em}
.capa{text-align:center;margin-top:20%}.aviso{font-size:.75em;color:#555;margin-top:4em}
"""
AVISO = ("Material de estudo independente, com texto, exemplos e questões originais. O CFA Institute não endossa, não promove "
         "nem garante a exatidão ou a qualidade deste material. CFA® e Chartered Financial Analyst® são marcas registradas do CFA Institute.")

def esc(s): return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
def pagina(titulo, corpo_xml):
    return (f'<?xml version="1.0" encoding="utf-8"?>\n<!DOCTYPE html>\n<html xmlns="{XHTML}" xmlns:epub="http://www.idpf.org/2007/ops" lang="pt-BR" xml:lang="pt-BR">'
            f'<head><meta charset="utf-8"/><title>{esc(titulo)}</title><link rel="stylesheet" href="estilo.css"/></head><body>{corpo_xml}</body></html>')

def gera(titulo, conteudo, destino):
    fonte = ('#import "estilo.typ": *\n#set text(lang: "pt", region: "br")\n#set figure(supplement: "Figura")\n'
             '#show math.equation.where(block: false): set math.frac(style: "horizontal")\n'
             # a exportação MathML descarta overline: vira acento, para a barra de média não sumir
             '#show align: it => it.body\n'  # senão o conteúdo centralizado é descartado
             '#show math.overline: it => math.accent(it.body, "\\u{0305}")\n' + conteudo)
    arq = AQUI / f"_epub_{destino.stem}.typ"; arq.write_text(fonte)
    try:
        bruto = typst.compile(str(arq), root=str(RAIZ), format="html", sys_inputs={"epub": "sim"}).decode()
    finally:
        arq.unlink()
    doc = lhtml.fromstring(bruto.encode(), parser=lhtml.HTMLParser(encoding="utf-8", huge_tree=True))
    imagens = {}
    for img in doc.iter("img"):
        cab, dado = img.get("src").split(",", 1)
        b = base64.b64decode(dado); ext = "svg" if "svg" in cab else "png"
        nome = f"img/{hashlib.sha1(b).hexdigest()[:16]}.{ext}"; imagens[nome] = b
        img.set("src", nome); img.set("alt", img.get("alt") or "Figura"); img.attrib.pop("style", None)

    # um arquivo por assunto (h2) e por módulo (h3 "Módulo ...", sessões do simulado)
    caps = []; atual = None
    def novo(t, nivel):
        nonlocal atual
        atual = {"titulo": t, "nivel": nivel, "els": [], "arq": f"c{len(caps) + 1:03d}.xhtml"}; caps.append(atual)
    for el in doc.find("body"):
        t = el.text_content().strip() if el.tag in ("h2", "h3") else ""
        if el.tag == "h2": novo(t, 1)
        elif el.tag == "h3" and (t.startswith(("Módulo", "Formulário", "Session", "Gabarito comentado da", "Chave"))): novo(t, 2)
        if atual is None: novo(titulo, 1)
        atual["els"].append(el)

    def xml(el):
        novo_el = etree.Element(f"{{{MATHML if el.tag == 'math' else XHTML}}}{el.tag}", nsmap={None: MATHML if el.tag == "math" else XHTML})
        def copia(o, d, ns):
            d.text = o.text
            for k, v in o.attrib.items():
                if k == "xml:lang" or k.startswith("xmlns"): continue
                if k == "displaystyle" and d.tag != f"{{{MATHML}}}mstyle":  # só mstyle e math aceitam no EPUB
                    if d.tag != f"{{{MATHML}}}math": d.set("style", "math-style:" + ("normal" if v == "true" else "compact")); continue
                d.set(k, v)
                if k == "lang": d.set("{http://www.w3.org/XML/1998/namespace}lang", v)
            for f in o:
                if not isinstance(f.tag, str): continue
                n = MATHML if f.tag == "math" else ns
                x = etree.SubElement(d, f"{{{n}}}{f.tag}", nsmap={None: n} if n != ns else None)
                copia(f, x, n); x.tail = f.tail
        copia(el, novo_el, MATHML if el.tag == "math" else XHTML)
        return etree.tostring(novo_el, encoding="unicode")

    arquivos = {"capa.xhtml": pagina(titulo, f'<div class="capa"><h1>{esc(titulo)}</h1><p>CFA Nível I · programa de 2027</p><p class="aviso">{esc(AVISO)}</p></div>')}
    mathml = set()
    for c in caps:
        s = "".join(xml(e) for e in c["els"]); arquivos[c["arq"]] = pagina(c["titulo"], s)
        if "<math" in s: mathml.add(c["arq"])
    itens = []; aberto = False
    for c in caps:
        link = f'<li><a href="{c["arq"]}">{esc(c["titulo"])}</a>'
        if c["nivel"] == 1:
            if aberto: itens.append("</ol></li>")
            elif itens: itens.append("</li>")
            itens.append(link); aberto = False
        elif not aberto: itens.append("<ol>" + link + "</li>"); aberto = True
        else: itens.append(link + "</li>")
    itens.append("</ol></li>" if aberto else "</li>")
    arquivos["nav.xhtml"] = pagina("Sumário", f'<nav epub:type="toc" id="toc"><h2>Sumário</h2><ol>{"".join(itens)}</ol></nav>')

    ident = f"urn:uuid:{uuid.uuid5(uuid.NAMESPACE_URL, 'cfa-nivel1/' + destino.stem)}"
    man = ['<item id="nav" href="nav.xhtml" media-type="application/xhtml+xml" properties="nav"/>', '<item id="css" href="estilo.css" media-type="text/css"/>',
           '<item id="capa" href="capa.xhtml" media-type="application/xhtml+xml"/>']
    for c in caps:
        p = ' properties="mathml"' if c["arq"] in mathml else ""
        man.append(f'<item id="{c["arq"][:4]}" href="{c["arq"]}" media-type="application/xhtml+xml"{p}/>')
    for i, n in enumerate(imagens):
        man.append(f'<item id="i{i}" href="{n}" media-type="{"image/svg+xml" if n.endswith("svg") else "image/png"}"/>')
    ordem = ["capa", "nav"] + [c["arq"][:4] for c in caps]
    opf = ('<?xml version="1.0" encoding="utf-8"?>\n<package xmlns="http://www.idpf.org/2007/opf" version="3.0" unique-identifier="id">'
           f'<metadata xmlns:dc="http://purl.org/dc/elements/1.1/"><dc:identifier id="id">{ident}</dc:identifier><dc:title>{esc(titulo)}</dc:title>'
           f'<dc:language>pt-BR</dc:language><dc:creator>Felipe</dc:creator><meta property="dcterms:modified">{DATA}</meta></metadata>'
           f'<manifest>{"".join(man)}</manifest><spine>{"".join(f"<itemref idref={chr(34)}{i}{chr(34)}/>" for i in ordem)}</spine></package>')
    with zipfile.ZipFile(destino, "w", zipfile.ZIP_DEFLATED) as z:
        z.writestr("mimetype", "application/epub+zip", compress_type=zipfile.ZIP_STORED)
        z.writestr("META-INF/container.xml", '<?xml version="1.0"?><container version="1.0" xmlns="urn:oasis:names:tc:opendocument:xmlns:container"><rootfiles><rootfile full-path="OEBPS/c.opf" media-type="application/oebps-package+xml"/></rootfiles></container>')
        z.writestr("OEBPS/c.opf", opf); z.writestr("OEBPS/estilo.css", CSS)
        for n, s in arquivos.items(): z.writestr("OEBPS/" + n, s)
        for n, b in imagens.items(): z.writestr("OEBPS/" + n, b)
    return f"{destino.name}: {len(caps)} capítulos, {len(imagens)} imagens"

def constroi(alvo):
    if alvo == "simulado":
        return gera("CFA Nível I · Simulado Completo", '#include "simulado.typ"\n', AQUI / "apostila_11_simulado.epub")
    if alvo == "completo":
        c = ('#include "prefacio.typ"\n' + "\n".join(corpo(t, False) for t in TOPICOS) + '\n#include "simulado.typ"\n= Glossário geral\n'
             + "#glossario(" + " + ".join(f"d{t[0]}{k}.glossario-itens" for t in TOPICOS for k in partes(t)) + ", titulo: false)\n")
        return gera("CFA Nível I: Curso Completo", c, RAIZ / "cfa_nivel1_completo.epub")
    t = next(t for t in TOPICOS if t[0] == alvo)
    return gera(f"CFA Nível I · {t[2]}", corpo(t), AQUI / f"apostila_{t[1]}.epub")

if __name__ == "__main__":
    a = sys.argv[1] if len(sys.argv) > 1 else "tudo"
    alvos = ["completo", "simulado"] + [t[0] for t in TOPICOS] if a == "tudo" else [a]
    with ProcessPoolExecutor(4) as ex:
        for x in ex.map(constroi, alvos): print(x)
