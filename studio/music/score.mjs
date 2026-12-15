// Original Alborz score. Run with Node.js. Uses no external samples or libraries.
import { writeFileSync } from 'node:fs'
const rate = 24000, tau = 2*Math.PI
const {sin,exp,min,max,pow,sqrt} = Math
let seed=778, left,right,frames,unit,root,scale
function noise(){ seed=(Math.imul(seed,1664525)+1013904223)>>>0; return seed/2147483648-1 }
const Hz = midi => 440 * 2**((midi-69)/12)
const pitch = d => root + scale[(d%7+7)%7] + 12*Math.floor(d/7)
const decays = {
  // Partial levels, decay rate, stretch tuning, hammer time, paired courses
  felt:[[1,.43,.22,.115,.06,.021,.015],1.22,.00018,.008,1.0021],
  lute:[[.87,.55,.21,.23,.04,.16,.08,.04,.08,.04],2.65,.00005,.003,1.004],
  glass:[[.8,.4,.19,.035,.15,.07,.045],1.65,.00039,.002,1.0053]
}
function voice(kind, offset, degree, duration, level, pan=0, cents=0) {
  const hz=Hz(pitch(degree)+cents/100), w=hz*tau/rate
  const start=Math.round((offset*unit+noise()*.009)*rate)+frames
  let body=duration*unit
  const pluck=decays[kind], bowed=kind==='bow', reed=kind==='reed'
  const release=pluck ? .62 : bowed ? 1.16 : .36
  const n=Math.floor((body+release)*rate)
  const data=new Float32Array(n)
  if (pluck){
    const [amps,k,stretch,hit,course]=pluck
    for(let i=0;i<amps.length;i++) {
      const h=i+1, omega=w*h*sqrt(1+stretch*h*h)
      if(omega>2.76) break
      let level=amps[i], fall=exp(-k*(.75+hz/1400)*pow(h,.74)/rate)
      const phase=noise()*.4
      for(let j=0;j<n && level>.0002;j++,level*=fall)
        data[j]+=level*(sin(omega*j+phase)+.61*sin(omega*j*course+phase))*.55
    }
    let air=0
    for(let j=0;j<n;j++){
      const t=j/rate
      air=.81*air+.19*noise()
      data[j]=(data[j]+air*.47*exp(-62*t))*min(1,t/hit)*exp(-7*max(0,t-body))
    }
  } else if (bowed || reed) {
    const speed=tau*(4.75+noise()*.33), speed2=tau*(.63+.21*noise()), phase=noise()*3
    let x=0,air=0
    for(let i=0;i<n;i++){
      const t=i/rate, vib=sin(speed*t+phase+.22*sin(speed2*t))
      x+=w*(1+.0038*vib*min(1,t*3)+.0015*sin(t*3+phase)-(reed?.021:.006)*exp(-21*t))
      air=.73*air+.27*noise()
      const a=sin(x)
      const tone=reed ? a+.17*sin(x*2)+.113*sin(x*3)+.13*air*(a+.65)
        : .46*a+.24*sin(x*2)+.15*sin(3*x)+.07*sin(4*x)+.032*sin(5*x)
        +.36*sin(1.0041*x+1.6)+.25*sin(.995*x+.4)+.09*sin(2.011*x)+.04*air
      const attack=min(1,t/(reed?.092:min(.62,body*.5)))
      data[i]=tone*attack*attack*(3-2*attack)*(.83+.12*sin(2.8*t+phase)+.05*vib)*exp(-4.3*max(0,t-body)/release)
    }
  } else {
    let low=0, prev=0
    for(let i=0;i<n;i++){
      const t=i/rate, r=noise()
      low=.63*low+.37*r
      const sweep=(kind==='dum'?78:172)*t+1.45*(1-exp(-68*t))
      data[i]=kind==='shake' ? (r-prev)*min(1,t*325)*exp(-44*t)*.46 :
        (.84*sin(tau*sweep)+.44*sin(tau*sweep*1.52))*exp(-(kind==='dum'?9:24)*t)
        +low*exp(-52*t)*(kind==='dum'?.62:1.75)
      prev=r
    }
  }
  const vol=level*(1+noise()*.048), l=vol*sqrt(1-pan),r=vol*sqrt(1+pan)
  for(let i=0;i<n;i++){
    const p=(start+i)%frames
    left[p]+=data[i]*l
    right[p]+=data[i]*r
  }
}

// Diatonic degrees over a tonic, with occasional inflected seconds on the reed.
// A dot is silence, a dash sustains the previous note. Each cell is an eighth.
const scores = {
 menu:[32,.39,62,[0,2,3,5,7,8,10],
 [0,-2,-4,-1,0,2,-2,-3, 0,-2,3,-4,-2,-3,-1,0],
 ['. 4 - 5 4 2','1 - 0 - - .','. 2 3 4 - 1','2 - - . 1 -',
 '0 - 4 7 - 6','5 - 4 2 - 1','0 - - . 2 1','-1 - - . . .',
 '4 - 7 8 - 7','5 - - 4 2 .','3 - 5 6 5 4','2 - - . 1 2',
 '0 - 2 4 - 5','4 - 3 1 - .','1 2 1 -1 - 1','0 - - - . .']],
 pack1:[24,.32,62,[0,2,3,5,7,9,10],
 [0,3,-1,0,2,3,-1,0, 5,3,2,-1,3,0,-1,0],
 ['0 2 4 - 3 2','3 - . 5 4 3','1 2 1 - -1 1','0 - - . . 4',
 '6 5 4 2 - .','3 5 7 - 5 4','3 - 1 -1 1 -','0 - . 2 4 .',
 '7 - 9 8 7 5','3 - 4 5 - .','4 2 4 6 - 4','1 - . 2 1 -',
 '3 - 5 7 - 8','7 4 2 0 - .','1 2 1 -1 - 1','0 - - . . .']],
 pack2:[24,.429,60,[0,1.5,3,5,7,8,10],
 [0,0,-2,3,0,-4,-1,0, 3,2,-2,0,-4,3,-1,0],
 ['. . 4 - 3 2','1 - - 0 - .','2 - . 5 4 2','3 - - . . .',
 '. 0 1 2 - 3','4 - 2 - 1 .','-1 0 1 - 2 1','0 - - - . .',
 '5 - 7 - 8 7','6 - 4 3 - 2','0 - 2 5 - 3','4 - . . 2 1',
 '2 - 3 4 - 6','5 - 3 2 - .','1 2 1 - -1 1','0 - - - - .']],
 pack3:[24,.365,65,[0,2,4,5,7,9,10],
 [0,-1,3,0,-2,3,-1,0, 2,-2,3,-1,0,3,-1,0],
 ['. 0 4 7 - -','6 5 4 3 - 1','3 - 5 7 - 8','7 - - 4 - .',
 '2 4 5 - 4 2','3 - . 0 3 5','6 - 4 3 1 -','0 - - - . .',
 '4 - 6 9 - 7','5 - 7 9 8 7','8 - 7 5 - .','6 - 4 3 - 1',
 '2 - 0 4 - 7','5 - 3 7 - 5','3 4 3 1 - -1','0 - - - - .']],
 cutscene:[16,40/96,62,[0,2,3,5,7,8,10],
 [0,2,-2,-3,-4,-1,0,0,3,-2,0,4,3,2,-1,0],
 ['. 4 - 5 4 2','1 - 0 - - .','2 - - . . .','-3 - - - . .',
 '. . . . . .','-1 - . . . .','. 0 - 1 2 -','4 - - 2 - .',
 '3 4 5 7 - -','9 - 7 5 - 4','7 - - 4 2 -','1 - 4 - 6 .',
 '5 4 3 0 - 3','4 6 4 2 - 1','-1 1 - 2 - 1','0 - - - . .']],
 fight:[32,.236,62,[0,1.5,3,5,7,8,10],
 [0,0,-1,0,-2,-3,-1,0,3,3,0,0,-2,-3,-1,0],
 ['0 . 0 4 - 3','2 1 0 . 2 3','1 . -1 1 2 1','0 - . 4 . .',
 '5 - 4 2 . 0','4 3 2 1 - .','-1 1 2 3 2 1','0 - - . . .',
 '3 3 . 5 - 7','8 7 5 3 - .','7 - 4 7 8 7','4 3 2 0 . .',
 '5 - 4 2 0 2','4 - 3 2 - .','1 2 1 -1 . 1','0 - . 4 - .']]
}

function compose(name, [bars,tick,key,mode,bass,lines]){
  root=key
  unit=tick
  scale=mode
  frames=Math.round(bars*6*unit*rate)
  left=new Float32Array(frames)
  right=new Float32Array(frames)
  const fight=name==='fight', movie=name==='cutscene', forest=name==='pack1', water=name==='pack2', peak=name==='pack3'
  for(let b=0;b<bars;b++){
    const bar=b%16, at=b*6, d=bass[bar], second=b>=16
    const rise=bar>=8 && bar<15, quiet=movie && b>=3 && b<6
    const strength=quiet?.38:rise?1.13:1
    const add=(instrument,t,n,len,vol,pan=0,cents=0)=>voice(instrument,at+t,n,len,vol*strength,pan,cents)
    const chord=[d-7,d-3,d+2,d+4,d,d+2]
    add('felt',0,d-14,5.9,.26,-.1)
    if(!quiet){
      add('bow',.015,d-14,5.55,fight?.23:.12,-.2)
      if(!forest||rise||second) add('bow',.13,d-3,5.5,.088,.42)
      if(rise||peak||second) add('bow',.18,d+2,5.6,.062,-.48)
      for(let j=0;j<6;j++){
        if((!fight&&!forest&&j===5)||(bar%4===3&&j>=4)||(!second&&j===2&&bar%2)) continue
        let n=chord[j]
        if(fight)n=[d-7,d-7,d-3,d,d-7,d-3][j]
        add(forest||fight?'lute':'felt',j+(j%2?.054:0),n,2.4,(j===0?.18:.105)*(j%2?.73:1),j%2?.29:-.34)
      }
      if(water||second||forest||peak) {
        add('glass',1.5,d+4,3,.064,.56)
        if(bar%2===0) add('glass',4.5,d+7,2,.073,-.58)
      }
    }
    const melody=lines[bar].split(' ')
    const lead=fight?'lute':movie?(bar<6?'felt':'reed'):water?(second?'felt':'reed'):forest?(second?'reed':'lute'):peak?(rise?'reed':'bow'):(second?'reed':'felt')
    for(let j=0;j<6;j++){
      if(!Number.isFinite(+melody[j]))continue
      const n=+melody[j]
      let duration=1
      while(melody[j+duration]==='-')duration++
      if((bar+j)%5===1 && !quiet && j!==0 && lead!=='bow')add(lead,j-.18,n+1,.13,.087,.08)
      add(lead,j,n,lead==='felt'?duration+1.6:duration*.89,lead==='reed'?.144:lead==='bow'?.18:.29,.04)
      if((rise||second)&&j%3===0)add('glass',j+.05,n+7,1.9,.062,.36)
      if(fight||peak)add('bow',j,n-7,duration*.8,.16,-.25)
    }
    if(fight||forest||(peak&&bar>=3)||(movie&&bar>=8&&bar<=13)){
      const gain=fight?1:forest?.55:.49
      for(const j of (fight?[0,2.5,3,5]:[0,3])) add('dum',j,0,.4,gain*(j===0?.58:.34),-.08)
      for(const j of (fight?[1,1.5,3.5,4,5.5]:[2,4.5]))add('tak',j,0,.28,gain*(j%1?.15:.27),.28)
      for(let j=0;j<12;j++)add('shake',j/2,0,.08,gain*(j%3===0?.075:.03),-.4)
    }
  }
  finish(name)
}

// Recirculating, damped reflections wrap around the ends of each musical cycle.
function finish(name){
  const out=[left.slice(),right.slice()]
  for(let ch=0;ch<2;ch++){
    for(let j=0;j<9;j++){
      let m=0, lp=0
      const lag=[719,829,1009,1201,1447,1601,1789,1987,2213][j]+ch*76
      const mem=new Float32Array(lag), back=pow(.001,lag/(rate*(name==='fight'?1.85:3.85)))
      for(let t=-rate*4;t<frames;t++){
        const i=t<0?t+frames:t
        lp+=.52*(mem[m]-lp)
        mem[m]=left[i]*.48+right[i]*.52+lp*back
        if(t>=0)out[ch][t]+=lp*.091
        m=(m+1)%lag
      }
    }
    for(let i=0;i<frames;i++)out[ch][i]+=(ch===0?right:left)[(frames+i-Math.round(unit*rate*(1.5+ch*1.5)))%frames]*.135
  }
  let energy=0
  for(const a of out)for(const x of a)energy+=x*x
  const gain=.155/sqrt(energy/(2*frames))
  const wav=Buffer.alloc(44+4*frames)
  wav.write('RIFF');wav.writeUInt32LE(wav.length-8,4);wav.write('WAVEfmt ',8)
  wav.writeUInt32LE(16,16);wav.writeUInt16LE(1,20);wav.writeUInt16LE(2,22)
  wav.writeUInt32LE(rate,24);wav.writeUInt32LE(rate*4,28);wav.writeUInt16LE(4,32)
  wav.writeUInt16LE(16,34);wav.write('data',36);wav.writeUInt32LE(frames*4,40)
  for(let t=0;t<frames;t++)for(let ch=0;ch<2;ch++)
    wav.writeInt16LE(Math.round(27200*Math.tanh(gain*out[ch][t])),44+4*t+2*ch)
  writeFileSync(new URL('../../alborz/pack1/music/'+name+'.wav',import.meta.url),wav)
  console.log(name,frames/rate,'seconds')
}
for(const [name,score] of Object.entries(scores))compose(name,score)
