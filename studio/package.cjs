const fs=require('node:fs'),path=require('node:path'),Zip=require('jszip');
const zip=new Zip(),inline={};
const read=file=>fs.readFileSync(file,'utf8');
for(const folder of ['alborz','studio','painted_proofs']){
  for(const file of fs.readdirSync(folder,{recursive:true})){
    const rel=file.split(path.sep).join('/');
    if(folder==='alborz'&&(!/\.(js|html|tscn|md|json|godot|png|webp)$/.test(rel)||rel.startsWith('.godot/')))continue;
    if(folder==='studio'&&!/^(sheets\/.*png|.*\.cjs|verify.gd)$/.test(rel))continue;
    if(folder==='painted_proofs'&&!['juniper.png','rock_platform.png'].includes(rel))continue;
    const name=folder+'/'+rel;
    if(!fs.statSync(name).isFile())continue;
    const data=fs.readFileSync(name);
    zip.file(name,data);
    if(folder==='alborz'&&rel.startsWith('art/'))inline[rel]='data:image/'+path.extname(rel).slice(1)+';base64,'+data.toString('base64');
  }
}
let demo=read('alborz/index.html').replace(/<script src="([^"]+)"><\/script>/g,(_,src)=>'<script>\n'+read('alborz/'+src)+'\n</script>');
demo=demo.replace('<body>','<body><script>const embedded='+JSON.stringify(inline)+'</script>')
  .replace(/im\.src=(.*);/,'im.src=embedded[$1];');
fs.writeFileSync('play_alborz.html',demo);
zip.generateAsync({type:'nodebuffer',compression:'DEFLATE',compressionOptions:{level:4}}).then(async data=>{
  const check=await Zip.loadAsync(data,{checkCRC32:true});
  console.log(Object.keys(check.files).length,'entries',data.length,'bytes');
  fs.writeFileSync('alborz_source.zip',data);
});

