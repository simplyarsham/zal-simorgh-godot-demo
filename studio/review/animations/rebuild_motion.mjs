import { readFileSync, writeFileSync } from 'node:fs';

const source = process.argv[2];
if (!source) throw new Error('Pass the original character_showcase directory.');
const target = 'alborz/character_showcase';
const TAU = Math.PI * 2;
const mix = (a,b,t) => a+(b-a)*t;
const ease = t => t*t*(3-2*t);
const mod = t => ((t%1)+1)%1;
const clamp = (x,lo,hi) => Math.min(hi,Math.max(lo,x));
const pathAt = (keys, t) => {
  const end = keys.findIndex(([when]) => when >= t);
  if (end === 0) return keys[0].slice(1);
  if (end < 0) return keys.at(-1).slice(1);
  const a = keys[end-1], b = keys[end];
  return a.slice(1).map((v,i) => mix(v,b[i+1],ease((t-a[0])/(b[0]-a[0]))));
};
const stride = (phase, reach, lift, contact) => {
  if (phase < contact) return [mix(reach,-reach,phase/contact), 0];
  const swing = (phase-contact)/(1-contact);
  return [mix(-reach,reach,ease(swing)), lift*Math.sin(Math.PI*swing)**1.35];
};

function playerLeg(hipX, hipY, ankleX, ankleY, pitch) {
  // The actual shin and ankle joints sit slightly left of their parent axes.
  const upper = Math.hypot(2,79), lower = Math.hypot(1,65);
  const dx = ankleX-hipX, dy = ankleY-hipY;
  const length = clamp(Math.hypot(dx,dy), Math.abs(upper-lower)+.1, upper+lower-.1);
  const upperAngle = Math.atan2(dy,dx)-Math.acos((upper**2+length**2-lower**2)/(2*upper*length));
  const kneeBend = Math.acos((length**2-upper**2-lower**2)/(2*upper*lower));
  const thigh = upperAngle-Math.atan2(79,-2);
  const shin = upperAngle+kneeBend-Math.atan2(65,1)-thigh;
  return [thigh,shin,pitch-thigh-shin];
}

function zalPose(cue,t) {
  const gait = cue === 'walk' || cue === 'run';
  const running = cue === 'run';
  const jumpKeys = {
    jump_anticipation: [[0,-158,1,-1,0,0,0],[.68,-118,1,-1,0,0,-.17],[1,-124,1,-1,0,0,-.11]],
    jump_ascent: [[0,-124,1,-1,0,0,-.11],[.35,-155,9,-12,1,7,.13],[1,-147,34,-23,38,25,.07]],
    fall: [[0,-149,26,-18,28,21,.06],[.5,-150,22,-14,23,17,.03],[1,-149,26,-18,28,21,.06]],
    land: [[0,-150,20,-13,4,0,.03],[.32,-116,15,-8,0,0,.19],[.62,-140,12,-6,0,0,.03],[1,-158,1,-1,0,0,0]],
    jump: [[0,-158,1,-1,0,0,0],[.15,-120,1,-1,0,0,-.13],[.28,-155,7,-11,0,6,.1],[.49,-147,33,-22,35,27,.08],[.65,-149,24,-17,24,17,.04],[.76,-150,15,-9,2,0,.03],[.84,-117,12,-6,0,0,.17],[1,-158,1,-1,0,0,0]],
  };
  let hipY = -158, lean = 0, near = [1,0], far = [-1,0], swing = 0;
  if (gait) {
    const p = mod(t), q = mod(t+.5);
    const reach = running ? 59 : 46, lift = running ? 49 : 19;
    const contact = running ? .39 : .60;
    // A shared centerline gives each leg the same reach in profile.
    function step(phase, hip) {
      if (phase < contact) {
        const u = phase / contact;
        const toe = ease(clamp((u-.76)/.24,0,1));
        const heel = 1-ease(clamp(u/.16,0,1));
        return [reach*(1-2*u)-hip, toe*10+heel*2, toe*.32-heel*.15];
      }
      const u = (phase-contact)/(1-contact);
      const x = mix(-reach,reach,ease(u)) - 10*Math.sin(TAU*u);
      const height = lift*Math.sin(Math.PI*u)**1.5 + 10*(1-u)+2*u;
      return [x-hip,height,.32+.43*Math.sin(Math.PI*u*1.35)-.09*u];
    }
    near = step(p,-6);
    far = step(q,6);
    hipY = (running ? -141 : -149) + (running ? 9 : 4.5)*Math.cos(TAU*2*(p-.10));
    lean = running ? .19 : .07;
    swing = Math.cos(TAU*(t-.055))*(running ? .82 : .48);
  } else if (jumpKeys[cue]) {
    const pose = pathAt(jumpKeys[cue],t);
    hipY = pose[0]; near = [pose[1],pose[3]]; far = [pose[2],pose[4]]; lean = pose[5];
  } else {
    hipY += .55*(1-Math.cos(TAU*t));
    if (cue === 'interact') hipY += 12*Math.sin(Math.PI*t)**2;
    if (cue === 'happy') hipY += 6*Math.sin(TAU*t)**2;
  }
  const authoredGesture = !gait && !jumpKeys[cue];
  const result = {
    'robe:position:y': hipY,
    'robe/scarf:rotation': -.055 + (gait ? .095 : .035)*Math.sin(TAU*t-.75),
  };
  const beat = Math.sin(TAU*t);
  const arc = Math.sin(Math.PI*t)**2;
  const breath = 1-Math.cos(TAU*t);
  result['robe:position:x'] = cue==='interact' ? 8*arc : 0;
  result['robe/head:position:y'] = -78 - (gait ? 1.8*Math.sin(2*TAU*t-.6) : 1.2*breath);
  result['robe/far_sleeve/far_forearm:rotation'] = -.28-.04*beat;
  result['robe/near_sleeve/near_forearm/near_hand:rotation'] = gait ? -.09*Math.sin(TAU*t-.6) : -.05*beat;
  if (authoredGesture) {
    const gesture = {
      idle: [.04*beat,.11*arc,.22+.06*beat,-.42-.16*arc,-.14],
      breathing: [-.016*breath,.025*beat,.17+.025*breath,-.31-.04*breath,-.15],
      curious: [.12*arc,-.33*arc,.16-.24*arc,-.36-.47*arc,-.13+.14*arc],
      interact: [.24*arc,.16*arc,.16-1.42*arc,-.35-.26*arc,-.16+.45*arc],
      happy: [-.09*arc,-.22*arc+.05*beat,.18-.68*arc,-.35-.96*arc,-.14-.61*arc],
      concerned: [.10+.02*beat,.12+.04*beat,-.26+.06*beat,-1.81+.08*beat,-.34],
      listen: [.045*arc,-.13+.13*Math.sin(2*TAU*t)*arc,.19+.04*beat,-.43,-.14],
      speak: [.05*arc,-.09+.085*Math.sin(2*TAU*t),.15-.72*arc,-.35-.64*arc,-.16-.24*arc]
    }[cue] ?? [0,0,.17,-.31,-.15];
    const paths = ['robe:rotation','robe/head:rotation','robe/near_sleeve:rotation','robe/near_sleeve/near_forearm:rotation','robe/far_sleeve:rotation'];
    paths.forEach((name,index)=>result[name]=gesture[index]);
  }
  if (!authoredGesture) {
    Object.assign(result, {
      'robe:rotation': lean,
      'robe/head:rotation': -.65*lean + (gait ? .027*Math.sin(TAU*2*t) : 0),
      'robe/near_sleeve:rotation': .07 + swing + (!gait ? .5*lean : 0),
      'robe/far_sleeve:rotation': -.12 - swing - (!gait ? .5*lean : 0),
      'robe/near_sleeve/near_forearm:rotation': -(running ? .96 : .25) - .22*Math.max(0,-swing),
      'robe/far_sleeve/far_forearm:rotation': -(running ? .87 : .22) - .22*Math.max(0,swing),
    });
  }
  if (jumpKeys[cue]) {
    const lift = (near[1]+far[1])/60;
    const crouch = clamp((hipY+150)/32,0,1);
    result['robe/near_sleeve:rotation'] = .16 + .94*lift+.72*crouch;
    result['robe/far_sleeve:rotation'] = -.16-1.16*lift+.52*crouch;
    result['robe/near_sleeve/near_forearm:rotation'] = -.35-.5*lift;
    result['robe/scarf:rotation'] = -.08+.51*lift-.15*crouch;
  }
  for (const [side, origin, foot] of [['near',-6,near],['far',6,far]]) {
    const thigh = side+'_thigh', shin = thigh+'/'+side+'_shin';
    const pitch = foot[2] ?? Math.min(.60,foot[1]/70);
    const [a,b,c] = playerLeg(origin,hipY,origin+foot[0],-16-foot[1],pitch);
    Object.assign(result, {
      [thigh+':position:x']: origin, [thigh+':position:y']: hipY, [thigh+':rotation']: a,
      [shin+':rotation']: b, [shin+'/'+side+'_shoe:rotation']: c,
    });
  }
  return result;
}

function birdPose(actor,cue,t) {
  const small = actor === 'sepidak';
  const b = small ? 'Body' : 'body';
  const flight = small ? ['flap','short_flight'] : ['flight'];
  const action = small ? ['hop','land','playful'] : ['wing_display','takeoff','land'];
  const result = {};
  if (flight.includes(cue)) {
    const phase = TAU*t;
    const stroke = Math.sin(phase+.54);
    const lateStroke = Math.sin(phase+.10);
    const near = small ? 'NearWing' : 'near_wing';
    const far = small ? 'FarWing' : 'far_wing';
    result[b+'/'+near+':rotation'] = small ? .20+.93*stroke : -.15+.64*stroke;
    result[b+'/'+far+':rotation'] = small ? .40+.81*lateStroke : -.42+.58*lateStroke;
    result[b+'/'+near+':scale:y'] = .76+.24*Math.cos(phase-.24)**2;
    result[b+'/'+far+':scale:y'] = .70+.23*Math.cos(phase-.57)**2;
  } else if (action.includes(cue)) {
    for (const side of (small ? ['NearWing','FarWing'] : ['near_wing','far_wing'])) {
      result[b+'/'+side+':scale:y'] = 1-.22*Math.sin(Math.PI*t)**2;
    }
  }
  const wave = Math.sin(TAU*t);
  const arc = Math.sin(Math.PI*t)**2;
  const pulse = Math.sin(TAU*2*t);
  if (small) {
    const walk = cue==='walk';
    const flying = flight.includes(cue);
    const hop = cue==='hop'||cue==='playful';
    const land = cue==='land';
    const height = hop ? pathAt([[0,0],[.17,5],[.49,-30],[.79,4],[1,0]],t)[0] :
      land ? pathAt([[0,-21],[.53,5],[.78,-1],[1,0]],t)[0] :
      walk ? 2.3*pulse : -1.5*arc;
    const y = flying ? (cue==='flap' ? -54 : -70)+4*wave : -40+height;
    const angle = flying ? .075*wave : walk ? .06+.055*wave : hop ? .14*wave : .025*wave;
    result['Body:position:y']=y;
    result['Body:rotation']=angle;
    result['Body/Head:rotation'] = ({
      idle: -.09*arc, walk: -.07+.077*Math.sin(TAU*2*t-.5), hop:-.19*wave,
      flap:-.08*wave, short_flight: .14-.09*wave, land:.23*arc, speak:-.13*pulse,
      playful:-.38*arc+.13*pulse, curious:-.48*arc+.085*pulse
    })[cue] ?? 0;
    for (const [side,sign] of [['Near',-1],['Far',1]]) {
      const phase=mod(t+(sign===1 ? .5 : 0));
      const [step,lift]=walk ? stride(phase,12,10,.60) : [sign*8,0];
      const px=step-3;
      const airborne = flying ? 1 : (hop || land ? clamp(-height/15,0,1) : 0);
      const py=mix(-y-18-lift,19,airborne);
      const path='Body/'+side+'Foot:';
      result[path+'position:x']=Math.cos(angle)*px+Math.sin(angle)*py;
      result[path+'position:y']=-Math.sin(angle)*px+Math.cos(angle)*py;
      result[path+'rotation']=-angle+.025*lift+airborne*.32;
      if (!flying) result['Body/'+side+'Wing:rotation'] = (hop ? .72*arc : land ? .48*(1-t) : .045*wave) + .025*sign;
    }
  } else {
    const flying=cue==='flight';
    const takeoff=cue==='takeoff', land=cue==='land';
    const gesture = {
      idle:[-.21*arc,.12*wave], breathing:[-.055*arc,.035*wave],
      look:[-.28*arc,.39*wave], greeting:[-.38*arc,-.26*arc+.08*pulse],
      affection:[-.47*arc,-.28*arc], listen:[-.17*arc,.21*arc+.07*pulse],
      speak:[-.10*arc+.055*pulse,-.14*pulse], wing_display:[.16*arc,-.15*arc],
      flight:[.06*wave,-.10*wave], takeoff:[.14*wave,-.11*wave], land:[-.16*arc,.14*wave]
    }[cue] ?? [0,0];
    const y = flying ? -185+10*Math.sin(TAU*t-.75) :
      takeoff ? pathAt([[0,-118],[.27,-105],[.62,-135],[1,-192]],t)[0] :
      land ? pathAt([[0,-192],[.56,-106],[.83,-121],[1,-118]],t)[0] : -118-3*arc;
    result['body:position:y']=y;
    result['body:rotation']=flying ? .048*wave : 0;
    result['body/neck:rotation']=-.12+gesture[0];
    result['body/neck/head:rotation']=gesture[1];
    result['body/neck/head/crest:rotation']=.07+.10*Math.sin(TAU*t-.65)*arc-.3*gesture[1];
    result['body/tail:rotation']=.21+(flying ? .12 : .055)*Math.sin(TAU*t-.8);
    const tuck=clamp((-y-125)/50,0,1);
    for(const side of ['near','far']) {
      const foot='body/'+side+'_foot:';
      result[foot+'position:y']=mix(-y-64,45,tuck);
      result[foot+'rotation']=tuck*(-.86+.06*wave);
      if (!flying) {
        const delay = side === 'near' ? 0.035 : 0;
        const opening = {
          wing_display: [[0,0],[.16,-.15],[.39,-.95],[.61,-.87],[.83,-.33],[1,0]],
          greeting: [[0,0],[.21,-.13],[.45,-.75],[.69,-.61],[.90,-.13],[1,0]],
          takeoff: [[0,0],[.18,.06],[.44,-1.12],[.73,.27],[1,-.15]],
          land: [[0,-.52],[.25,-.90],[.52,.11],[.76,-.28],[1,0]],
        }[cue];
        const lift = opening ? pathAt(opening,clamp(t-delay*Math.sin(Math.PI*t),0,1))[0] : -.05*arc;
        result['body/'+side+'_wing:rotation']=(side==='near' ? -.05 : -.11)+lift;
      }
    }
  }
  return result;
}

function encodeTrack(index, name, duration, poses, looping) {
  const values = poses.map(p => p[name].toFixed(6));
  const times = poses.map((_,i) => +(i*duration/(poses.length-1)).toFixed(6));
  if (looping) values[values.length-1] = values[0];
  return `tracks/${index}/type = "value"
tracks/${index}/path = NodePath("${name}")
tracks/${index}/interp = 1
tracks/${index}/loop_wrap = ${looping}
tracks/${index}/keys = {
"times": PackedFloat32Array(${times.join(', ')}),
"transitions": PackedFloat32Array(${times.map(() => 1).join(', ')}),
"update": 0,
"values": [${values.join(', ')}]
}`;
}

for (const actor of ['zal','simorgh','sepidak']) {
  let text = readFileSync(source+'/'+actor+'_cues.tres','utf8').replaceAll('\r\n','\n');
  if (actor === 'zal') {
    for (const [cue, seconds, loop] of [['run',.57,true],['jump',.85,false]]) {
      text = text.replace('[resource]',`[sub_resource type="Animation" id="Animation_${cue}"]
resource_name = "${cue}"
length = ${seconds}
loop_mode = ${loop ? 1 : 0}

[resource]`).replace('_data = {',`_data = {
&"${cue}": SubResource("Animation_${cue}"),`);
    }
  }
  if (actor !== 'sepidak') {
    const extra = actor === 'zal' ? [['idle',3.3,1]] : [['idle',3.7,1],['greeting',2.1,0]];
    for (const [cue,duration,loop] of extra) {
      const base = text.split('[sub_resource type="Animation" id="Animation_breathing"]')[1].split('[sub_resource')[0];
      const copy = base.replace('breathing',cue).replace(/length = .*/, 'length = '+duration).replace('loop_mode = 1','loop_mode = '+loop);
      text = text.replace('[resource]', '[sub_resource type="Animation" id="Animation_'+cue+'"]'+copy+'[resource]').replace('_data = {','_data = {\n&"'+cue+'": SubResource("Animation_'+cue+'"),');
    }
  }
  text = text.replace(/(\[sub_resource type="Animation".*?)(?=\n\[|\s*$)/gs, block => {
    const cue = block.match(/resource_name = "(.*?)"/)[1];
    const duration = Number(block.match(/length = (.*)/)[1]);
    const looping = block.includes('loop_mode = 1');
    const samples = Math.max(2, Math.ceil(duration*45)+1);
    const poses = Array.from({length:samples},(_,i) => {
      const t = i/(samples-1);
      return actor === 'zal' ? zalPose(cue,t) : birdPose(actor,cue,t);
    });
    const tracks = [...block.matchAll(/^tracks\/\d+\/type.*?^\}/gms)].map(m=>m[0]);
    const existing = new Map(tracks.map(track=>[track.match(/path = NodePath\("(.*?)"\)/)[1],track]));
    const wing = existing.get('.:wings_open');
    if (wing) {
      const times = wing.match(/"times": PackedFloat32Array\((.*?)\)/)[1].split(',').map(Number);
      const values = wing.match(/"values": \[(.*?)\]/)[1].split(',').map(value => value.trim() === 'true' ? 1 : 0);
      for (const [index, pose] of poses.entries()) {
        const time = index*duration/(poses.length-1);
        let spread = values[0];
        for (let j=1; j<times.length; j++) {
          if (values[j] === values[j-1]) continue;
          const ramp = Math.min(.13, (times[j]-times[j-1])*.66);
          spread += (values[j]-values[j-1])*ease(clamp((time-times[j]+ramp)/ramp,0,1));
        }
        const phase = index/(poses.length-1);
        if (actor==='simorgh') {
          const opening = {
            wing_display: [[0,0],[.13,0],[.42,1],[.63,1],[.87,.17],[1,0]],
            greeting: [[0,0],[.19,0],[.46,.86],[.66,.86],[.96,0],[1,0]],
            takeoff: [[0,0],[.12,0],[.44,1],[1,1]],
            land: [[0,1],[.55,.97],[.80,.24],[1,0]],
          }[cue];
          if (opening) [spread] = pathAt(opening,phase);
        }
        if (cue==='hop'||cue==='playful') spread=Math.sin(Math.PI*phase)**2;
        pose['.:wing_spread'] = spread;
      }
      existing.delete('.:wings_open');
      for (const side of actor === 'sepidak' ? ['Body/NearWing','Body/FarWing'] : ['body/near_wing','body/far_wing']) {
        for (const pose of poses) pose[side+':scale:y'] ??= 1;
      }
    }
    // Godot infers numeric types from the initial key. Keep all continuous channels floating point.
    for (const [path,track] of existing) {
      if (path === '.:face') continue;
      existing.set(path,track.replace(/"values": \[(.*?)\]/,(_,values)=>'"values": ['+values.split(',').map(v=>Number(v).toFixed(6)).join(', ')+']'));
    }
    const allPaths = new Set([...existing.keys(),...Object.keys(poses[0])]);
    const encoded = [...allPaths].map((name,i) => {
      if (name in poses[0]) return encodeTrack(i,name,duration,poses,looping);
      return existing.get(name).replace(/^tracks\/\d+\//gm,`tracks/${i}/`);
    });
    return block.split(/^tracks\//m)[0].trimEnd()+'\n'+encoded.join('\n')+'\n';
  });
  writeFileSync(target+'/'+actor+'_cues.tres',text);
}
