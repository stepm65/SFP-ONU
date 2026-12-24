// Sections, unsaved-change list, theme, file box and optical readings of the 1.10 layout.
const {JSDOM}=require('../tools/dom/node_modules/jsdom'),fs=require('fs'),vm=require('vm'),assert=require('assert');
const p=__dirname,wait=()=>new Promise(r=>setTimeout(r,25)),checks=[];
(async()=>{
 const dom=new JSDOM(fs.readFileSync(p+'/src/index.html','utf8'),{url:'http://onu/panel/index.html?preview=1#identity',runScripts:'outside-only'}),w=dom.window,d=w.document,c=dom.getInternalVMContext(),run=s=>vm.runInContext(s,c);
 w.localStorage.setItem('odi-panel-language','ru');
 for(const f of ['translations.js','i18n.js','native-menu.js','mods.js','uplink.js','mackey.js','ploam.js','firmware.js','diagnostics.js','profiles.js','terminal.js','ux.js','layout.js','panel.js'])run(fs.readFileSync(p+'/src/'+f,'utf8').replace('const preview =','let preview ='));
 await wait();const input=(el,v)=>{el.value=v;el.dispatchEvent(new w.Event('input',{bubbles:true}));},pane=id=>d.getElementById('pane-'+id);
 assert(!pane('auth').hidden);assert.equal(d.querySelectorAll('[data-pane]:not([hidden])').length,1);
 input(d.querySelector('[name=LOID]'),'home<b>');input(d.querySelector('[name=LOID_PASSWD]'),'secret-word');
 let box=pane('auth').querySelector('.changes');assert(box.textContent.includes('Изменено · 2'));assert(box.textContent.includes('example-onu → home<b>'));assert(!box.querySelector('[data-no-translate] b'));assert(!box.textContent.includes('secret-word'));
 d.querySelector('[data-pane-open=omci]').click();assert(pane('auth').hidden&&!pane('omci').hidden);assert(d.querySelector('[data-pane-open=auth]').classList.contains('unsaved'));assert.equal(d.querySelector('[name=LOID]').value,'home<b>');
 d.querySelector('[name=OMCI_OLT_MODE]').value='0';d.querySelector('[name=OMCI_OLT_MODE]').dispatchEvent(new w.Event('change',{bubbles:true}));assert(pane('omci').querySelector('.changes').textContent.includes('3 · Пользовательский → 0 · Стандартный'));
 w.ODILang.set('en');await wait();assert(pane('auth').querySelector('.changes').textContent.includes('Changed · 2'));w.ODILang.set('ru');await wait();
 d.querySelector('[data-settings=auth]').reset();d.querySelector('[data-settings=auth]').dispatchEvent(new w.Event('input',{bubbles:true}));assert(!pane('auth').querySelector('.changes'));
 checks.push('one section visible, drafts and unsaved marks survive switching','changes listed old → new, escaped, translated, credentials masked');
 run('dirty=false;render()');assert(!pane('omci').hidden);checks.push('the open section is kept when data is reloaded');
 const toggle=d.querySelector('[data-theme-toggle]');assert(!d.documentElement.hasAttribute('data-theme'));toggle.click();assert.equal(d.documentElement.dataset.theme,'light');assert.equal(w.localStorage.getItem('odi-panel-theme'),'light');toggle.click();assert(!d.documentElement.hasAttribute('data-theme'));checks.push('dark by default; the switch is remembered');
 // Real readings, not the preview sample.
 run("preview=false;location.hash='#overview';render();clearTimeout(liveTimer);pollLive=async()=>{};live={};liveAt=0;paintLive();");
 const live=()=>d.getElementById('overview-live').textContent;assert(live().includes('Нет данных'));assert.equal(d.querySelectorAll('#optic-tiles path').length,0);assert.equal(d.getElementById('pon-chip').dataset.tone,'unknown');
 const reading=(stage,rx,up)=>({pon_state:'ONU State: '+stage,'optic_rx-power':'Rx Power: '+rx+' dBm','optic_tx-power':'READ_ERROR',optic_temperature:'47.6 C',optic_voltage:'3.28 V','optic_bias-current':'12.4 mA',sampled_uptime:up,link_actual:'lan_sds_mode = 5'});
 for(const [stage,rx,up] of [['O4','-18.5','60'],['O5','-18.25','90061']]){w.reading=reading(stage,rx,up);run('recordPonObservation(reading);recordOptics(reading);live=reading;liveAt=Date.now();liveError="";paintLive()');await wait();}
 assert(live().includes('Зарегистрирован')&&live().includes('O4 → O5')&&live().includes('1 д 1 ч'),live());assert(d.getElementById('optic-tiles').textContent.includes('−18,3dBm'));assert(d.getElementById('optic-tiles').textContent.includes('—'));assert(d.querySelector('.line.c1')&&!d.querySelector('.line.c2'));assert(d.getElementById('port-actual').textContent.includes('HiSGMII MAC'));
 assert.equal(d.querySelector('#main>.page-heading').nextElementSibling.id,'section-nav');
 d.querySelector('[data-range="5"]').focus();d.querySelector('[data-range="5"]').click();assert.equal(d.querySelector('[data-range][aria-pressed=true]').dataset.range,'5');assert.equal(d.activeElement.dataset.range,'5');checks.push('tabs follow the page heading; the chart period is kept, with focus, across refreshes');
 run('liveAt=Date.now()-60000;paintLive()');assert(!live().includes('Зарегистрирован'));assert.equal(d.getElementById('pon-chip').dataset.tone,'unknown');
 run('liveAt=Date.now();live={...reading,pon_state:"ONU State: O3"};paintLive()');assert(live().includes('Не завершена'));assert.equal(d.getElementById('pon-chip').dataset.tone,'waiting');
 checks.push('overview shows device readings, unread values stay unread, stale data is never shown as registered');
 run("preview=true;location.hash='#firmware';render()");const file=d.getElementById('firmware-file');assert(file.required&&file.name==='binary'&&file.closest('.drop'));Object.defineProperty(file,'files',{value:[new w.File(['x'],'fw<i>.tar')]});file.dispatchEvent(new w.Event('change'));assert.equal(file.closest('.drop').querySelector('b').textContent,'fw<i>.tar');checks.push('file box keeps the native input and shows the chosen name');
 w.close();fs.writeFileSync(p+'/awg-layout-test-report.json',JSON.stringify({result:'passed',environment:'jsdom; no device',checks},null,2));console.log('Layout:',checks.length,'checks passed');
})().catch(e=>{console.error(e);process.exit(1)});
