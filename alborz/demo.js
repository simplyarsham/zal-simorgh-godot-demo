'use strict';
const $=id=>document.getElementById(id);
const canvas=document.querySelector('canvas'), ctx=canvas.getContext('2d');
const art={}, files=['world/alborz','world/rock_platform','world/juniper','world/cloud','world/nest',
  'world/grass','world/flowers','world/branch','world/feather','baby/sleep','baby/awake',
  'sam/regret','sam/kneel','sam/welcome'];
for(const [actor,bones] of Object.entries(rigs))
  for(const b of bones)files.push(actor+'/'+b.part);
const sin=Math.sin, cos=Math.cos, rad=Math.PI/180;
const clamp=(x,l,h)=>Math.max(l,Math.min(h,x));
const keys=new Set();
let mode='trail',paused=false,time=0,phase=0,pose=0,inspect=false;
function sprite(key,x,y,w,h,angle=0,u=.5,v=1,opacity=1){
  const pic=art[key];
  ctx.save();
  ctx.translate(x,y);
  ctx.rotate(angle*rad);
  ctx.globalAlpha*=opacity;
  h=h||w*pic.height/pic.width;
  ctx.drawImage(pic,-w*u,-h*v,w,h);
  ctx.restore();
}
function text(str,x,y,size,color='#ffedc9',font='Georgia',align='center'){
  ctx.save();
  ctx.fillStyle=color;
  ctx.font=size+'px '+font;
  ctx.textAlign=align;
  ctx.fillText(str,x,y);
  ctx.restore();
}
function panel(x,y,w,h){
  ctx.fillStyle='rgba(12,27,46,.88)';
  ctx.strokeStyle='#c19a5c';
  ctx.lineWidth=1.3;
  ctx.beginPath();ctx.roundRect(x,y,w,h,16);ctx.fill();ctx.stroke();
}
function puppet(name,x,y,scale,angles={},face=1,bob=0,joints=false){
  ctx.save();ctx.translate(x,y);ctx.scale(scale*face,scale);
  const world={};
  for(const b of rigs[name]){
    const parent=world[b.parent]||{x:0,y:0,a:0};
    const c=cos(parent.a*rad),s=sin(parent.a*rad);
    world[b.id]={x:parent.x+c*b.x-s*b.y,y:parent.y+s*b.x+c*b.y+
      (!b.parent && (b.id==='robe'||b.id==='body'||angles.stride)?bob:0),a:parent.a+b.angle+(angles[b.id]||0)};
  }
  for(const b of [...rigs[name]].sort((a,b)=>a.z-b.z)){
    const p=world[b.id];
    sprite(name+'/'+b.part,p.x,p.y,b.w,b.h,p.a,b.u,b.v);
  }
  if(joints){
    ctx.lineWidth=1.6;ctx.strokeStyle='#123648';ctx.fillStyle='#ffdc7f';
    for(const b of rigs[name]){
      const p=world[b.id],parent=world[b.parent];
      if(parent){
        ctx.beginPath();ctx.moveTo(p.x,p.y);ctx.lineTo(parent.x,parent.y);ctx.stroke();
      }
    }
    for(const p of Object.values(world)){
      ctx.beginPath();ctx.arc(p.x,p.y,3.8,0,Math.PI*2);ctx.fill();ctx.stroke();
    }
  }
  ctx.restore();
}
function zal(x,y,scale,face,state,cycle,joints=false){
  const {a,bob}=motion.zalPose(time,state,cycle);
  puppet('zal',x,y,scale,a,face,bob,joints);
}
function bird(x,y,scale,lift=0,joints=false){
  const {a,bob}=motion.birdPose(time,lift);
  puppet('simorgh',x,y,scale,a,1,bob,joints);
}
const ledges=[[0,680,560],[715,1015,525],[1060,1420,490],[1470,1820,450],[1870,2360,410]];
const player={};
let camera,checkpoint,buffer,coyote,ending,memory,misses,assist,notice;
function restart(){
  Object.assign(player,{x:180,y:560,vx:0,vy:0,face:1,floor:0});
  camera=checkpoint=buffer=ending=memory=misses=notice=0;
  assist=false;coyote=.12;phase=0;
}
function update(dt){
  const p=player;
  if(ending){ending+=dt;return;}
  const dir=+(keys.has('ArrowRight')||keys.has('KeyD'))- +(keys.has('ArrowLeft')||keys.has('KeyA'));
  p.vx+=clamp(dir*240-p.vx,-1800*dt,1800*dt);
  if(dir)p.face=dir;
  if(p.floor>=0)coyote=.12;
  if(buffer>0&&coyote>0){p.vy=-460;coyote=buffer=0;}
  buffer-=dt;coyote-=dt;
  const previous=p.y;
  p.x=clamp(p.x+p.vx*dt,40,2300);
  p.vy+=1100*dt;p.y+=p.vy*dt;
  p.floor=-1;
  ledges.forEach(([l,r,y],i)=>{
    if(p.vy>=0&&previous<=y&&p.y>=y&&p.x>=l-7&&p.x<=r+7+(assist?55:0)){
      p.floor=i;p.vy=0;p.y=y;
    }
  });
  if(p.floor>=0){
    phase+=Math.abs(p.vx)*dt*.061;
    if(p.floor>checkpoint){checkpoint=p.floor;misses=0;assist=false;}
    if(p.floor===2&&p.x>1130&&memory<1){memory=1;notice=3;}
    if(p.floor===3&&p.x>1530&&memory<2){memory=2;notice=3;}
    if(p.floor===4&&p.x>2050){ending=.01;p.vx=0;}
  }
  notice-=dt;
  if(p.y>810){
    const [l,,y]=ledges[checkpoint];
    Object.assign(p,{x:l+105,y,vx:0,vy:0,floor:checkpoint,face:1});
    if(++misses>=2)assist=true;
  }
  camera+=(clamp(p.x-435,0,1080)-camera)*(1-Math.exp(-7*dt));
}
function landscape(offset){
  ctx.drawImage(art['world/alborz'],-offset*.52,0,1872,720);
  for(const [x,y,w] of [[155,163,210],[650,117,185],[1120,183,290],[1615,94,248]]){
    sprite('world/cloud',x-offset*.43+34*sin(time*.14+x),y,w,0,0,.5,.5,.77);
  }
}
function garden(x,y,w,kind){
  sprite('world/'+kind,x,y,w,0,3.8*sin(time*2.6+x),.5,.98);
}
function trail(){
  landscape(camera);
  ctx.save();ctx.translate(-camera,0);
  sprite('world/juniper',1270,496,302);
  for(const [x,y,w,k] of [[86,563,105,'flowers'],[280,562,78,'grass'],[532,563,85,'flowers'],
    [579,562,50,'grass'],[865,528,70,'grass'],[1300,493,67,'flowers'],[1350,493,53,'grass'],
    [1720,454,76,'flowers'],[1743,453,36,'grass'],[1950,415,56,'grass'],[2320,414,76,'flowers']])garden(x,y,w,k);
  ledges.forEach(([l,r,y],i)=>{
    const w=r-l,h=clamp(w*.18,70,122);
    sprite('world/rock_platform',(l+r)/2,y-6,w+12,h,0,.5,0);
    if(assist&&i===checkpoint)sprite('world/rock_platform',r+17,y-2,94,28,0,.5,0);
  });
  bird(2163,379,.49,ending?Math.min(1,ending):0);
  sprite('world/nest',2174,416,219);
  const p=player;
  const state=p.floor<0?'jump':Math.abs(p.vx)>6?'run':'idle';
  zal(p.x,p.y+2,.333,p.face,state,phase);
  if(ending)sprite('world/feather',2089,291+6*sin(3*time),54,0,-12);
  for(let i=0;i<7;i++){
    const x=1260+sin(time*.88+i)*80+32*sin(time+i);
    const y=276+(time*28+77*i)%209;
    ctx.fillStyle=i%2?'#e1ba69':'#acaa59';
    ctx.beginPath();ctx.ellipse(x,y,5,1.8,time+i,0,Math.PI*2);ctx.fill();
  }
  ctx.restore();
  sprite('world/branch',-76,763,365,0,2*sin(time*1.3),.12,.93);
  ctx.save();ctx.translate(1280,0);ctx.scale(-1,1);
  sprite('world/branch',-36,768,333,0,2*sin(time*1.2),.12,.93);
  ctx.restore();
  if(ending){
    panel(310,518,660,157);
    sprite('sam/kneel',873,664,143);
    text('A promise to Zal',551,564,30);
    text('Simorgh gave him a feather. Sam came to make amends.',556,604,17);
    text('Press R to walk the trail again',550,643,15,'#d7bc8c','system-ui');
  }else if(notice>0||p.x<635||assist){
    const msg=assist?'A little more room to jump':notice>0?
      (memory===1?'Simorgh raised Zal among her chicks.':'Alborz was the first home Zal knew.'):'Follow the ledges to Simorgh’s nest.';
    panel(340,595,600,92);
    if(notice>0&&memory===1)sprite('baby/awake',406,678,64);
    text(msg,notice>0&&memory===1?681:640,634,25);
    text(assist?'Jump up to the next ledge':notice>0?'Keep climbing  →':'Move  ←  →     ·     Jump  Space',640,665,16,'#e8c690','system-ui');
  }
}
function gallery(){
  landscape(0);ctx.fillStyle='rgba(8,22,39,.63)';ctx.fillRect(0,0,1280,720);
  if(mode==='rigs'){
    const state=['idle','run','jump'][pose];
    text('Zal',300,83,40);text('Simorgh',899,83,40);
    text('16   /   '+state.toUpperCase(),300,117,15,'#edc78d','system-ui');
    text('9   /   '+['REST','WING LIFT','GREETING'][pose],899,117,15,'#edc78d','system-ui');
    zal(320,579,1.3,1,state,time*10,inspect);
    bird(807,578,1.02,pose===1?.5-.5*cos(time*3):pose===2?.55:0,inspect);
    text('Click to change pose     ·     J to show joints',640,665,21);
  }else{
    text('Sam',440,90,40);text('Baby Zal',1060,90,40);
    for(const [key,x,y,w,label] of [['sam/regret',161,575,165,'Regret'],['sam/kneel',446,575,309,'Reunion'],
      ['sam/welcome',755,575,245,'Welcome'],['baby/sleep',1060,340,165,'Asleep'],['baby/awake',1060,588,165,'Awake']]){
      sprite(key,x,y,w);text(label,x,y===340?367:622,22);
    }
  }
}
function setMode(next){
  mode=next;keys.clear();buffer=0;
  for(const id of ['trail','rigs','story'])$(id).setAttribute('aria-pressed',String(mode===id));
  $('keys').textContent=mode==='trail'?'Move with ← → or A / D  ·  Space to jump':mode==='rigs'?'Click a puppet to cycle poses  ·  J for joints':'Three poses for Sam  ·  Two poses for Baby Zal';
}
function pause(value){paused=value;$('pause').textContent=value?'Resume':'Pause';keys.clear();}
function reset(){restart();setMode('trail');pause(false);}
function press(key){
  keys.add(key);
  if(key==='Space'||key==='ArrowUp'||key==='KeyW')buffer=.15;
}
function frame(now){
  const dt=Math.min(.06,(now-last)/1000);last=now;
  if(!paused){
    time+=dt;
    if(mode==='trail'){
      accumulator+=dt;
      while(accumulator>=1/120){update(1/120);accumulator-=1/120;}
    }
  }
  if(mode==='trail')trail();else gallery();
  requestAnimationFrame(frame);
}
let last=0,accumulator=0;
async function start(){
  text('Opening the Shahnameh…',640,370,32);
  await Promise.all([...new Set(files)].map(async key=>{
    const im=new Image();
    im.src='art/'+key+(key==='world/alborz'?'.webp':'.png');
    await im.decode();art[key]=im;
  }));
  for(const id of ['trail','rigs','story'])$(id).onclick=()=>setMode(id);
  $('reset').onclick=reset;
  $('pause').onclick=()=>pause(!paused);
  $('full').onclick=()=>document.fullscreenElement?document.exitFullscreen():document.querySelector('main').requestFullscreen();
  canvas.onclick=()=>{if(mode==='rigs')pose=(pose+1)%3;else if(ending&&mode==='trail')reset();};
  window.onkeydown=e=>{
    if(['ArrowLeft','ArrowRight','ArrowUp','Space'].includes(e.code))e.preventDefault();
    if(e.repeat)return;
    if(e.code==='KeyR')reset();
    else if(e.code==='KeyP')pause(!paused);
    else if(e.code==='KeyJ')inspect=!inspect;
    else press(e.code);
  };
  window.onkeyup=e=>keys.delete(e.code);
  window.onblur=()=>keys.clear();
  for(const button of document.querySelectorAll('[data-key]')){
    button.onpointerdown=e=>{button.setPointerCapture(e.pointerId);press(button.dataset.key);};
    button.onlostpointercapture=()=>keys.delete(button.dataset.key);
  }
  restart();last=performance.now();requestAnimationFrame(frame);
}
start().catch(e=>{console.error(e);text('Keep the art folder beside index.html and reopen the page.',640,430,23);});

