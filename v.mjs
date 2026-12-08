import puppeteer from 'puppeteer-core';
const b=await puppeteer.launch({executablePath:'/usr/local/bin/chromium',args:['--no-sandbox','--disable-gpu-sandbox','--use-gl=angle','--use-angle=swiftshader','--enable-unsafe-swiftshader']});
const p=await b.newPage(); await p.setViewport({width:1280,height:800});
await p.goto('https://1433223-ren.github.io/naifrog-christmas-tree/',{waitUntil:'networkidle2',timeout:90000});
await new Promise(r=>setTimeout(r,1200));
const info = await p.evaluate(async()=>{
  const a=document.getElementById('mochi-vocal');
  const r=await fetch(a.src,{method:'HEAD'});
  return {len:r.headers.get('content-length'), ct:r.headers.get('content-type'), src:a.src};
});
console.log(JSON.stringify(info));
await b.close();
