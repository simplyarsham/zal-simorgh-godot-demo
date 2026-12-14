// Pack isolated sprites from transparent sheets, preserving authored colors.
const sharp = require('sharp'), fs = require('node:fs');
const {join} = require('node:path');
const src = join(__dirname, 'sheets'), dest = join(__dirname,'../alborz/art');
async function slice(file, group, names, rects, cap=640) {
 const {data,info:{width:w,height:h}} = await sharp(file).ensureAlpha().raw().toBuffer({resolveWithObject:true});
 const dir = join(dest,group);
 fs.mkdirSync(dir,{recursive:true});
 // Detect contiguous pieces with a small alpha threshold and report bounds.
 const seen = new Uint8Array(w*h), q = new Uint32Array(w*h);
 const regions = [],owner = new Uint8Array(w*h);
 for(let i=0;i<seen.length;i++){
  if(seen[i] || data[4*i+3]<112)continue;
  let l=w,r=0,t=h,b=0,k=0,end=1;
  q[0]=i; seen[i]=1;
  while(k<end){
   const p=q[k++],x=p%w,y=Math.floor(p/w);
   l=Math.min(l,x);r=Math.max(r,x);t=Math.min(t,y);b=Math.max(b,y);
   for(const j of [p-1,p+1,p-w,p+w]){
    if(seen[j]===0 && data[4*j+3]>=112){seen[j]=1;q[end++]=j}
   }
  }
  if(end>400){
   regions.push([l,t,r+1,b+1,end]);
   for(let j=0;j<end;j++)owner[q[j]]=regions.length;
  }
 }
 console.log(group,w,h,regions);
 if(!names)return;
 for(let a=0;a<names.length;a++){
  const [left,top,right,bottom]=rects?rects[a]:regions[a];
  const pad=4,x=Math.max(0,left-pad),y=Math.max(0,top-pad);
  const width=Math.min(w,right+pad)-x,height=Math.min(h,bottom+pad)-y;
  const tile=Buffer.alloc(width*height*4);
  for(let row=0;row<height;row++){
   const off=((y+row)*w+x)*4;
   data.copy(tile,row*width*4,off,off+width*4);
  }
  // Discard faint matte left by the generator. Preserve anti-aliased edges.
  for(let p=3;p<tile.length;p+=4){
   let i=p>>2,idx=(y+Math.floor(i/width))*w+x+i%width;
   if(tile[p]<35){tile[p]=0;continue;}
   if(owner[idx]===a+1)continue;
   let nearby=false;
   for(let v=-3;v<=3&&!nearby;v++)for(let u=-3;u<=3;u++)
    if(owner[idx+v*w+u]===a+1){nearby=true;break;}
   if(!nearby)tile[p]=0;
  }
  let path=join(dir,names[a]+'.png');
  const m=await sharp(tile,{raw:{width,height,channels:4}}).resize(cap,cap,{fit:'inside',withoutEnlargement:true}).png().toFile(path);
  console.log(names[a],m.width,m.height);
 }
}
async function run(){
 const pack=(sheet,group,list)=>slice(join(src,sheet+'.png'),group,list.split(' '));
 await pack('zal','zal','hair scarf head robe sleeve forearm hand thigh shin shoe');
 await pack('simorgh','simorgh','crest neck head body wing tail foot');
 await pack('family','sam','welcome regret kneel');
 await pack('baby','baby','sleep awake');
 await pack('flora','world','feather cloud nest branch flowers grass');
 await sharp(join(src,'sky.png')).webp({quality:92}).toFile(join(dest,'world/alborz.webp'));
 for(const n of ['rock_platform','juniper'])await slice('painted_proofs/'+n+'.png','world',[n],null,n==='juniper'?640:1280);
}
module.exports={slice,src};
if(require.main===module)run();

