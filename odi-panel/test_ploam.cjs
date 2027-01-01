// The PLOAM password record: hex, ASCII and "as typed", plus the live readout.
const fs=require('fs'),vm=require('vm'),assert=require('assert');const {JSDOM}=require('../tools/dom/node_modules/jsdom');const p=__dirname+'/src/';
const files=['translations.js','i18n.js','native-menu.js','mods.js','uplink.js','mackey.js','ploam.js','firmware.js','diagnostics.js','profiles.js','terminal.js','ux.js','layout.js','panel.js'];
const wait=ms=>new Promise(r=>setTimeout(r,ms));
(async()=>{
 const st={csrf:'x',LOID_MIRROR_OK:'1',GPON_SN:'TEST12345678',GPON_PLOAM_FORMAT:'0',GPON_PLOAM_PASSWD:'0000000000',LOID:'user',LOID_PASSWD:'',OMCI_OLT_MODE:'3'};
 let live={ploam_text_rc:'0',ploam_hex_rc:'0',ploam_text:'password: 0000000000 \n\r',ploam_hex:'password: 0x30303030303030303030\n\r'};
 const dom=new JSDOM(fs.readFileSync(p+'index.html','utf8'),{url:'http://onu/panel/index.html#identity',runScripts:'outside-only'}),w=dom.window,c=dom.getInternalVMContext(),posts=[];
 w.fetch=async(u,o)=>{let out=u.endsWith('?ploam')?live:st;if(o&&o.method==='POST'){const f=Object.fromEntries(String(o.body).trim().split('\n').slice(2).map(l=>l.split('=')).map(([k,v])=>[k,Buffer.from(v,'hex').toString()]));posts.push(f);Object.assign(st,f);out={};}
  return {ok:true,status:200,text:async()=>Object.entries({...out,ok:'1'}).map(([k,v])=>k+'='+Buffer.from(v).toString('hex')).join('\n')};};
 w.confirm=()=>true;for(const f of files)vm.runInContext(fs.readFileSync(p+f,'utf8'),c);await wait(50);w.ODILang.set('ru');
 const ev=s=>vm.runInContext(s,c),d=w.document,pass=()=>d.querySelector('[name=GPON_PLOAM_PASSWD]'),fmt=()=>d.getElementById('ploam-format'),form=()=>pass().closest('form');
 const changed=()=>ev("controlChanged(document.querySelector('[name=GPON_PLOAM_PASSWD]'))"),save=()=>ev("save(document.querySelector('[data-settings=auth]'))"),pick=v=>{fmt().value=v;fmt().dispatchEvent(new w.Event('change'));};
 // A working 10-character record is shown as is and does not block the form.
 assert.equal(pass().value,'0000000000');assert.equal(fmt().value,'raw');assert.equal(changed(),false);assert(form().checkValidity());
 form().elements.LOID.value='user2';await save();assert.deepEqual(posts.at(-1),{LOID:'user2'});assert.equal(st.GPON_PLOAM_PASSWD,'0000000000');
 // Hex and back: the same characters, two different records.
 pick('0');assert.equal(pass().value,'30303030303030303030');assert.equal(changed(),true);await save();assert.equal(st.GPON_PLOAM_PASSWD,'30303030303030303030');assert.equal(st.GPON_PLOAM_FORMAT,'0');assert.equal(fmt().value,'0');
 pick('raw');assert.equal(pass().value,'0000000000');await save();assert.deepEqual(posts.at(-1),{GPON_PLOAM_PASSWD:'0000000000',GPON_PLOAM_FORMAT:'0'});assert.equal(fmt().value,'raw');
 for(const wrong of ['00000','000 000000','0000;00000']){pass().value=wrong;const n=posts.length;await save();assert.equal(posts.length,n,wrong);}
 // An unexpected record already on the stick does not lock the other fields.
 ev("state.GPON_PLOAM_PASSWD='abc';render()");st.GPON_PLOAM_PASSWD='abc';assert.equal(changed(),false);form().elements.LOID.value='user3';await save();assert.deepEqual(posts.at(-1),{LOID:'user3'});
 // Profiles keep the record and its format exactly.
 st.GPON_PLOAM_PASSWD='0000000000';ev("state.GPON_PLOAM_PASSWD='0000000000';render()");
 const back=JSON.parse(ev("JSON.stringify(parseProfile(JSON.stringify(exportProfile(true,'a','b'))))"));assert.equal(back.settings.GPON_PLOAM_PASSWD,'0000000000');assert.equal(back.settings.GPON_PLOAM_FORMAT,'0');assert(!back.rejected.includes('GPON_PLOAM_PASSWD'));
 // Live readout.
 const read=async()=>{d.getElementById('ploam-live').textContent='';d.getElementById('ploam-read').click();for(let i=0;i<200&&!d.getElementById('ploam-live').textContent;i++)await wait(20);return d.getElementById('ploam-live');};
 let box=await read();assert(box.querySelector('.ploam-verdict.ok'),box.innerHTML);assert(box.textContent.includes('30 30 30'));
 live={ploam_text_rc:'0',ploam_hex_rc:'0',ploam_text:'password:  \n\r',ploam_hex:'password: 0x00000000000000000000\n\r'};box=await read();assert(/нулевые байты/.test(box.textContent));
 live={ploam_text_rc:'0',ploam_hex_rc:'1',ploam_text:'password: 1234567890 ',ploam_hex:'READ_ERROR rc=1'};box=await read();assert(/Отличается/.test(box.textContent));
 for(const bad of [{ploam_text_rc:'143',ploam_hex_rc:'143',ploam_text:'READ_ERROR rc=143',ploam_hex:''},
  {ploam_text_rc:'1',ploam_hex_rc:'1',ploam_text:'READ_ERROR rc=1',ploam_hex:'password: 0x30303030303030303030\nREAD_ERROR rc=1'},
  {ploam_text_rc:'0',ploam_hex_rc:'1',ploam_text:'password:  \n\r',ploam_hex:''}]){live=bad;box=await read();assert(/не подтверждено/.test(box.textContent),box.textContent);assert(!box.querySelector('.ok'));}
 assert.equal(ev("ploamVerdict(parsePloamLive({ploam_text_rc:'0',ploam_hex_rc:'1',ploam_text:'password:  234567890 \\n\\r'}),'20323334353637383930').tone"),'ok');
 w.close();fs.writeFileSync(__dirname+'/ploam-test-report.json',JSON.stringify({result:'passed',environment:'jsdom + simulated API; no device writes',checks:['10-character record shown and kept as is','other fields save while it is stored','hex / as-typed conversion both ways','invalid as-typed values rejected','profile round trip keeps record and format','live password readout: match, zero bytes, mismatch, read error']},null,2));console.log('PLOAM record tests passed');process.exit(0);
})().catch(e=>{console.error(e);process.exit(1);});
