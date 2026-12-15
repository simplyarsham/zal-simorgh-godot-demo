// Run with Node to rebuild the original, deterministic First Nest cues.
import {mkdirSync,writeFileSync} from "node:fs"
const folder=new URL("../alborz/pack1/sfx/",import.meta.url)
mkdirSync(folder,{recursive:true})
const rate=32000, tau=Math.PI*2, {sin,exp,pow}=Math
let seed=2409
function sound(name,length,sample,level=.72){
 const count=Math.floor(rate*length), buf=Buffer.alloc(44+count*2)
 buf.write("RIFF");buf.writeUInt32LE(buf.length-8,4);buf.write("WAVEfmt ",8)
 buf.writeUInt32LE(16,16);buf.writeUInt16LE(1,20);buf.writeUInt16LE(1,22)
 buf.writeUInt32LE(rate,24);buf.writeUInt32LE(rate*2,28);buf.writeUInt16LE(2,32)
 buf.writeUInt16LE(16,34);buf.write("data",36);buf.writeUInt32LE(count*2,40)
 let peak=.001, low=0, mid=0
 const data=new Float32Array(count)
 for(let i=0;i<count;i++){
  const t=i/rate
  seed=(Math.imul(seed,1664525)+1013904223)>>>0
  const n=seed/2147483648-1
  low+=.032*(n-low);mid+=.26*(n-mid)
  const value=sample(t,mid-low,low,n-mid)*Math.min(1,t*500,(length-t)*25)
  data[i]=value;peak=Math.max(peak,Math.abs(value))
 }
 for(let i=0;i<count;i++)buf.writeInt16LE(Math.round(data[i]*level*32767/peak),44+2*i)
 writeFileSync(new URL(name+".wav",folder),buf)
}
const pulse=(t,center,r)=>exp(-pow((t-center)/r,2))
for(const [id,f] of [["low",392],["high",587.33]]){
 const modes=[[.5,.18,2],[1,1,1.9],[1.003,.24,2.4],[1.207,.36,3.8],[1.502,.36,2.9],[2.013,.48,3.7],[2.66,.25,6],[3.77,.16,8],[5.19,.13,11]]
 sound("bell_"+id,2.35,(t,m,l,h)=>modes.reduce((a,[ratio,g,k])=>a+sin(t*tau*f*ratio)*g*exp(-k*t),0)+(.4*h+m)*exp(-t*95),.83)
}
sound("ibex",.92,(t,m,l)=>{
 const p=tau*(221*t+39*t*t-49*t*t*t)+.64*sin(49*t)+.14*sin(94*t)
 return (sin(p)+.68*sin(2*p)+.48*sin(3*p)+.33*sin(5*p)+.42*m)*(1+.23*sin(49*t))*pulse(t,.38,.25)+l*pulse(t,.11,.08)
})
sound("snort",.65,(t,m,l,h)=>(2.4*l+.35*m+.04*h)*(1+.32*sin(119*t))*pulse(t,.24,.14)+1.2*l*pulse(t,.46,.095))
sound("boar",.73,(t,m,l)=>{
 const p=tau*(104*t-33*t*t)+.5*sin(t*63)
 return (sin(p)+.6*sin(2*p)+.46*sin(4*p)+2*l+.42*m)*(pulse(t,.16,.09)+.82*pulse(t,.42,.13))*(1+.35*sin(t*182))
})
sound("frog",.81,(t,m)=>{
 const p=tau*(242*t+105*t*t-132*t*t*t)
 return (sin(p)+.6*sin(p*2)+.32*sin(p*4)+.14*m)*pow(.55+.45*sin(tau*24*t),2)*(pulse(t,.22,.13)+.6*pulse(t,.5,.13))
})
sound("moth",.52,(t,m,l,h)=>(m+.18*h+.4*l)*pow(.5+.5*sin(t*86),3)*pulse(t,.23,.17),.47)
sound("spider",.45,(t,m,l,h)=>(.6*h+m+sin(tau*1870*t))*(pulse(t,.04,.01)+pulse(t,.116,.009)+pulse(t,.18,.012))+.22*sin(tau*1317*t)*exp(-8*t),.55)
sound("roller",.81,(t,m,l)=>(m+3*l+sin(tau*97*t))*pow(.5+.5*sin(tau*(7*t+7*t*t)),4)*pulse(t,.35,.27))
sound("hoof",.19,(t,m,l)=>(sin(tau*(172*t-324*t*t))+2*l+.6*m)*exp(-32*t)+m*pulse(t,.063,.014),.61)
sound("crack",.46,(t,m,l,h)=>(.42*h+2*m+3*l)*(exp(-42*t)+.62*pulse(t,.115,.028)+.33*pulse(t,.235,.044))+.46*sin(tau*(323*t-290*t*t))*exp(-14*t))
sound("chirp",.48,t=>sin(tau*(1430*t+1730*t*t)+.54*sin(92*t))*(pulse(t,.08,.04)+.72*pulse(t,.24,.045)),.39)
sound("wing",.9,(t,m,l)=>(3*l+.57*m)*(pulse(t,.15,.1)+.67*pulse(t,.45,.16)),.52)
