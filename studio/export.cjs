// Bake the browser pose functions as editable Godot AnimationPlayer keys.
const fs=require('node:fs'),path=require('node:path');
const rigs=require('../alborz/rigs.js'),motion=require('../alborz/motion.js');
const root=path.resolve(__dirname,'../alborz');
const round=v=>+v.toFixed(5);
const vec=(x,y)=>'Vector2('+round(x)+', '+round(y)+')';
for(const [actor,bones] of Object.entries(rigs)){
  const paths={},images=[...new Set(bones.map(b=>b.part))];
  const lines=['[gd_scene format=3]'], nodes=['[node name="'+actor+'" type="Node2D"]'];
  for(const name of images)lines.push('[ext_resource type="Texture2D" path="res://art/'+actor+'/'+name+'.png" id="'+name+'"]');
  for(const b of bones){
    const parent=paths[b.parent]||'.';
    paths[b.id]=b.parent?parent+'/'+b.id:b.id;
    const file=fs.readFileSync(path.join(root,'art',actor,b.part+'.png'));
    const w=file.readUInt32BE(16),h=file.readUInt32BE(20);
    nodes.push('[node name="'+b.id+'" type="Node2D" parent="'+parent+'"]',
      'position = '+vec(b.x,b.y),'rotation = '+round(b.angle*Math.PI/180),
      '[node name="Paint" type="Sprite2D" parent="'+paths[b.id]+'"]',
      'z_index = '+b.z,'texture = ExtResource("'+b.part+'")','centered = false',
      'position = '+vec(-b.w*b.u,-b.h*b.v),'scale = '+vec(b.w/w,b.h/h));
  }
  const clips=actor==='zal'?{idle:3.14,run:.43,jump:.8}:{idle:3.7,greeting:2.4};
  for(const [clip,length] of Object.entries(clips)){
    lines.push('[sub_resource type="Animation" id="'+clip+'"]','resource_name = "'+clip+'"',
      'length = '+length,'loop_mode = 1');
    const count=clip==='run'?24:36,frames=[],times=[];
    for(let i=0;i<=count;i++){
      const t=i/count,cycle=2*Math.PI*t;
      times.push(round(length*t));
      const clock=t*length;
      const sample=actor==='zal'?motion.zalPose(clock,clip,cycle):motion.birdPose(clock,clip==='idle'?0:.5-.5*Math.cos(cycle));
      frames.push(sample);
    }
    let track=0;
    function keys(target,values){
      // Ease secondary motion back to the first key at the loop boundary.
      const drift=values[count]-values[0];
      const data=values.map((v,i)=>round(v-drift*i/count));
      const k='tracks/'+track+++'/';
      lines.push(k+'type = "value"',k+'path = NodePath("'+target+'")',
        k+'keys = {"times": PackedFloat32Array('+times+'), "transitions": PackedFloat32Array('+times.map(()=>1)+'), "update": 0, "values": ['+data+']}');
    }
    for(const b of bones){
      keys(paths[b.id]+':rotation',frames.map(f=>(b.angle+(f.a[b.id]||0))*Math.PI/180));
      if(!b.parent)keys(paths[b.id]+':position:y',frames.map(f=>b.y+((b.id==='robe'||b.id==='body'||f.a.stride)?f.bob:0)));
    }
  }
  lines.push('[sub_resource type="AnimationLibrary" id="moves"]',
    '_data = {'+Object.keys(clips).map(k=>'&"'+k+'": SubResource("'+k+'")').join(', ')+'}',
    ...nodes,'[node name="AnimationPlayer" type="AnimationPlayer" parent="."]',
    'libraries = {&"": SubResource("moves")}','autoplay = "idle"');
  fs.writeFileSync(path.join(root,actor+'.tscn'),lines.join('\n')+'\n');
}
fs.writeFileSync(path.join(root,'pivots.json'),JSON.stringify(rigs,null,2));

