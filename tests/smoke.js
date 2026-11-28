const fs=require('fs'),vm=require('vm'),assert=require('assert');
const js=fs.readFileSync('src/app.js','utf8');
assert.doesNotThrow(()=>new vm.Script(js));
for(const id of ['home','shelf','discover','import','profile','reader'])assert(fs.readFileSync('index.html','utf8').includes(`data-page="${id}"`),`Missing page ${id}`);
for(const fmt of ['.txt','.epub','.pdf'])assert(fs.readFileSync('index.html','utf8').includes(fmt),`Missing ${fmt} import`);
const css=fs.readFileSync('styles/app.css','utf8');assert(css.includes('.bottom-nav')&&css.includes('safe-area-inset-bottom')&&css.includes('@media(max-width:360px)'));
const sql=fs.readFileSync('supabase/schema.sql','utf8');assert(sql.includes('enable row level security')&&sql.includes('is_catalog_admin')&&!sql.toLowerCase().includes('service_role'));
const sw=fs.readFileSync('service-worker.js','utf8');assert(sw.includes('cache.addAll')&&sw.includes('respondWith')&&sw.includes('caches.match'));
console.log('静态冒烟测试通过：JavaScript 语法、6 个页面状态、TXT/EPUB/PDF 导入入口、移动端适配、Supabase RLS、PWA 本地缓存。');
