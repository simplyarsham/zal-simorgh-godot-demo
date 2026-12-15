// Run with Node after changing the Farsi script to update the offline reading copy.
import { readFileSync, writeFileSync } from 'node:fs'
const root = new URL('../', import.meta.url)
const read = path => readFileSync(new URL(path, root), 'utf8')
const source = read('alborz/pack1/story.gd').split('const LINES = ')[1].split('const NEXT')[0]
const scenes = JSON.parse(source)
const plates = {garden:0, farewell:1, sistan:2}
const escape = s => s.replaceAll('&','&amp;').replaceAll('<','&lt;')
let html = `<!doctype html>
<html lang="fa" dir="rtl"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>زال و سیمرغ · هنوز اینجام</title>
<style>
@font-face{font-family:Vazir;src:url('../alborz/art/Vazirmatn-Medium.ttf')}
body{color:#243443;background:#f8f0db;font:20px/1.95 Vazir,Tahoma,sans-serif;margin:0}
main{width:min(90%,820px);margin:50px auto}h1{font-size:clamp(38px,8vw,72px);line-height:1.3;margin:10px 0}
h2,b{color:#93512e}small{color:#366f6b}p{padding:10px 0;margin:0;border-bottom:1px solid #d5c6a9;break-inside:avoid}
i{display:block;color:#556a6d;font-style:normal;padding:20px 0;font-size:17px}
b{display:inline-block;min-width:84px;font-size:17px}
section{margin-top:42px}figure{margin:0;aspect-ratio:16/9;overflow:hidden;border-radius:6px;background-size:cover;background-position:center}
figure.panel{background-image:url('../alborz/pack1/painted/opening/panels.png');background-size:100% 301%}
@media print{section{break-before:page}figure{max-height:300px;print-color-adjust:exact}}
</style>
<main><small>زال و سیمرغ   /   فرزند البرز</small><h1>هنوز اینجام</h1>
<i>برداشتی آزاد از شاهنامه‌ی فردوسی. در این روایت، زال هنوز کودک است که سام به جست‌وجوی او می‌آید.</i>`
const titles=['دو ضربه','نرگس','گردنه‌ی باد','روی سنگ','پدر و پسر','هنگام رفتن','سیستان','پشت در','پاسخ']
for (const [i,[key,lines]] of Object.entries(scenes).entries()){
 html += '<section><h2>'+titles[i]+'</h2>'
 if(key in plates) html += '<figure class="panel" style="background-position:center '+plates[key]*50+'%"></figure>'
 if(key==='sam'||key==='door') html += '<figure style="background-image:url(../alborz/pack1/painted/opening/'+(key==='sam'?'meeting':'knocks')+'.png)"></figure>'
 for(const [name,line] of lines) html += name ? '<p><b>'+escape(name)+'</b>'+escape(line)+'</p>':'<i>'+escape(line)+'</i>'
 if(key==='door') html+='<i>بازیکن دو بار به در می‌زند. بعد از مکثی کوتاه، دو ضربه از پشت در می‌آید.</i>'
 html += '</section>'
}
writeFileSync(new URL('docs/Still-Here.html',root),html+'</main></html>')
console.log(Object.values(scenes).flat().length+' dialogue and narrative cues')
