const {chromium}=require('playwright');
const {pathToFileURL}=require('node:url');
const path=require('node:path');
const assert=require('node:assert/strict');
(async()=>{
 const browser=await chromium.launch({channel:'chrome',headless:true});
 try {
 const page=await browser.newPage({viewport:{width:1344,height:910}});
 const errors=[];
 page.on('pageerror',e=>errors.push(String(e)));
 page.on('console',m=>{if(m.type()==='error')errors.push(m.text())});
 await page.goto(pathToFileURL(path.resolve(process.argv[2]||'alborz/index.html')).href);
 await page.waitForFunction(()=>player.x===180,null,{timeout:6000});
 const shot=async n=>{
  await page.waitForTimeout(100);
  await page.locator('canvas').screenshot({path:'studio/'+n+'.png'});
 };
 await shot('trail');
 await page.click('#rigs');await shot('puppets');
 await page.keyboard.press('j');await shot('joints');await page.keyboard.press('j');
 await page.click('canvas');await shot('run');
 await page.click('canvas');await shot('jump');
 await page.click('#story');await shot('story');
 await page.click('#reset');
 await page.keyboard.down('ArrowRight');
 await page.waitForFunction(()=>player.x>182);
 await page.keyboard.up('ArrowRight');
 const result=await page.evaluate(()=>{
  restart();keys.clear();keys.add('ArrowRight');
  for(let i=0;i<1000&&!assist;i++)update(1/120);
  const rescue=[misses,assist];
  restart();
  const reached=[],memories=[];
  for(let i=0;i<1300;i++){
   if(player.floor>=0){
    let f=player.floor;
    if(!reached.includes(f))reached.push(f);
    if(f<4&&player.x>=ledges[f][1]-60)press('Space');
   }
   update(1/120);
   if(memory&&!memories.includes(memory))memories.push(memory);
  }
  keys.clear();
  return {reached,memories,finished:ending>0,rescue};
 });
 console.log(result,errors);
 await shot('finish');
 assert.deepEqual(result.reached,[0,1,2,3,4]);
 assert.deepEqual(result.memories,[1,2]);
 assert(result.finished&&result.rescue[1]);
 assert.deepEqual(errors,[]);
 }finally{await browser.close()}
})().catch(err=>{console.error(err);process.exitCode=1});

