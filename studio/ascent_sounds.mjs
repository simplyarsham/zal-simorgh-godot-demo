// Run with Node to rebuild the original, deterministic Alborz cues.
import {mkdirSync,writeFileSync} from "node:fs"
const folder=new URL("../alborz/pack1/ascent_audio/",import.meta.url)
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
// Soft cloth and stone transients, with a damped plucked string for air cues.
const pluck=(t,f)=>t<0?0:(1-exp(-180*t))*(sin(tau*f*t)+.34*sin(tau*f*2.003*t)*exp(-9*t)+.14*sin(tau*f*3.012*t))*exp(-7*t)
sound("leap",.32,(t,m,l)=>m*pulse(t,.05,.04)+l*2*pulse(t,.025,.02)+.08*sin(tau*(155*t+385*t*t))*pulse(t,.085,.06),.32)
sound("rise",.55,(t,m,l)=>.2*pluck(t,392)+.16*pluck(t-.057,587)+m*pulse(t,.11,.07)+l*pulse(t,.07,.07),.33)
sound("rush",.38,(t,m,l,h)=>(m+l*1.6+.12*h)*(pulse(t,.075,.05)+.26*pulse(t,.175,.1))+.12*sin(640*t-700*t*t)*pulse(t,.1,.07),.46)
sound("land",.22,(t,m,l)=>l*2*pulse(t,.04,.034)+m*exp(-22*t)+.18*sin(510*t)*exp(-35*t),.41)
sound("grit",.23,(t,m,l,h)=>(m+.18*h+l*2)*(pulse(t,.024,.016)+.36*pulse(t,.085,.03)),.29)
sound("break",.58,(t,m,l,h)=>(l*3+m+.12*h)*(pulse(t,.03,.017)+.50*pulse(t,.113,.025)+.62*pulse(t,.22,.11)),.52)
sound("feather",.77,(t,m)=>pluck(t,587)+.75*pluck(t-.055,880)+.38*pluck(t-.12,1174)+m*exp(-13*t),.32)
sound("flower",1.14,t=>pluck(t,392)+pluck(t-.125,493.88)+pluck(t-.24,587)+.46*pluck(t-.32,880),.36)
sound("spring",.6,(t,m,l)=>2*l*pulse(t,.04,.04)+m*pulse(t,.09,.07)+.18*pluck(t-.07,293.66)+.14*pluck(t-.115,440),.4)
sound("scatter",.7,(t,m,l,h)=>(m+.09*h+l*2)*pulse(t,.084,.085)+.23*pluck(t,294)+.2*pluck(t-.07,220)+.2*pluck(t-.14,147),.48)
sound("return",.71,(t,m)=>pluck(t,293.66)+.62*pluck(t-.09,440)+m*exp(-9*t),.26)
sound("step",.13,(t,m,l,h)=>(m+.08*h+2*l)*pulse(t,.023,.02),.18)
sound("select",.32,t=>pluck(t,523)*exp(-5*t),.2)

