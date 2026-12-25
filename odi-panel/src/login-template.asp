<!doctype html>
<html lang="ru">
<head>
<meta charset="utf-8"><meta name="odi-panel-version" content="1.11.1"><meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate"><meta http-equiv="Pragma" content="no-cache"><meta http-equiv="Expires" content="0">
<meta name="viewport" content="width=device-width,initial-scale=1">
<script>try{if(localStorage.getItem('odi-panel-theme')==='light')document.documentElement.setAttribute('data-theme','light');}catch(e){}</script>
<title>ODI Control Panel · Вход</title>
<link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 32'%3E%3Crect width='32' height='32' rx='7' fill='%23f8b444'/%3E%3Cpath d='M7 16h18M12 16c4 0 3-8 7-8h6M12 16c4 0 3 8 7 8h6' fill='none' stroke='%23281800' stroke-width='3' stroke-linecap='round'/%3E%3Ccircle cx='7.5' cy='16' r='3.5' fill='%23281800'/%3E%3C/svg%3E">
<script src="md5.js" type="text/javascript"></script>
<script>
function setpass() {
 <% passwd2xmit(); %>
}
</script>
<style>
/* UI-TOKENS:START */
/* Shared by the panel, factory forms and the pre-authentication login. */
/* Fonts are served from the stick itself (SIL OFL 1.1, see /panel/fonts/OFL.txt); no external requests. */
@font-face { font-family: "Exo 2"; font-style: normal; font-weight: 100 900; font-display: swap; src: url("/panel/fonts/exo-2-cyrillic.woff2") format("woff2"); unicode-range: U+0301,U+0400-045F,U+0490-0491,U+04B0-04B1,U+2116; }
@font-face { font-family: "Exo 2"; font-style: normal; font-weight: 100 900; font-display: swap; src: url("/panel/fonts/exo-2-latin.woff2") format("woff2"); unicode-range: U+0000-00FF,U+0131,U+0152-0153,U+02BB-02BC,U+02C6,U+02DA,U+02DC,U+0304,U+0308,U+0329,U+2000-206F,U+20AC,U+2122,U+2191,U+2193,U+2212,U+2215,U+FEFF,U+FFFD; }
@font-face { font-family: "JetBrains Mono"; font-style: normal; font-weight: 100 800; font-display: swap; src: url("/panel/fonts/jetbrains-mono-cyrillic.woff2") format("woff2"); unicode-range: U+0301,U+0400-045F,U+0490-0491,U+04B0-04B1,U+2116; }
@font-face { font-family: "JetBrains Mono"; font-style: normal; font-weight: 100 800; font-display: swap; src: url("/panel/fonts/jetbrains-mono-latin.woff2") format("woff2"); unicode-range: U+0000-00FF,U+0131,U+0152-0153,U+02BB-02BC,U+02C6,U+02DA,U+02DC,U+0304,U+0308,U+0329,U+2000-206F,U+20AC,U+2122,U+2191,U+2193,U+2212,U+2215,U+FEFF,U+FFFD; }
:root {
  color-scheme: dark;
  --font-ui: "Exo 2", -apple-system, BlinkMacSystemFont, "Segoe UI", Arial, sans-serif;
  --font-mono: "JetBrains Mono", ui-monospace, SFMono-Regular, Consolas, monospace;
  --text-small: 12px;
  --text-body: 14px;
  --text-title: 18px;
  --text-page: 30px;
  /* Dark is the default theme; [data-theme=light] below redefines the colours only. */
  --ink: #eceef1;
  --muted: #b4bac3;
  --dim: #9ba2ac;
  --line: #30353c;
  --field-line: #7c838d;
  --field: #1c2025;
  --accent: #f8b444;
  --on-accent: #281800;
  --accent-soft: rgba(248, 180, 68, .12);
  --accent-line: rgba(248, 180, 68, .32);
  --blue: #ffc365;
  --nav: #15181c;
  --nav-line: #282d34;
  --bg: #101216;
  --surface: #191c20;
  --surface-soft: #22262d;
  --green: #71d9ad;
  --green-soft: rgba(113, 217, 173, .12);
  --amber: #ffab7a;
  --amber-soft: rgba(255, 171, 122, .10);
  --amber-line: rgba(255, 171, 122, .32);
  --danger: #ffb4ab;
  --danger-soft: rgba(255, 180, 171, .07);
  --danger-line: rgba(255, 180, 171, .45);
  --violet: #a9b1e0;
  --radius-card: 16px;
  --radius-control: 10px;
  --control-height: 44px;
  --space-card: 24px;
  --surface-top: #1c2025;
  --series: #86a9e4;
  --shadow: 0 1px 3px rgba(0, 0, 0, .22);
  --glow: radial-gradient(ellipse 50% 75% at 77% 36%, rgba(248, 180, 68, .065), transparent 72%);
}
:root[data-theme=light] {
  color-scheme: light;
  --ink: #1b1f24;
  --muted: #4d5560;
  --dim: #5c6470;
  --line: #d6dae0;
  --field-line: #8b93a0;
  --field: #fff;
  --accent-soft: rgba(248, 180, 68, .17);
  --accent-line: rgba(190, 128, 20, .45);
  --blue: #7a5200;
  --nav: #fff;
  --nav-line: #dce1ea;
  --bg: #eef0f3;
  --surface: #fff;
  --surface-soft: #f3f5f8;
  --green: #00694a;
  --green-soft: rgba(0, 135, 95, .10);
  --amber: #9a4310;
  --amber-soft: #fff1e8;
  --amber-line: #eab694;
  --danger: #9c342d;
  --danger-soft: #fff6f5;
  --danger-line: #e0aaa3;
  --violet: #5a63b0;
  --surface-top: #fff;
  --series: #3f6fbf;
  --shadow: 0 1px 2px rgba(20, 24, 30, .06);
}
html { -webkit-text-size-adjust: 100%; text-size-adjust: 100%; }
* { box-sizing: border-box; }
body { font: var(--text-body)/1.5 var(--font-ui); color: var(--ink); -webkit-font-smoothing: antialiased; }
button, input, select, textarea { font: inherit; }
select { min-height: var(--control-height); }
input[type=file] {
  display: block; width: 100%; max-width: 100%; min-width: 0; padding: 7px 9px;
  border: 1px solid var(--field-line); border-radius: var(--radius-control);
  background: var(--field); color: var(--ink); font: inherit;
}
input[type=file]::file-selector-button {
  margin-right: 12px;
  border: 1px solid var(--line);
  border-radius: 8px;
  padding: 5px 12px;
  background: var(--surface-soft);
  color: var(--ink);
  font: inherit;
  cursor: pointer;
}
:focus-visible { outline: 3px solid var(--blue); outline-offset: 3px; }
[hidden] { display: none !important; }

.language-switch { display: inline-flex; gap: 2px; padding: 3px; border: 1px solid var(--line); border-radius: 99px; background: var(--surface-soft); flex-shrink: 0; }
.language-switch button { min-width: 43px; min-height: 36px; margin: 0; padding: 0 11px; border: 0; border-radius: 99px; font: 700 var(--text-small)/1.4 var(--font-ui); color: var(--muted); background: transparent; cursor: pointer; }
.language-switch button[aria-pressed=true] { background: var(--accent); color: var(--on-accent); }

/* Moon in the dark theme, sun in the light one. */
.icon-button { display: grid; place-items: center; flex: none; width: 42px; height: 42px; min-height: 0; margin: 0; padding: 0; border: 1px solid var(--line); border-radius: 50%; background: var(--surface-soft); color: var(--muted); cursor: pointer; }
.icon-button:hover { color: var(--ink); }
.icon-button:disabled { opacity: .5; cursor: not-allowed; }
.icon-sun, [data-theme=light] .icon-moon { display: none; }
[data-theme=light] .icon-sun { display: block; }

/* UI-TOKENS:END */
:root{background:var(--bg)}
body{margin:0;min-height:100vh;display:flex;flex-direction:column}
header{display:flex;justify-content:space-between;align-items:center;gap:14px;min-height:64px;padding:10px 28px;background:var(--nav);border-bottom:1px solid var(--nav-line)}
.brand{display:flex;align-items:center;gap:11px;font:700 16px/1 var(--font-ui);letter-spacing:-.01em}.brand b{color:var(--blue)}
.mark{display:grid;place-items:center;width:34px;height:34px;border:1px solid var(--accent-line);border-radius:10px;background:var(--accent-soft);color:var(--blue);font-size:20px}
.brand b{font-weight:inherit}
.top{display:flex;align-items:center;gap:14px}
main{flex:1;display:grid;grid-template-columns:minmax(0,1.12fr) minmax(0,440px);align-items:center;gap:60px;width:100%;max-width:1140px;margin:0 auto;padding:40px 40px 72px}
.shell{flex:1;display:flex;background:var(--glow)}
.eyebrow{margin:0 0 12px;font-size:var(--text-small);font-weight:700;letter-spacing:.14em;color:var(--blue)}
h1{margin:0;font-size:clamp(38px,5vw,62px);font-weight:700;line-height:1.1;letter-spacing:-.045em}
.lede{max-width:500px;margin:24px 0 0;font-size:17px;line-height:1.7;color:var(--muted)}
.features{display:grid;gap:19px;margin:38px 0 0;padding:0;list-style:none}.features li{display:flex;align-items:center;gap:13px}.features svg{flex:none;color:var(--blue)}
.card{padding:42px;background:linear-gradient(160deg,var(--surface-top),var(--surface));border:1px solid var(--line);border-radius:28px;box-shadow:0 25px 75px rgba(0,0,0,.22)}
[data-theme=light] .card{box-shadow:0 25px 75px rgba(20,24,30,.12)}
.lock{display:grid;place-items:center;width:58px;height:58px;margin-bottom:28px;border:1px solid var(--accent-line);border-radius:16px;background:var(--accent-soft);color:var(--blue)}
h2{margin:0;font-size:26px;font-weight:650;line-height:1.25;letter-spacing:-.025em}
.intro{margin:12px 0 26px;color:var(--muted)}
label{display:block;margin:0 0 8px;font-size:13px;font-weight:600}
.field{margin-bottom:18px}
input:not([type=hidden]):not([type=submit]){width:100%;height:50px;padding:10px 16px;border:1px solid var(--field-line);border-radius:12px;background:var(--field);color:var(--ink)}input:not([type=submit]):focus{border-color:var(--accent);outline:2px solid var(--accent-line);outline-offset:0}
.password{position:relative}.password input{padding-right:100px!important}
.reveal{position:absolute;right:8px;top:8px;height:34px;padding:0 12px;border:0;border-radius:8px;background:var(--surface-soft);color:var(--ink);font-size:var(--text-small);cursor:pointer}
.submit{display:block;width:100%;height:52px;margin-top:24px;border:0;border-radius:14px;background:var(--accent);color:var(--on-accent);font-size:15px;font-weight:650;cursor:pointer}.submit:hover{filter:brightness(1.06)}
footer{padding:16px 20px 24px;text-align:center;font-size:var(--text-small);color:var(--muted)}
.captcha{display:flex;gap:12px;align-items:center}.captcha img{border:1px solid var(--line);border-radius:4px;background:#fff}
@media(max-width:900px){main{grid-template-columns:minmax(0,460px);justify-content:center;align-content:center;gap:30px;padding:30px 20px 40px}.lede,.features{display:none}h1{font-size:32px}}
@media(max-width:480px){header{padding:10px 16px}.card{padding:28px 22px;border-radius:22px}.lock{display:none}main{padding:24px 16px 36px}}
</style>
</head>
<body>
<header><div class="brand"><span class="mark"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5.8 12H18M10 12c2.5 0 2.5-6 5-6h3M10 12c2.5 0 2.5 6 5 6h3"/><circle cx="4" cy="12" r="1.8" fill="currentColor"/><circle cx="19.8" cy="6" r="1.7"/><circle cx="19.8" cy="12" r="1.7" fill="currentColor"/><circle cx="19.8" cy="18" r="1.7"/></svg></span><span>ODI <b>Control Panel</b></span></div><div class="top"><div class="language-switch" id="language" role="group" aria-label="Language / Язык" data-no-translate><button type="button" data-language="ru" aria-pressed="true">RU</button><button type="button" data-language="en" aria-pressed="false">EN</button></div><button type="button" class="icon-button" id="theme" aria-label="Сменить тему"><svg class="icon-moon" width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round" aria-hidden="true"><path d="M20 14.5A8.5 8.5 0 1 1 9.5 4a7 7 0 0 0 10.5 10.5z"/></svg><svg class="icon-sun" width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" aria-hidden="true"><path d="M12 8a4 4 0 1 0 0 8 4 4 0 0 0 0-8z M12 2v2 M12 20v2 M2 12h2 M20 12h2 M5 5l1.4 1.4 M17.6 17.6L19 19 M5 19l1.4-1.4 M17.6 6.4L19 5"/></svg></button></div></header>
<div class="shell"><main><div>
<p class="eyebrow">ODI CONTROL PANEL</p>
<h1 data-en="Administrator sign-in">Вход администратора</h1>
<p class="lede" data-en="Set up and monitor a GPON SFP stick from one page.">Настройка и контроль GPON SFP-стика на одной странице.</p>
<ul class="features"><li><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 12h3l3-8 4 16 3-8h5"/></svg><span data-en="PON registration and optical levels">Регистрация PON и уровни оптики</span></li><li><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4 5h7l2 3h7v12H4z M8 12h8 M8 16h5"/></svg><span data-en="Profiles for moving settings from an ONT">Профили для переноса настроек с ONT</span></li><li><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4 5h16v6H4z M4 13h16v6H4z M7.5 8h.01 M7.5 16h.01"/></svg><span data-en="Two firmware banks">Два банка прошивки</span></li></ul>
</div><section class="card" aria-labelledby="heading"><div class="lock"><svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M6 11h12v9H6z M8.5 11V8a3.5 3.5 0 0 1 7 0v3"/></svg></div>
<p class="eyebrow">ODI / ACCESS</p>
<h2 id="heading" data-en="Panel access">Доступ к панели</h2>
<p class="intro" data-en="Use your device account to continue.">Войдите под учётной записью устройства.</p>
<form action="/boaform/admin/formLogin" method="POST" name="cmlogin" onsubmit="setpass()">
<input type="hidden" name="challenge">
<div class="field"><label for="username" data-en="Username">Имя пользователя</label><input id="username" name="username" maxlength="30" autocomplete="username" autocapitalize="none" spellcheck="false"></div>
<div class="field"><label for="password" data-en="Password">Пароль</label><div class="password"><input id="password" type="password" name="password" maxlength="30" autocomplete="current-password"><button class="reveal" type="button" id="reveal" aria-controls="password" aria-pressed="false">Показать</button></div></div>
<!-- CAPTCHA -->
<input class="submit" type="submit" name="save" value="Войти" id="submit">
<input type="hidden" value="/admin/login.asp" name="submit-url">
</form>
</section></main></div>
<footer><span data-en="Local device management">Локальное управление устройством</span> · ODI Control Panel 1.11.1</footer>
<script>
(function(){
 var language=document.getElementById('language'),pass=document.getElementById('password'),reveal=document.getElementById('reveal'),lang='ru';
 var labels=document.querySelectorAll('[data-en]');
 for(var i=0;i<labels.length;i++)labels[i].setAttribute('data-ru',labels[i].textContent);
 try{lang=localStorage.getItem('odi-panel-language')||(/^ru/i.test(navigator.language)?'ru':'en');}catch(e){}
 function paint(){
  lang=lang==='en'?'en':'ru';var buttons=language.querySelectorAll('[data-language]');for(var b=0;b<buttons.length;b++)buttons[b].setAttribute('aria-pressed',String(buttons[b].getAttribute('data-language')===lang));document.documentElement.lang=lang;
  document.title=lang==='en'?'ODI Control Panel · Sign in':'ODI Control Panel · Вход';
  for(var i=0;i<labels.length;i++)labels[i].textContent=labels[i].getAttribute('data-'+lang);
  document.getElementById('submit').value=lang==='en'?'Sign in':'Войти';
  reveal.textContent=pass.type==='password'?(lang==='en'?'Show':'Показать'):(lang==='en'?'Hide':'Скрыть');
 }
 document.getElementById('theme').onclick=function(){var root=document.documentElement,light=root.getAttribute('data-theme')==='light';if(light)root.removeAttribute('data-theme');else root.setAttribute('data-theme','light');try{localStorage.setItem('odi-panel-theme',light?'dark':'light');}catch(e){}};
 language.onclick=function(e){var next=e.target.getAttribute('data-language');if(!next)return;lang=next;try{localStorage.setItem('odi-panel-language',lang);}catch(e){}paint();};
 reveal.onclick=function(){pass.type=pass.type==='password'?'text':'password';reveal.setAttribute('aria-pressed',pass.type==='text'?'true':'false');paint();};
 paint();
})();
</script>
</body></html>
