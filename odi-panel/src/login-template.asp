<!doctype html>
<html lang="ru">
<head>
<meta charset="utf-8"><meta name="odi-panel-version" content="1.10.0"><meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate"><meta http-equiv="Pragma" content="no-cache"><meta http-equiv="Expires" content="0">
<meta name="viewport" content="width=device-width,initial-scale=1">
<script>try{if(localStorage.getItem('odi-panel-theme')==='light')document.documentElement.setAttribute('data-theme','light');}catch(e){}</script>
<title>ODI · Вход</title>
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
@font-face { font-family: "Jura"; font-style: normal; font-weight: 300 700; font-display: swap; src: url("/panel/fonts/jura-cyrillic.woff2") format("woff2"); unicode-range: U+0301,U+0400-045F,U+0490-0491,U+04B0-04B1,U+2116; }
@font-face { font-family: "Jura"; font-style: normal; font-weight: 300 700; font-display: swap; src: url("/panel/fonts/jura-latin.woff2") format("woff2"); unicode-range: U+0000-00FF,U+0131,U+0152-0153,U+02BB-02BC,U+02C6,U+02DA,U+02DC,U+0304,U+0308,U+0329,U+2000-206F,U+20AC,U+2122,U+2191,U+2193,U+2212,U+2215,U+FEFF,U+FFFD; }
@font-face { font-family: "JetBrains Mono"; font-style: normal; font-weight: 100 800; font-display: swap; src: url("/panel/fonts/jetbrains-mono-cyrillic.woff2") format("woff2"); unicode-range: U+0301,U+0400-045F,U+0490-0491,U+04B0-04B1,U+2116; }
@font-face { font-family: "JetBrains Mono"; font-style: normal; font-weight: 100 800; font-display: swap; src: url("/panel/fonts/jetbrains-mono-latin.woff2") format("woff2"); unicode-range: U+0000-00FF,U+0131,U+0152-0153,U+02BB-02BC,U+02C6,U+02DA,U+02DC,U+0304,U+0308,U+0329,U+2000-206F,U+20AC,U+2122,U+2191,U+2193,U+2212,U+2215,U+FEFF,U+FFFD; }
:root {
  color-scheme: dark;
  --font-ui: "Exo 2", -apple-system, BlinkMacSystemFont, "Segoe UI", Arial, sans-serif;
  --font-display: "Jura", "Exo 2", "Segoe UI", Arial, sans-serif;
  --font-mono: "JetBrains Mono", ui-monospace, SFMono-Regular, Consolas, monospace;
  --text-small: 12px;
  --text-body: 14px;
  --text-title: 18px;
  --text-page: 30px;
  /* Dark is the default theme; [data-theme=light] below redefines the colours only. */
  --ink: #ecf6f9;
  --muted: #9db7c3;
  --dim: #86a5b3;
  --line: #244754;
  --field-line: #456f7e;
  --field: #0b1f29;
  --accent: #24c6d4;
  --on-accent: #062b33;
  --accent-soft: rgba(36, 198, 212, .12);
  --accent-line: rgba(36, 198, 212, .34);
  --blue: #4fd6e2;
  --nav: #0c202a;
  --nav-line: #1d3a46;
  --bg: #08161d;
  --surface: #0f2833;
  --surface-soft: #153441;
  --green: #66e1b4;
  --green-soft: rgba(102, 225, 180, .12);
  --amber: #ffc56c;
  --amber-soft: rgba(255, 197, 108, .12);
  --amber-line: rgba(255, 197, 108, .34);
  --danger: #ffb09f;
  --danger-soft: rgba(255, 176, 159, .10);
  --danger-line: rgba(255, 176, 159, .38);
  --violet: #a9b6f5;
  --radius-card: 16px;
  --radius-control: 10px;
  --control-height: 44px;
  --space-card: 24px;
}
:root[data-theme=light] {
  color-scheme: light;
  --ink: #172737;
  --muted: #4f6472;
  --dim: #5b707d;
  --line: #d3dfe4;
  --field-line: #8fa8b4;
  --field: #f8fbfc;
  --accent-soft: rgba(0, 126, 146, .10);
  --accent-line: rgba(0, 126, 146, .32);
  --blue: #00697a;
  --nav: #fff;
  --nav-line: #d7e1e6;
  --bg: #edf2f4;
  --surface: #fff;
  --surface-soft: #f1f6f8;
  --green: #06694b;
  --green-soft: rgba(8, 121, 86, .10);
  --amber: #8a4b08;
  --amber-soft: #fff3dd;
  --amber-line: #e4c38a;
  --danger: #a03932;
  --danger-soft: #fff3f0;
  --danger-line: #e0aaa3;
  --violet: #5a68b8;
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
:focus-visible { outline: 3px solid #eaa442; outline-offset: 3px; }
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
.brand{display:flex;align-items:center;gap:11px;font:700 17px/1 var(--font-display);letter-spacing:.02em}.brand b{color:var(--blue)}
.mark{display:grid;place-items:center;width:34px;height:34px;border:1px solid var(--accent-line);border-radius:10px;background:var(--accent-soft);color:var(--blue);font-size:20px}
.top{display:flex;align-items:center;gap:14px}
main{flex:1;display:grid;place-items:center;padding:28px 20px 64px}
.card{width:100%;max-width:420px;padding:32px;background:var(--surface);border:1px solid var(--line);border-radius:var(--radius-card)}
.eyebrow{margin:0 0 10px;font-size:var(--text-small);font-weight:700;letter-spacing:.14em;color:var(--blue)}
h1{margin:0 0 10px;font-size:28px;font-weight:650;line-height:1.2;letter-spacing:-.02em}
.intro{margin:0 0 26px;color:var(--muted)}
label{display:block;margin:0 0 8px;font-size:13px;font-weight:550;color:var(--muted)}
.field{margin-bottom:18px}
input:not([type=hidden]):not([type=submit]){width:100%;height:var(--control-height);padding:10px 15px;border:1px solid var(--field-line);border-radius:var(--radius-control);background:var(--field);color:var(--ink)}
.password{position:relative}.password input{padding-right:96px!important}
.reveal{position:absolute;right:6px;top:6px;height:32px;padding:0 12px;border:0;border-radius:8px;background:var(--surface-soft);color:var(--ink);font-size:var(--text-small);cursor:pointer}
.submit{display:block;width:100%;height:var(--control-height);margin-top:24px;border:0;border-radius:99px;background:var(--accent);color:var(--on-accent);font-weight:650;cursor:pointer}.submit:hover{filter:brightness(1.06)}
.note{margin:24px 0 0;padding-top:18px;border-top:1px solid var(--line);font-size:var(--text-small);color:var(--muted)}
footer{padding:16px 20px 24px;text-align:center;font-size:var(--text-small);color:var(--muted)}
.captcha{display:flex;gap:12px;align-items:center}.captcha img{border:1px solid var(--line);border-radius:4px;background:#fff}
@media(max-width:480px){header{padding:10px 16px}.card{padding:26px 22px}main{padding:20px 16px 36px}h1{font-size:25px}}
</style>
</head>
<body>
<header><div class="brand"><span class="mark" aria-hidden="true">O</span><span>ODI <b>Panel</b></span></div><div class="top"><div class="language-switch" id="language" role="group" aria-label="Language / Язык" data-no-translate><button type="button" data-language="ru" aria-pressed="true">RU</button><button type="button" data-language="en" aria-pressed="false">EN</button></div><button type="button" class="icon-button" id="theme" aria-label="Сменить тему"><svg class="icon-moon" width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round" aria-hidden="true"><path d="M20 14.5A8.5 8.5 0 1 1 9.5 4a7 7 0 0 0 10.5 10.5z"/></svg><svg class="icon-sun" width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" aria-hidden="true"><path d="M12 8a4 4 0 1 0 0 8 4 4 0 0 0 0-8z M12 2v2 M12 20v2 M2 12h2 M20 12h2 M5 5l1.4 1.4 M17.6 17.6L19 19 M5 19l1.4-1.4 M17.6 6.4L19 5"/></svg></button></div></header>
<main><section class="card" aria-labelledby="heading">
<p class="eyebrow">ODI PANEL</p>
<h1 id="heading" data-en="Sign in">Вход в управление</h1>
<p class="intro" data-en="Use your device account to continue.">Войдите под учётной записью устройства.</p>
<form action="/boaform/admin/formLogin" method="POST" name="cmlogin" onsubmit="setpass()">
<input type="hidden" name="challenge">
<div class="field"><label for="username" data-en="Username">Имя пользователя</label><input id="username" name="username" maxlength="30" autocomplete="username" autocapitalize="none" spellcheck="false"></div>
<div class="field"><label for="password" data-en="Password">Пароль</label><div class="password"><input id="password" type="password" name="password" maxlength="30" autocomplete="current-password"><button class="reveal" type="button" id="reveal" aria-controls="password" aria-pressed="false">Показать</button></div></div>
<!-- CAPTCHA -->
<input class="submit" type="submit" name="save" value="Войти" id="submit">
<input type="hidden" value="/admin/login.asp" name="submit-url">
</form>
<p class="note" data-en="Administrator access is required to manage settings.">Для управления настройками нужны права администратора.</p>
</section></main>
<footer><span data-en="Local device management">Локальное управление устройством</span> · ODI Panel 1.10.0</footer>
<script>
(function(){
 var language=document.getElementById('language'),pass=document.getElementById('password'),reveal=document.getElementById('reveal'),lang='ru';
 var labels=document.querySelectorAll('[data-en]');
 for(var i=0;i<labels.length;i++)labels[i].setAttribute('data-ru',labels[i].textContent);
 try{lang=localStorage.getItem('odi-panel-language')||(/^ru/i.test(navigator.language)?'ru':'en');}catch(e){}
 function paint(){
  lang=lang==='en'?'en':'ru';var buttons=language.querySelectorAll('[data-language]');for(var b=0;b<buttons.length;b++)buttons[b].setAttribute('aria-pressed',String(buttons[b].getAttribute('data-language')===lang));document.documentElement.lang=lang;
  document.title=lang==='en'?'ODI · Sign in':'ODI · Вход';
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
