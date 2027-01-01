// Applying a profile writes only what was selected and reports what will not load back.
const fs=require('fs'),vm=require('vm'),assert=require('assert');const {JSDOM}=require('../tools/dom/node_modules/jsdom');const p=__dirname+'/src/';
(async()=>{
 const dom=new JSDOM(fs.readFileSync(p+'index.html','utf8'),{url:'http://onu/panel/index.html?preview=1#profiles',runScripts:'outside-only'}),w=dom.window,c=dom.getInternalVMContext(),d=w.document;
 for(const f of ['translations.js','i18n.js','native-menu.js','mods.js','uplink.js','mackey.js','ploam.js','firmware.js','diagnostics.js','profiles.js','terminal.js','ux.js','layout.js','panel.js'])vm.runInContext(fs.readFileSync(p+f,'utf8').replace('const preview =','let preview ='),c);
 await new Promise(r=>setTimeout(r,30));w.ODILang.set('ru');const ev=s=>vm.runInContext(s,c);
 ev("preview=false;window.calls=[];window.asked=[];window.failMods=false;window.loads=0;api=async(a,f)=>{if(a==='mods'&&window.failMods)throw new Error('refused');window.calls.push([a,JSON.parse(JSON.stringify(f||{}))]);return {ok:'1'};};load=async()=>{window.loads++;};confirmAction=async(t,x)=>{window.asked.push(x);return false;};downloadJSON=()=>{window.saved=(window.saved||0)+1;};");
 const open=o=>{w.src=JSON.stringify({format:'odi-profile-v1',...o});ev('openProfile(parseProfile(window.src))');},pick=(...k)=>{for(const b of d.querySelectorAll('[data-profile-key]')){b.checked=k.includes(b.dataset.profileKey);}d.querySelector('[data-profile-key]').onchange();};
 const yes=()=>ev('confirmAction=async(t,x)=>{window.asked.push(x);return true;}');yes();
 open({settings:{GPON_PLOAM_PASSWD:'0000000000',GPON_PLOAM_FORMAT:'0',LOID:'abc'},mods:{MOD_VLANS:'123',MOD_SPEED:'1'}});
 assert(!d.querySelector('[data-profile-key=GPON_PLOAM_FORMAT]'),'password and format share one row');
 pick('GPON_PLOAM_PASSWD','MOD_VLANS');await ev('applyProfile()');
 assert.deepEqual(JSON.parse(JSON.stringify(w.calls)),[['save',{GPON_PLOAM_PASSWD:'0000000000',GPON_PLOAM_FORMAT:'0'}],['mods',{MOD_VLANS:'123'}]]);
 // The format alone makes the record different.
 ev("state.GPON_PLOAM_PASSWD='31323334353637383930';state.GPON_PLOAM_FORMAT='0'");open({settings:{GPON_PLOAM_PASSWD:'31323334353637383930',GPON_PLOAM_FORMAT:'1'}});assert(!d.querySelector('[data-profile-key=GPON_PLOAM_PASSWD]').disabled);
 // Partial success is read back from the device.
 w.calls.length=0;w.failMods=true;const n=w.loads;open({settings:{LOID:'zzz'},mods:{MOD_SPEED:'1'}});pick('LOID','MOD_SPEED');await ev('applyProfile()');assert.equal(w.loads,n+1);assert(/моды не подтверждены/.test(d.getElementById('notice').textContent));
 // Own software versions that mode 3 will switch on.
 ev("state.OMCI_OLT_MODE='0';state.sw_custom_version0='3.28.7.719';state.sw_custom_version1='';state.MOD_SWVER='0'");d.getElementById('prepare-eltex-profile').click();
 const box=()=>d.getElementById('profile-versions').textContent;assert(/3\.28\.7\.719/.test(box()),box());pick();assert.equal(box(),'');
 ev("state.sw_custom_version0=''");d.getElementById('prepare-eltex-profile').click();assert.equal(box(),'');
 // Export warns before the file is saved.
 ev("state.GPON_PLOAM_PASSWD='00000@0000';render()");w.asked.length=0;ev('confirmAction=async(t,x)=>{window.asked.push(x);return !/Запишите/.test(x);}');
 d.getElementById('profile-secrets').checked=true;await d.getElementById('export-profile').onclick();assert(w.asked.some(x=>/PLOAM/.test(x)));assert(!w.saved);
 d.getElementById('profile-secrets').checked=false;w.asked.length=0;await d.getElementById('export-profile').onclick();assert.equal(w.asked.length,0);assert.equal(w.saved,1);
 w.close();fs.writeFileSync(__dirname+'/profile-apply-test-report.json',JSON.stringify({result:'passed',environment:'jsdom + simulated API; no device writes',checks:['only selected settings and mods are sent','password and format are one choice','state re-read after partial success','software versions activated by OMCI mode 3 are shown','export warns about values that will not load back']},null,2));console.log('Profile apply tests passed');process.exit(0);
})().catch(e=>{console.error(e);process.exit(1);});
