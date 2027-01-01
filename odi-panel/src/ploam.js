'use strict';
// Three ways to write the 10-byte password: '0' hex and '1' ASCII are both stored
// as 20 hex digits; 'raw' is stored exactly as typed, like "flash set" does.
function ploamIsHex(text){return /^[0-9a-f]{20}$/i.test(String(text));}
function ploamHex(text,format){
 if(format==='raw'){if(!/^[\x20-\x7e]{10}$/.test(text))throw new Error(bi('Запись без перевода: ровно 10 символов.','Stored as typed: exactly 10 characters.'));return encode(text);}
 if(format==='1'){if(!/^[\x20-\x7e]{10}$/.test(text))throw new Error('ASCII PLOAM должен содержать ровно 10 печатных символов.');return encode(text);}
 if(!/^[0-9a-f]{20}$/i.test(text))throw new Error('HEX PLOAM должен содержать ровно 20 hex-цифр.');return text.toLowerCase();
}
function ploamAscii(hex){const plain=decode(hex);if(!/^[\x20-\x7e]{10}$/.test(plain))throw new Error('Этот пароль нельзя показать как печатный ASCII. Используйте HEX.');return plain;}
function controlValue(el){
 if(el.name!=='GPON_PLOAM_PASSWD')return el.value;
 if(el.dataset.format!=='raw')return ploamHex(el.value,el.dataset.format||'0');
 // A record the stick already holds is never rejected or rewritten.
 if(el.value!==state.GPON_PLOAM_PASSWD&&!/^[A-Za-z0-9._-]{10}$/.test(el.value))throw new Error(bi('Запись без перевода: ровно 10 символов, латинские буквы, цифры, точка, дефис или подчёркивание.','Stored as typed: exactly 10 letters, digits, dots, hyphens or underscores.'));
 return el.value;
}
function setControlValue(el,val){el.value=el.name==='GPON_PLOAM_PASSWD'&&el.dataset.format==='1'?ploamAscii(val):val;}
function configurePloam(input,select,mode){input.dataset.format=mode;select.value=mode;input.maxLength=mode==='0'?20:10;if(mode==='raw')input.removeAttribute('pattern');else input.pattern=mode==='1'?'[ -~]{10}':'[0-9a-fA-F]{20}';input.required=select.dataset.edited==='1';}
function bindPloamSwitch(input,select){select.onchange=()=>{
 const next=select.value,previous=input.dataset.format||'0';let converted=input.value,needsEntry=false;
 if(input.value){
  try{const hex=ploamHex(input.value,previous);converted=next==='0'?hex:ploamAscii(hex);}
  catch(_){
   // A format is also an input mode: allow choosing it before entering a
   // complete password. Retain the draft instead of discarding or padding it.
   try{ploamHex(input.value,next);}catch(_){needsEntry=true;}
  }
 }
 input.value=converted;select.dataset.edited='1';dirty=true;configurePloam(input,select,next);
 if(needsEntry)toast(next==='raw'?bi('Введите 10 символов: они запишутся без перевода в hex.','Enter 10 characters: they are stored without hex conversion.'):next==='1'?'Формат переключён. Введите 10 печатных ASCII-символов или вернитесь в HEX, чтобы сохранить исходное значение.':'Формат переключён. Введите 20 hex-цифр пароля.');
};}
function bindPloam(){const input=document.querySelector('[name=GPON_PLOAM_PASSWD]'),select=document.getElementById('ploam-format');if(!input||!select)return;
 const hex=input.value;let mode=hex&&!ploamIsHex(hex)?'raw':state.GPON_PLOAM_FORMAT==='1'?'1':'0';
 if(mode==='1'&&hex){try{input.value=ploamAscii(hex);}catch(_){mode='0';}}
 delete select.dataset.edited;configurePloam(input,select,mode);bindPloamSwitch(input,select);bindPloamRead();
}

function controlChanged(el){if(el.name==='GPON_PLOAM_PASSWD'&&el.value===''&&state[el.name]==='')return false;try{if(el.name!=='GPON_PLOAM_PASSWD')return el.value!==state[el.name];const saved=String(state[el.name]||'');return controlValue(el)!==(ploamIsHex(saved)?saved.toLowerCase():saved);}catch(_){return true;}}
function captureDrafts(savedForm){return Array.from(document.querySelectorAll('[data-settings]')).filter(f=>f!==savedForm&&Array.from(f.querySelectorAll('input,select')).some(e=>(e.name&&(!e.disabled||f.dataset.settings.startsWith('mod-'))&&controlChanged(e))||e.dataset.edited==='1')).map(f=>({id:f.dataset.settings,fields:Array.from(f.querySelectorAll('input,select')).filter(e=>(!e.disabled||f.dataset.settings.startsWith('mod-'))&&(e.name||e.id==='ploam-format')).map(e=>({name:e.name,id:e.id,value:e.value,format:e.dataset.format,edited:e.dataset.edited}))}));}
function restoreDrafts(drafts){for(const draft of drafts){const f=document.querySelector('[data-settings="'+draft.id+'"]');if(!f)continue;for(const v of draft.fields){const el=v.name?f.elements[v.name]:document.getElementById(v.id);if(!el)continue;el.value=v.value;if(v.format!==undefined)el.dataset.format=v.format;if(v.edited!==undefined)el.dataset.edited=v.edited;}const input=f.elements.GPON_PLOAM_PASSWD,select=f.querySelector('#ploam-format');if(input&&select){configurePloam(input,select,input.dataset.format||'0');bindPloamSwitch(input,select);}}}
// What the PON driver holds right now, next to what is saved.
function parsePloamLive(data){
 // Only a command that finished without an error is trusted. diag ends the text with one space.
 const text=data.ploam_text_rc==='0'?/password: ?([^\r\n]*)/i.exec(data.ploam_text||''):null,hex=data.ploam_hex_rc==='0'?/0x([0-9a-f]{20})(?![0-9a-f])/i.exec(data.ploam_hex||''):null;
 return {text:text?text[1].replace(/ $/,''):null,hex:hex?hex[1].toLowerCase():null};
}
function ploamVerdict(live,saved){
 const unknown={tone:'warn',text:bi('Чтение не подтверждено: стик не вернул все десять байтов. Повторите.','Not confirmed: the stick did not return all ten bytes. Read again.')};
 const hex=live.hex||(live.text!==null&&/^[\x20-\x7e]{10}$/.test(live.text)?encode(live.text):null);
 if(!hex)return unknown;
 if(/^0+$/.test(hex))return {tone:'warn',text:bi('Стик держит пустой пароль: нулевые байты. Если O5 держится, ничего не меняйте.','The stick holds an empty password: zero bytes. If O5 is stable, change nothing.')};
 if(!saved)return {tone:'info',text:bi('В настройках пароль не задан.','No password is saved in settings.')};
 const want=ploamIsHex(saved)?saved.toLowerCase():/^[\x20-\x7e]+$/.test(saved)?encode(saved):'';
 if(hex===want)return {tone:'ok',text:bi('Совпадает с сохранённым паролем.','Matches the saved password.')};
 return {tone:'warn',text:bi('Отличается от сохранённого. Новый пароль начинает действовать после перезагрузки.','Differs from the saved password. A new password takes effect after a reboot.')};
}
function paintPloamLive(data){
 const box=document.getElementById('ploam-live');if(!box)return;const live=parsePloamLive(data),verdict=ploamVerdict(live,state.GPON_PLOAM_PASSWD);
 box.innerHTML='<dl class="ploam-values" data-no-translate><div><dt>'+bi('Текст','Text')+'</dt><dd class="mono">'+esc(live.text||'—')+'</dd></div><div><dt>'+bi('Байты','Bytes')+'</dt><dd class="mono">'+esc(live.hex?live.hex.match(/../g).join(' '):'—')+'</dd></div><div><dt>'+bi('Прочитано','Read at')+'</dt><dd class="mono">'+esc(new Date().toLocaleTimeString())+'</dd></div></dl><p class="ploam-verdict '+verdict.tone+'">'+esc(verdict.text)+'</p>';
}
function bindPloamRead(){
 const button=document.getElementById('ploam-read');if(!button)return;
 button.onclick=async()=>{
  if(busy)return;
  if(preview){paintPloamLive({ploam_text_rc:'0',ploam_hex_rc:'0',ploam_text:'password: '+(ploamIsHex(state.GPON_PLOAM_PASSWD)?ploamAscii(state.GPON_PLOAM_PASSWD):state.GPON_PLOAM_PASSWD),ploam_hex:'password: 0x'+(ploamIsHex(state.GPON_PLOAM_PASSWD)?state.GPON_PLOAM_PASSWD:encode(state.GPON_PLOAM_PASSWD))});return;}
  button.disabled=true;document.getElementById('ploam-live').replaceChildren();
  try{await pauseLive();paintPloamLive(await readApi('ploam'));}catch(e){toast(e.message,true);}finally{button.disabled=false;restartLive();}
 };
}
