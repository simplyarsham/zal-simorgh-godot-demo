const motion=(()=>{
const sin=Math.sin,cos=Math.cos,rad=Math.PI/180;
const clamp=(x,l,h)=>Math.max(l,Math.min(h,x));
function zalPose(time,state,cycle){
  const moving=state==='run',air=state==='jump';
  const bob=moving?12+5*cos(2*cycle):2*sin(2*time);
  const a={stride:moving,robe:air?7:moving?6:1.2*sin(2*time),head:air?-11:moving?-5:-2*sin(2*time),
    scarf:(air?30:moving?23:0)+4*sin(4*time),hair:(moving||air?15:0)+3*sin(time*3)};
  for(const side of ['near','far']){
    const near=side==='near',s=near?1:-1,step=cycle+(near?0:Math.PI);
    if(moving){
      // Plant each foot during stance. Solve the knee from the two segment lengths.
      const t=(step/(Math.PI*2))%1;
      const swing=clamp((t-.39)/.61,0,1);
      const dx=t<.39?60-308*t:-60*cos(Math.PI*swing)-21*sin(2*Math.PI*swing);
      const dy=142-bob-45*sin(Math.PI*swing)**2;
      const knee=Math.acos(clamp((dx*dx+dy*dy-79*79-65*65)/(2*79*65),-1,1));
      const thigh=-Math.atan2(dx,dy)-Math.atan2(65*sin(knee),79+65*cos(knee));
      a[side+'_thigh']=thigh/rad-6*s;
      a[side+'_shin']=knee/rad-(near?0:2);
      a[side+'_shoe']=-(thigh+knee)/rad+(near?6:-4)+33*sin(Math.PI*swing);
    }else if(air){
      a[side+'_thigh']=near?-61:27;
      a[side+'_shin']=near?42:49;
      a[side+'_shoe']=near?7:-18;
    }
    a[side+'_sleeve']=air?s*58:moving?34*cos(step-1.22)+4:2*s*sin(time*2);
    a[side+'_forearm']=air?-32:moving?-39-13*sin(step):0;
    a[side+'_hand']=moving?8:0;
  }
  return {a,bob};
}
function birdPose(time,lift=0){
  const wave=sin(time*2.2);
  return {a:{neck:3*sin(time*1.6)-4*lift,head:5*sin(time*1.6)-9*lift,
    crest:3*sin(time*2.4),near_wing:-3*wave-36*lift,far_wing:-4*wave-46*lift,
    tail:3*sin(time*1.7),near_foot:-wave,far_foot:-wave},bob:wave*1.5};
}
return {zalPose,birdPose};
})();
if(typeof module!=='undefined') module.exports=motion;
