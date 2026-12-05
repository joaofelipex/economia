var N=2000,T=120;
var BASE={inc:3500,sobra:.15,debt:9000,r:.09,hair:.35,r2:.03,payS:.5,saveS:.3,auto:.92,reserve:.3,ps:.05,shock:.3,vol:.06,fee:.2,rt:.008};
function rng32(a){return function(){a|=0;a=a+0x6D2B79F5|0;var t=Math.imul(a^a>>>15,1|a);t=t+Math.imul(t^t>>>7,61|t)^t;return((t^t>>>14)>>>0)/4294967296}}
function gauss(f){var u=0;while(u===0)u=f();return Math.sqrt(-2*Math.log(u))*Math.cos(2*Math.PI*f())}
function sim(p,seed,ti){
  var rb=0,f=rng32(seed),y0=p.inc,E=y0*(1-p.sobra),D0=p.debt,L=null;
  var S_=new Float32Array((T+1)*N),M_=new Float32Array((T+1)*N),exS=[],exM=[];
  for(var i=0;i<N;i++){
    var rec=(i===ti);
    if(rec)L={y:[y0],shock:[0],fee:[0],pay:[0],inv:[0],res:[0],draw:[0],newd:[0],Dm:[],Am:[],Ds:[],As:[],iS:[0],iM:[0],gain:[0]};
    var x=0,Ds=D0,As=0,cumS=0,Dm=D0*(1-p.hair),cumM=0,Am=0,eS=Infinity,eM=Infinity;
    S_[i]=-Ds;M_[i]=Am-Dm;
    if(rec){L.Dm[0]=Dm;L.Am[0]=Am;L.Ds[0]=Ds;L.As[0]=As}
    for(var t=1;t<=T;t++){
      x=0.85*x+p.vol*Math.sqrt(1-0.7225)*gauss(f);var y=y0*Math.exp(x);
      var S=f()<p.ps?p.shock*y0*(0.5+f()):0,F=y-E-S;
      var Dp=Ds;Ds=Ds*(1+p.r);var cap=2*(D0+cumS);if(Ds>cap)Ds=cap;var iS=Math.max(0,Ds-Dp);
      if(F>=0){if(Ds>0.5){Ds-=Math.min(Ds,p.payS*F)}else{As+=p.saveS*F}}
      else{var nd=-F,u=Math.min(As,nd);As-=u;nd-=u;if(nd>0){Ds+=nd;cumS+=nd}}
      As*=1+p.rt;
      var Dq=Dm;Dm=Dm*(1+p.r2);var capM=2*(D0*(1-p.hair)+cumM);if(Dm>capM)Dm=capM;var iM=Math.max(0,Dm-Dq);
      var fee=p.fee*Math.max(0,iS-iM),Fm=F-fee,a=0,pm=0,al=0,u2=0,nd2=0;
      if(Fm>=0){al=p.auto*Fm;var tg=p.reserve*y0;if(Am<tg){a=Math.min(al,tg-Am);Am+=a;al-=a}
        if(Dm>0.5){pm=Math.min(Dm,al);Dm-=pm;al-=pm}Am+=al}
      else{nd2=-Fm;u2=Math.min(Am,nd2);Am-=u2;nd2-=u2;if(nd2>0){Dm+=nd2;cumM+=nd2}}
      var gain=Am*p.rt;Am+=gain;
      S_[t*N+i]=As-Ds;M_[t*N+i]=Am-Dm;
      if(eS===Infinity&&As-Ds>=0)eS=t;if(eM===Infinity&&Am-Dm>=0)eM=t;
      if(rec){L.y[t]=y;L.shock[t]=S;L.fee[t]=fee;L.pay[t]=pm;L.inv[t]=al;L.res[t]=a;L.draw[t]=u2;L.newd[t]=nd2;L.Dm[t]=Dm;L.Am[t]=Am;L.Ds[t]=Ds;L.As[t]=As;L.iS[t]=iS;L.iM[t]=iM;L.gain[t]=gain}
    }
    exS.push(eS);exM.push(eM);if(cumM>0)rb++;
  }
  var exMi=exM.slice();
  function q(a){var o=[];for(var t=0;t<=T;t++){var c=Array.prototype.slice.call(a,t*N,(t+1)*N).sort(function(a,b){return a-b});o.push([c[Math.floor(N*.1)],c[Math.floor(N*.5)],c[Math.floor(N*.9)]])}return o}
  var qs=q(S_),qm=q(M_);
  exS.sort(function(a,b){return a-b});exM.sort(function(a,b){return a-b});
  function share(a,m){var c=0;for(var i=0;i<N;i++)if(a[i]<=m)c++;return c/N}
  return{qs:qs,qm:qm,medS:exS[N>>1],medM:exM[N>>1],e36M:share(exM,36),e36S:share(exS,36),M:M_,exMi:exMi,L:L,rb:rb/N};
}
function pick(res){
  var med=res.qm.map(function(q){return q[1]}),best=-1,bd=1e30;
  for(var i=0;i<N;i++){
    if(res.exMi[i]!==res.medM)continue;
    var d=0;for(var t=0;t<=T;t++){var e=res.M[t*N+i]-med[t];d+=e*e}
    if(d<bd){bd=d;best=i}
  }
  return best;
}
if(typeof module!=='undefined')module.exports={sim:sim,pick:pick,BASE:BASE,N:N,T:T};
