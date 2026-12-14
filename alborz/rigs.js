// Parent-relative pivots in pixels. Positive rotations are clockwise in degrees.
// Root origin is ground contact. Z order is independent of the transform hierarchy.
const rigs = (() => {
  function bone(id, parent, x, y, w, h, u, v, angle, z) {
    return {id, part:id.replace(/^(near|far)_/,''), parent, x,y,w,h,u,v,angle,z};
  }
  const zal = [
    bone('robe',null,0,-160,154,193,.54,.43,0,9),
    bone('head','robe',3,-78,69,76,.46,.91,0,10),
    bone('hair','head',-9,-42,118,87,.84,.21,2,7),
    bone('scarf','robe',0,-73,188,156,.89,.103,-4,0)
  ];
  for (const side of ['far','near']) {
    const far=side==='far', armZ=far?1:11, legZ=far?4:7;
    const id=part=>side+'_'+part;
    zal.push(
      bone(id('thigh'),null,far?13:-12,-160,56,95,.57,.11,far?-6:6,legZ),
      bone(id('shin'),id('thigh'),-2,79,31,76,.5,.085,far?2:0,legZ-1),
      bone(id('shoe'),id('shin'),1,65,56,27,.24,.31,far?4:-6,legZ+1),
      bone(id('sleeve'),'robe',far?17:-14,-58,36,77,.53,.19,far?-10:8,armZ+2),
      bone(id('forearm'),id('sleeve'),1,51,25,57,.48,.12,-8,armZ+1),
      bone(id('hand'),id('forearm'),3,44,21,34,.39,.1,0,armZ)
    );
  }
  const simorgh=[
    bone('body',null,0,-118,294,154,.5,.5,0,4),
    bone('neck','body',-98,-20,139,203,.34,.81,-7,5),
    bone('head','neck',44,-125,143,113,.69,.52,0,6),
    bone('crest','head',-72,-16,285,126,.055,.69,4,7),
    bone('tail','body',71,13,323,152,.12,.33,13,0),
    bone('far_wing','body',-40,-32,291,117,.12,.49,-6,1),
    bone('near_wing','body',-52,-10,297,121,.12,.49,-3,8),
    bone('far_foot','body',-76,54,75,91,.65,.25,0,2),
    bone('near_foot','body',-12,54,75,91,.65,.25,0,3)
  ];
  return {zal,simorgh};
})();
if(typeof module!=='undefined') module.exports=rigs;

