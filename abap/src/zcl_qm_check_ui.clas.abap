"! SAP QM Health Check: die Seite der Webanwendung.
"! Erzeugt aus web/index.html mit web/werkzeuge/abap-seite-erzeugen.mjs. Nicht von Hand ändern.
CLASS zcl_qm_check_ui DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    CLASS-METHODS get
      RETURNING VALUE(rv_html) TYPE string.

  PRIVATE SECTION.
    CLASS-DATA gt_part TYPE STANDARD TABLE OF string WITH EMPTY KEY.
    CLASS-METHODS a IMPORTING s TYPE string.
    CLASS-METHODS n IMPORTING s TYPE string.
    CLASS-METHODS p1.
    CLASS-METHODS p2.
    CLASS-METHODS p3.
ENDCLASS.


CLASS zcl_qm_check_ui IMPLEMENTATION.

  METHOD get.
    CLEAR gt_part.
    p1( ).
    p2( ).
    p3( ).
    rv_html = concat_lines_of( table = gt_part ).
  ENDMETHOD.

  METHOD a.
    APPEND s TO gt_part.
  ENDMETHOD.

  METHOD n.
    APPEND s && cl_abap_char_utilities=>newline TO gt_part.
  ENDMETHOD.

  METHOD p1.
    n( `<!DOCTYPE html>` ).
    n( `<html lang="de">` ).
    n( `<head>` ).
    n( `<meta charset="utf-8">` ).
    n( `<meta name="viewport" content="width=device-width, initial-scale=1">` ).
    n( `<title>SAP QM Health Check</title>` ).
    n( `<link rel="icon" href="data:,">` ).
    n( `<style>` ).
    n( `:root{` ).
    a( `  --bg:#f3f6fc; --surface:#fff; --fg:#0b1530; --muted:#5a6478; --border:#dbe3f2; --line:#edf1f8; --soft:#f6f8f` ).
    n( `d;` ).
    a( `  --primary:#0851fd; --primary-hover:#0646db; --deep:#0a2a8c; --on-primary:#fff; --primary-soft:#e6eeff; --rin` ).
    n( `g:#0851fd;` ).
    a( `  --series:#0851fd; --series-2:#7aa2ff; --good:#0aac23; --warning:#fbb315; --critical:#dc3c3d; --err-soft:#fde` ).
    n( `cec; --err-ink:#8f1f20;` ).
    n( `  --shadow:0 10px 30px rgba(11,21,48,.07); --r:20px;` ).
    n( `  --font:"Poppins","Segoe UI Variable Text","Segoe UI",system-ui,-apple-system,Roboto,Arial,sans-serif;` ).
    n( `}` ).
    n( `*{box-sizing:border-box}` ).
    n( `html{background:var(--bg)}` ).
    a( `body{margin:0;background:var(--bg);color:var(--fg);font:15px/1.55 var(--font);display:grid;grid-template-colum` ).
    n( `ns:264px minmax(0,1fr);min-height:100vh}` ).
    n( `button,input,select{font:inherit;color:inherit}` ).
    n( `:focus-visible{outline:2px solid var(--ring);outline-offset:2px}` ).
    n( `.side{position:sticky;top:0;height:100vh;padding:14px 0 14px 14px}` ).
    a( `.side-in{height:100%;border-radius:24px;background:linear-gradient(180deg,#0851fd 0%,#0a44d6 50%,#0a2a8c 100%)` ).
    a( `;color:#fff;display:flex;flex-direction:column;padding:26px 0 22px;box-shadow:0 18px 40px rgba(8,81,253,.28);o` ).
    n( `verflow:auto}` ).
    n( `.side :focus-visible{outline-color:#fff}` ).
    n( `.brand{font-weight:600;font-size:18px;display:flex;align-items:center;gap:12px;padding:0 26px 28px}` ).
    a( `.brand b{background:#fff;color:var(--primary);border-radius:10px;padding:5px 9px;font-size:14px;font-weight:70` ).
    n( `0;letter-spacing:.02em}` ).
    n( `.nav{display:flex;flex-direction:column;gap:4px}` ).
    a( `.nav button{border:0;border-left:4px solid transparent;background:none;padding:12px 22px;min-height:46px;curso` ).
    a( `r:pointer;color:rgba(255,255,255,.9);font-weight:500;text-align:left;border-radius:0 12px 12px 0;margin-right:` ).
    n( `14px}` ).
    n( `.nav button:hover{background:rgba(255,255,255,.1)}` ).
    a( `.nav button[aria-current=page]{background:rgba(255,255,255,.16);border-left-color:#fff;color:#fff;font-weight:` ).
    n( `600}` ).
    n( `.side-note{padding:0 26px;font-size:13.5px;line-height:1.5;color:rgba(255,255,255,.9)}` ).
    a( `.sys{margin-top:auto;padding:18px 26px 0;color:rgba(255,255,255,.9);font-size:13px;line-height:1.5;overflow-wr` ).
    n( `ap:anywhere}` ).
    a( `.demo-flag{margin:14px 14px 0;padding:10px 12px;border-radius:12px;background:rgba(255,255,255,.14);font-size:` ).
    n( `13px;line-height:1.45}` ).
    n( `.demo-flag a{color:#fff;font-weight:600}` ).
    n( `main{padding:30px 30px 44px;max-width:1500px;width:100%;min-width:0}` ).
    a( `h1{font-size:30px;line-height:1.2;font-weight:700;letter-spacing:-.01em;margin:0 0 6px} h2{font-size:16px;font` ).
    n( `-weight:600;margin:0} .sub{color:var(--muted);margin:0 0 20px;max-width:80ch}` ).
    n( `.bar{display:flex;flex-wrap:wrap;gap:12px;align-items:end;margin-bottom:20px}` ).
    n( `label.f{display:flex;flex-direction:column;gap:4px;font-size:13.5px;color:var(--muted)}` ).
    a( `input,select{background:var(--surface);border:1px solid var(--border);border-radius:12px;padding:8px 12px;min-` ).
    n( `height:44px}` ).
    n( `input:hover,select:hover{border-color:#b7c5e3}` ).
    a( `.btn{border:1px solid var(--border);background:var(--surface);border-radius:12px;padding:8px 16px;min-height:4` ).
    n( `4px;cursor:pointer;font-weight:600;transition:background .15s,border-color .15s,box-shadow .15s}` ).
    n( `.btn:hover{background:var(--soft);border-color:#b7c5e3} .btn[disabled]{opacity:.5;cursor:default}` ).
    a( `.btn.p{background:var(--primary);border-color:var(--primary);color:var(--on-primary);box-shadow:0 8px 18px rgb` ).
    n( `a(8,81,253,.26)} .btn.p:hover{background:var(--primary-hover);border-color:var(--primary-hover)}` ).
    n( `.btn.s{min-height:36px;padding:4px 12px;font-size:13.5px;border-radius:10px}` ).
    a( `.link{border:0;background:none;color:var(--primary);cursor:pointer;padding:6px 4px;min-height:36px;font-size:1` ).
    n( `3.5px;font-weight:500;text-decoration:none}` ).
    n( `.link:hover{text-decoration:underline}` ).
    n( `.grid{display:grid;gap:20px;grid-template-columns:repeat(12,minmax(0,1fr))}` ).
    a( `.card{background:var(--surface);border:0;border-radius:var(--r);box-shadow:var(--shadow);padding:22px;min-widt` ).
    n( `h:0;grid-column:span 6}` ).
    n( `.card.tile{grid-column:span 3;display:flex;flex-direction:column;gap:2px} .card.wide{grid-column:span 12}` ).
    a( `@media(max-width:1100px){.card,.card.tile{grid-column:span 12}} @media(min-width:600px) and (max-width:1100px)` ).
    n( `{.card.tile{grid-column:span 6}}` ).
    a( `.card-h{display:flex;flex-wrap:wrap;align-items:start;justify-content:space-between;gap:4px 8px;margin-bottom:` ).
    n( `14px}` ).
    n( `.card-h .tools{display:flex;flex-wrap:wrap;gap:2px}` ).
    a( `.tile .num{font-size:30px;font-weight:700;line-height:1.15;letter-spacing:-.01em;font-variant-numeric:tabular-` ).
    n( `nums} .tile .lbl{order:-1;color:var(--fg);font-size:14px;font-weight:500}` ).
    n( `.muted{color:var(--muted)} .small{font-size:13.5px}` ).
    a( `.msg{border-radius:12px;padding:10px 14px;font-size:14px;background:var(--line)} .msg.err{background:var(--err` ).
    n( `-soft);color:var(--err-ink)}` ).
    a( `.rows{display:grid;grid-template-columns:minmax(80px,34%) 1fr auto;gap:10px 12px;align-items:center;font-size:` ).
    n( `14px}` ).
    a( `.rows .l{overflow:hidden;text-overflow:ellipsis;white-space:nowrap} .rows .v{text-align:right;font-variant-num` ).
    n( `eric:tabular-nums;font-weight:600}` ).
    a( `.track{height:10px;position:relative;background:var(--line);border-radius:999px} .track i{position:absolute;le` ).
    a( `ft:0;top:0;bottom:0;background:linear-gradient(90deg,var(--series-2),var(--series));border-radius:999px;min-wi` ).
    n( `dth:6px}` ).
    n( `.rowhit{display:contents;cursor:default} .rowhit:hover .track i{filter:brightness(.9)}` ).
    n( `.stat{display:inline-flex;align-items:center;gap:6px} .stat svg{flex-shrink:0}` ).
    a( `.cols{display:flex;align-items:flex-end;gap:3px;height:180px;padding-top:6px;border-bottom:1px solid var(--lin` ).
    n( `e)}` ).
    a( `.cols .c{flex:1;min-width:3px;height:100%;display:flex;align-items:flex-end;justify-content:center} .cols .c i` ).
    a( `{display:block;width:100%;max-width:16px;background:linear-gradient(180deg,var(--series) 0%,rgba(8,81,253,.28)` ).
    n( ` 100%);border-radius:999px 999px 0 0;min-height:2px}` ).
    n( `.cols .c:hover i{filter:brightness(.9)}` ).
    n( `.xax{display:flex;justify-content:space-between;color:var(--muted);font-size:12px;margin-top:6px}` ).
    n( `.scroll{overflow:auto;max-height:520px;border:1px solid var(--line);border-radius:14px}` ).
    a( `table{border-collapse:collapse;width:100%;font-size:13.5px} th,td{padding:9px 12px;text-align:left;border-bott` ).
    n( `om:1px solid var(--line);white-space:nowrap}` ).
    a( `th{position:sticky;top:0;background:var(--soft);font-weight:600;z-index:1} th button{border:0;background:none;` ).
    n( `font:inherit;font-weight:600;cursor:pointer;padding:0}` ).
    n( `tbody tr:hover td{background:var(--soft)}` ).
    a( `td.n,th.n{text-align:right;font-variant-numeric:tabular-nums} th small{display:block;color:var(--muted);font-w` ).
    n( `eight:400}` ).
    a( `#tip{position:fixed;z-index:20;pointer-events:none;background:var(--fg);color:#fff;border-radius:10px;padding:` ).
    n( `7px 10px;font-size:13px;max-width:320px;display:none;box-shadow:0 8px 20px rgba(11,21,48,.25)}` ).
    a( `.qb{display:grid;gap:20px;grid-template-columns:minmax(260px,1fr) minmax(280px,1.2fr) minmax(300px,1.3fr)} @me` ).
    n( `dia(max-width:1250px){.qb{grid-template-columns:1fr}}` ).
    a( `.step{display:inline-grid;place-items:center;width:26px;height:26px;border-radius:50%;background:var(--primary` ).
    n( `);color:#fff;font-size:13px;font-weight:600;margin-right:8px}` ).
    n( `.list{max-height:330px;overflow:auto;border:1px solid var(--line);border-radius:14px}` ).
    a( `.list button,.list label{display:flex;gap:8px;align-items:baseline;width:100%;text-align:left;border:0;border-` ).
    n( `bottom:1px solid var(--line);background:none;padding:9px 12px;min-height:44px;cursor:pointer}` ).
    a( `.list button:hover,.list label:hover{background:var(--primary-soft)} .list code,.chip code{font:600 13px ui-mo` ).
    n( `nospace,Consolas,monospace}` ).
    n( `.list .d{color:var(--muted);font-size:13.5px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}` ).
    a( `.chip{border:1px solid var(--line);background:var(--soft);border-radius:14px;padding:12px;margin-bottom:8px} .` ).
    n( `chip .how{font-size:13.5px;color:var(--muted);margin:4px 0}` ).
    a( `.line{display:flex;flex-wrap:wrap;gap:6px;align-items:center;margin-bottom:6px} .line select,.line input{min-h` ).
    n( `eight:40px;padding:6px 10px;min-width:0} .line input{flex:1 1 90px}` ).
    n( `.key{font-size:11px;border:1px solid var(--border);border-radius:6px;padding:0 5px;color:var(--muted)}` ).
    a( `dialog{border:0;border-radius:var(--r);padding:24px;width:min(720px,94vw);max-height:88vh;box-shadow:0 30px 80` ).
    n( `px rgba(11,21,48,.3);color:var(--fg)} dialog::backdrop{background:rgba(11,21,48,.45)}` ).
    a( `.spin{display:inline-block;width:16px;height:16px;border:2px solid var(--border);border-top-color:var(--primar` ).
    n( `y);border-radius:50%;animation:sp .8s linear infinite;vertical-align:-3px}` ).
    a( `@keyframes sp{to{transform:rotate(360deg)}} @media(prefers-reduced-motion:reduce){.spin{animation:none}.btn{tr` ).
    n( `ansition:none}}` ).
    n( `@media(max-width:900px){` ).
    n( `  body{display:block}` ).
    n( `  .side{position:static;height:auto;padding:10px 10px 0}` ).
    n( `  .side-in{border-radius:18px;padding:16px 0 14px;overflow:visible}` ).
    n( `  .brand{padding:0 18px 12px}` ).
    n( `  .nav{flex-direction:row;flex-wrap:wrap;padding:0 12px;gap:6px}` ).
    n( `  .nav button{border-left:0;border-radius:10px;margin:0;padding:8px 12px;min-height:44px}` ).
    n( `  .side-note{display:none}` ).
    n( `  .sys{margin-top:8px;padding:6px 18px 0}` ).
    n( `  main{padding:20px 14px 36px}` ).
    n( `  h1{font-size:24px}` ).
    n( `}` ).
    n( `.sum{display:grid;gap:16px;grid-template-columns:repeat(auto-fit,minmax(150px,1fr));margin-bottom:16px}` ).
    n( `.sum .card{grid-column:auto}` ).
    n( `.area{margin-bottom:16px;padding:0;overflow:hidden}` ).
    n( `.area > h2{padding:18px 22px 14px;border-bottom:1px solid var(--line)}` ).
    n( `.chk{border-bottom:1px solid var(--line)} .chk:last-child{border-bottom:0}` ).
    a( `.chk-h{font-size:15px;display:grid;grid-template-columns:132px 1fr auto 24px;gap:12px;align-items:center;width` ).
    n( `:100%;text-align:left;border:0;background:none;padding:12px 22px;min-height:58px;cursor:pointer}` ).
    n( `.chk-h:hover{background:var(--primary-soft)}` ).
    n( `.chk-h .t{font-weight:600} .chk-h .n{font-variant-numeric:tabular-nums;font-weight:700;white-space:nowrap}` ).
    n( `.chk-h .n small{font-weight:400;color:var(--muted)}` ).
    a( `.chk-h .arrow{transition:transform .15s;color:var(--muted)} .chk-h[aria-expanded=true] .arrow{transform:rotate` ).
    n( `(90deg)}` ).
    n( `@media(prefers-reduced-motion:reduce){.chk-h .arrow{transition:none}}` ).
    n( `.chk-b a.btn{color:var(--fg)}` ).
    n( `.badge{display:inline-flex;align-items:center;gap:6px;font-size:14px;font-weight:600;white-space:nowrap}` ).
    n( `.chk-b{padding:4px 22px 18px 22px;background:var(--soft);border-top:1px solid var(--line)}` ).
    a( `.chk-b dl{display:grid;grid-template-columns:max-content 1fr;gap:6px 14px;margin:12px 0;font-size:15px} .chk-b` ).
    n( ` dt{color:var(--muted)} .chk-b dd{margin:0}` ).
    a( `@media(max-width:700px){.chk-h{grid-template-columns:1fr auto 24px}.chk-h .badge{grid-column:1 / -1}.chk-b dl{` ).
    n( `grid-template-columns:1fr}}` ).
    n( `</style>` ).
    n( `</head>` ).
    n( `<body>` ).
    n( `<aside class="side"><div class="side-in">` ).
    n( `  <div class="brand"><b>QM</b>Health Check</div>` ).
    n( `  <nav class="nav" id="nav" aria-label="Abschnitte"></nav>` ).
    n( `  <div class="sys" id="sys"></div>` ).
    n( `</div></aside>` ).
    n( `<main id="view" tabindex="-1"></main>` ).
    n( `<div id="tip" role="tooltip"></div>` ).
    n( `<script>` ).
    n( `'use strict';` ).
    n( `/* ---------- Grundlagen ---------- */` ).
    n( `const BASE = location.pathname.replace(/index\.html$/, '').replace(/\/?$/, '/');` ).
    n( `const KEEP = new URLSearchParams([...new URLSearchParams(location.search)].filter(([k]) => /^sap-/.test(k)));` ).
    n( `const $ = (s, r = document) => r.querySelector(s);` ).
    n( `function h(tag, attrs, ...kids) {` ).
    n( `  const e = document.createElement(tag);` ).
    n( `  for (const [k, v] of Object.entries(attrs || {})) {` ).
    n( `    if (v == null || v === false) continue;` ).
    n( `    if (k.startsWith('on')) e.addEventListener(k.slice(2), v);` ).
    n( `    else if (k === 'class') e.className = v;` ).
    n( `    else if (k === 'html') e.innerHTML = v;` ).
    n( `    else if (k in e && typeof v !== 'string') e[k] = v;` ).
    n( `    else e.setAttribute(k, v === true ? '' : v);` ).
    n( `  }` ).
    a( `  for (const c of kids.flat(9)) if (c != null && c !== false) e.append(c.nodeType ? c : document.createTextNod` ).
    n( `e(c));` ).
    n( `  return e;` ).
    n( `}` ).
    n( `async function api(path, params, body) {` ).
    n( `  const url = new URL(BASE + 'api/' + path, location.origin);` ).
    n( `  for (const [k, v] of KEEP) url.searchParams.set(k, v);` ).
    n( `  for (const [k, v] of Object.entries(params || {})) url.searchParams.set(k, v);` ).
    n( `  let res;` ).
    n( `  try {` ).
    a( `    res = await fetch(url, body ? { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSO` ).
    n( `N.stringify(body), credentials: 'same-origin' } : { credentials: 'same-origin' });` ).
    n( `  } catch (e) { throw new Error('SAP ist nicht erreichbar.'); }` ).
    n( `  let data = null;` ).
    n( `  try { data = await res.json(); } catch (e) { /* keine JSON-Antwort */ }` ).
    a( `  if (!res.ok || !data || data.error) throw new Error((data && data.error) || ``SAP antwortet mit Status ${res.` ).
    n( `status}.``);` ).
    n( `  return data;` ).
    n( `}` ).
  ENDMETHOD.

  METHOD p2.
    n( `const NUM = new Set(['INT1', 'INT2', 'INT4', 'INT8', 'DEC', 'CURR', 'QUAN', 'FLTP', 'D16D', 'D34D']);` ).
    n( `const isNum = (c) => NUM.has(c.dt);` ).
    a( `const nf = (dec) => new Intl.NumberFormat('de-DE', { minimumFractionDigits: dec, maximumFractionDigits: dec })` ).
    n( `;` ).
    n( `function fmt(c, v) {` ).
    n( `  if (v == null || v === '') return '';` ).
    a( `  if (c.dt === 'DATS') { const d = String(v).replace(/-/g, ''); return /^0*$/.test(d) ? '' : ``${d.slice(6, 8)}` ).
    n( `.${d.slice(4, 6)}.${d.slice(0, 4)}``; }` ).
    a( `  if (c.dt === 'TIMS') { const t = String(v).replace(/:/g, ''); return /^0*$/.test(t) ? '' : ``${t.slice(0, 2)}` ).
    n( `:${t.slice(2, 4)}``; }` ).
    a( `  if (isNum(c)) { const n = Number(v); return Number.isFinite(n) ? nf(c.dt === 'FLTP' ? 2 : Math.min(c.dec || ` ).
    n( `0, 3)).format(n) : String(v); }` ).
    n( `  const s = String(v);` ).
    a( `  return c.cv && /^0+\d/.test(s) && /^\d+$/.test(s) ? s.replace(/^0+/, '') : s;   // führende Nullen von Schlü` ).
    n( `sseln ausblenden` ).
    n( `}` ).
    n( `async function runQuery(q) {` ).
    n( `  const r = await api('query', null, q);` ).
    n( `  r.rows = (r.rows || []).map((o) => r.columns.map((c) => o[c.id] ?? o[c.id.toLowerCase()]));` ).
    n( `  return r;` ).
    n( `}` ).
    n( `const tip = $('#tip');` ).
    n( `function hover(el, text) {` ).
    a( `  el.addEventListener('mousemove', (e) => { tip.textContent = text; tip.style.display = 'block'; tip.style.lef` ).
    n( `t = Math.min(e.clientX + 12, innerWidth - 330) + 'px'; tip.style.top = e.clientY + 14 + 'px'; });` ).
    n( `  el.addEventListener('mouseleave', () => { tip.style.display = 'none'; });` ).
    n( `  el.setAttribute('title', text);` ).
    n( `  return el;` ).
    n( `}` ).
    a( `const today = () => { const d = new Date(); return ``${d.getFullYear()}${String(d.getMonth() + 1).padStart(2, '` ).
    n( `0')}${String(d.getDate()).padStart(2, '0')}``; };` ).
    n( `const C = (f, agg, a) => ({ a: a || 'T1', f, agg: agg || '' });` ).
    n( `const N = () => ({ a: 'T1', f: '', agg: 'COUNT' });` ).
    n( `const F = (f, op, v, a) => ({ a: a || 'T1', f, op, v: v == null ? '' : v });` ).
    n( `const BEW = { A: 'Annahme', R: 'Rückweisung', F: 'Fehlgeschlagen', '': 'ohne Bewertung' };` ).
    a( `// Nur Qualitätsmeldungen: QMEL enthält auch Instandhaltungs- und Servicemeldungen, die Meldungsart (TQ80) sag` ).
    n( `t, welcher Typ es ist` ).
    n( `const ZU_ART = (la, alias) => ({ tab: 'TQ80', alias, kind: 'I', cond: [{ la, lf: 'QMART', rf: 'QMART' }] });` ).
    n( `const ZU_MELDUNG = { tab: 'QMEL', alias: 'T2', kind: 'I', cond: [{ la: 'T1', lf: 'QMNUM', rf: 'QMNUM' }] };` ).
    n( `const qm = (base, cols, filt, extra) => (base === 'QMEL'` ).
    a( `  ? { base, joins: [ZU_ART('T1', 'T2')], cols, filt: [...(filt || []), F('QMTYP', 'EQ', '02', 'T2')], ...extra` ).
    n( ` }` ).
    a( `  : { base, joins: [ZU_MELDUNG, ZU_ART('T2', 'T3')], cols, filt: [...(filt || []), F('QMTYP', 'EQ', '02', 'T3'` ).
    n( `)], ...extra });` ).
    n( `const OFFEN = [F('ERLDAT', 'EMPTY'), F('KZLOESCH', 'EMPTY')];` ).
    n( `// Verwendungsentscheid zum ganzen Prüflos; QAVE enthält daneben Entscheide zu Teillosen (KZART = T)` ).
    n( `const VE_LOS = F('KZART', 'EQ', 'L');` ).
    n( `const clone = (o) => JSON.parse(JSON.stringify(o));` ).
    a( `const ICON = { good: '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><circle cx="7" cy="7"` ).
    a( ` r="7" fill="#0aac23"/><path d="M3.8 7.2l2.2 2.2 4.2-4.6" fill="none" stroke="#fff" stroke-width="1.8"/></svg>` ).
    a( `', critical: '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><circle cx="7" cy="7" r="7" f` ).
    n( `ill="#dc3c3d"/><path d="M4.4 4.4l5.2 5.2M9.6 4.4l-5.2 5.2" stroke="#fff" stroke-width="1.8"/></svg>' };` ).
    n( `function barChart(r, w) {` ).
    n( `  const vi = r.columns.length - 1, vc = r.columns[vi];` ).
    n( `  if (!r.rows.length) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  const max = Math.max(...r.rows.map((x) => Number(x[vi]) || 0), 1);` ).
    n( `  const box = h('div', { class: 'rows' });` ).
    n( `  for (const row of r.rows.slice(0, 25)) {` ).
    n( `    const raw = row[0] == null ? '' : String(row[0]);` ).
    n( `    let label = row.slice(0, vi).map((v, i) => fmt(r.columns[i], v)).filter(Boolean).join(' · ') || '(leer)';` ).
    n( `    if (w.labels && raw in w.labels) label = w.labels[raw];` ).
    n( `    const st = w.status ? (raw === 'A' ? 'good' : raw === 'R' ? 'critical' : '') : '';` ).
    n( `    const val = Number(row[vi]) || 0, vt = fmt(vc, val) || '0';` ).
    n( `    box.append(hover(h('div', { class: 'rowhit' },` ).
    a( `      h('div', { class: 'l' }, st ? h('span', { class: 'stat', html: ICON[st] }) : null, st ? ' ' : '', label)` ).
    n( `,` ).
    a( `      h('div', { class: 'track' }, h('i', { style: ``width:${(val / max * 100).toFixed(1)}%;${st ? ``background:` ).
    n( `var(--${st})`` : ''}`` })),` ).
    n( `      h('div', { class: 'v' }, vt)), ``${label}: ${vt}``));` ).
    n( `  }` ).
    a( `  return h('div', {}, box, r.rows.length > 25 ? h('p', { class: 'muted small' }, ``Die ersten 25 von ${r.rows.l` ).
    n( `ength} Werten.``) : null);` ).
    n( `}` ).
    n( `function timeChart(r) {` ).
    n( `  const m = new Map();` ).
    a( `  for (const row of r.rows) { const d = String(row[0] || '').replace(/-/g, ''); if (/^0*$/.test(d)) continue; ` ).
    n( `const k = d.slice(0, 6); m.set(k, (m.get(k) || 0) + (Number(row[1]) || 0)); }` ).
    n( `  if (!m.size) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  const keys = [...m.keys()].sort(), all = [];` ).
    n( `  let [y, mo] = [Number(keys[0].slice(0, 4)), Number(keys[0].slice(4))];` ).
    n( `  const last = keys[keys.length - 1];` ).
    a( `  for (let i = 0; i < 240; i++) { const k = ``${y}${String(mo).padStart(2, '0')}``; all.push(k); if (k >= last) ` ).
    n( `break; if (++mo > 12) { mo = 1; y++; } }` ).
    n( `  // Mehr als 36 Monate: nach Jahren zusammenfassen, damit alle Daten sichtbar bleiben` ).
    n( `  const byYear = all.length > 36, data = new Map();` ).
    a( `  for (const k of all) { const g = byYear ? k.slice(0, 4) : k; data.set(g, (data.get(g) || 0) + (m.get(k) || 0` ).
    n( `)); }` ).
    a( `  const shown = [...data.keys()], max = Math.max(...data.values(), 1), lbl = (k) => (byYear ? k : ``${k.slice(4` ).
    n( `)}/${k.slice(0, 4)}``);` ).
    a( `  return h('div', {}, h('div', { class: 'muted small' }, ``${byYear ? 'höchstes Jahr' : 'höchster Monat'}: ${nf` ).
    n( `(0).format(max)}``),` ).
    a( `    h('div', { class: 'cols' }, shown.map((k) => hover(h('div', { class: 'c' }, h('i', { style: ``height:${(dat` ).
    n( `a.get(k) / max * 100).toFixed(1)}%`` })), ``${lbl(k)}: ${nf(0).format(data.get(k))}``))),` ).
    a( `    h('div', { class: 'xax' }, h('span', {}, lbl(shown[0])), shown.length > 2 ? h('span', {}, lbl(shown[Math.f` ).
    n( `loor(shown.length / 2)])) : null, shown.length > 1 ? h('span', {}, lbl(shown[shown.length - 1])) : null),` ).
    a( `    byYear ? h('p', { class: 'muted small' }, 'Nach Jahren zusammengefasst, weil der Zeitraum länger als 36 Mo` ).
    n( `nate ist.') : null);` ).
    n( `}` ).
    a( `function colTitle(c) { const agg = { COUNT: 'Anzahl', COUNTD: 'Anzahl', SUM: 'Summe', MIN: 'Kleinster', MAX: '` ).
    n( `Größter', AVG: 'Mittelwert' }[c.agg]; return c.f ? (agg ? ``${agg} ${c.t || c.f}`` : c.t || c.f) : 'Anzahl'; }` ).
    n( `function resultTable(r, onSort) {` ).
    n( `  if (!r.rows.length) return h('div', { class: 'msg' }, 'Keine Daten.');` ).
    n( `  return h('div', {}, h('div', { class: 'scroll', tabindex: '0' }, h('table', {},` ).
    n( `    h('thead', {}, h('tr', {}, r.columns.map((c, i) => h('th', { class: isNum(c) ? 'n' : '' },` ).
    a( `      onSort ? h('button', { title: 'Nach dieser Spalte sortieren', onclick: () => onSort(i + 1) }, colTitle(c` ).
    n( `)) : colTitle(c), c.f ? h('small', {}, ``${c.tab}-${c.f}``) : null)))),` ).
    a( `    h('tbody', {}, r.rows.map((row) => h('tr', {}, row.map((v, i) => h('td', { class: isNum(r.columns[i]) ? 'n` ).
    n( `' : '' }, fmt(r.columns[i], v)))))))),` ).
    a( `    r.more ? h('p', { class: 'muted small' }, ``Es gibt mehr Zeilen. Gezeigt sind die ersten ${nf(0).format(r.r` ).
    n( `ows.length)}.``) : null);` ).
    n( `}` ).
    n( `` ).
    n( `// Inhalt eines Elements ersetzen; leere Teile (null, false) werden weggelassen` ).
    n( `const set = (el, ...kids) => el.replaceChildren(...kids.flat(9).filter((k) => k != null && k !== false));` ).
    n( `/* ---------- Health Check: jede Prüfung ist eine Abfrage an den SAP-Dienst ---------- */` ).
    n( `const K = (rf, v) => ({ rf, v, c: true });                       // fester Wert in der Verknüpfung` ).
    n( `const AUF = (la, lf, rf) => ({ la, lf, rf: rf || lf });` ).
    n( `const J = (tab, alias, kind, ...cond) => ({ tab, alias, kind, cond });` ).
    a( `const STATUS = (alias, stat, kind) => J('JEST', alias, kind, AUF('T1', 'OBJNR'), K('STAT', stat), K('INACT', '` ).
    n( `'));` ).
    a( `const LOS_SPALTEN = () => [C('PRUEFLOS'), C('ART'), C('MATNR'), C('WERK'), C('ENSTEHDAT'), C('LOSMENGE'), C('M` ).
    n( `ENGENEINH'), C('KTEXTLOS')];` ).
    a( `const PLAN_SPALTEN = () => [C('PLNNR'), C('PLNAL'), C('KTEXT'), C('WERKS'), C('VERWE'), C('STATU'), C('ANDAT')` ).
    n( `, C('ANNAM')];` ).
    n( `const CHECKS = [` ).
    a( `  { id: 'mat_ohne_plan', area: 'Stammdaten', sev: 'critical', title: 'Material mit aktiver Prüfart, aber ohne ` ).
    n( `Prüfplan', werk: ['T1', 'WERKS'],` ).
    a( `    why: 'Für diese Materialien entsteht ein Prüflos, dem SAP keinen Prüfplan zuordnen kann. Das Los bleibt im` ).
    n( ` Status „Eröffnet“ stehen, Ergebnisse lassen sich nicht erfassen.',` ).
    a( `    fix: 'Prüfplan anlegen oder das Material einem Plan zuordnen (QP01, QP02). Wird die Prüfart nicht gebrauch` ).
    n( `t: im Materialstamm deaktivieren (MM02, Sicht Qualitätsmanagement).',` ).
    a( `    scope: 'Prüfarten mit Kennzeichen „Prüfen mit Plan“. Prüfarten der Prüfung in der Fertigung (Herkunft 03) ` ).
    n( `sind ausgenommen, dort gilt der Arbeitsplan.',` ).
    a( `    q: () => ({ base: 'QMAT', joins: [J('MAPL', 'T2', 'L', AUF('T1', 'MATNR'), AUF('T1', 'WERKS'), K('PLNTY', ` ).
    n( `'Q'), K('LOEKZ', '')), J('TQ32', 'T3', 'L', AUF('T1', 'ART'), K('HERKUNFT', '03'))],` ).
    a( `      cols: [C('MATNR'), C('WERKS'), C('ART')], filt: [F('AKTIV', 'EQ', 'X'), F('PPL', 'EQ', 'X'), F('PLNNR', ` ).
    n( `'NULL', '', 'T2'), F('ART', 'NULL', '', 'T3')], sort: [{ col: 1 }, { col: 2 }] }) },` ).
    a( `  { id: 'plan_ohne_material', area: 'Stammdaten', sev: 'warning', title: 'Prüfplan ohne Materialzuordnung', we` ).
    n( `rk: ['T1', 'WERKS'],` ).
    a( `    why: 'Ohne zugeordnetes Material wird der Plan bei keiner Prüfloseröffnung gefunden. Meist sind das Altlas` ).
    n( `ten oder unfertige Pläne.',` ).
    n( `    fix: 'Material zuordnen (QP02) oder den Plan zum Löschen vormerken.',` ).
    a( `    q: () => ({ base: 'PLKO', joins: [J('MAPL', 'T2', 'L', AUF('T1', 'PLNTY'), AUF('T1', 'PLNNR'), AUF('T1', '` ).
    n( `PLNAL'), K('LOEKZ', ''))],` ).
    a( `      cols: PLAN_SPALTEN(), filt: [F('PLNTY', 'EQ', 'Q'), F('LOEKZ', 'EMPTY'), F('MATNR', 'NULL', '', 'T2')], ` ).
    n( `sort: [{ col: 1 }, { col: 2 }] }) },` ).
    a( `  { id: 'plan_nicht_frei', area: 'Stammdaten', sev: 'warning', title: 'Prüfplan nicht allgemein freigegeben', ` ).
    n( `werk: ['T1', 'WERKS'],` ).
    a( `    why: 'Bei der Prüfloseröffnung verwendet SAP in der Regel nur Pläne mit Status 4 (Freigegeben allgemein). ` ).
    n( `Pläne in anderem Status werden nicht gezogen.',` ).
    n( `    fix: 'Plan prüfen und den Status auf 4 setzen (QP02, Plankopf).',` ).
    a( `    q: () => ({ base: 'PLKO', cols: PLAN_SPALTEN(), filt: [F('PLNTY', 'EQ', 'Q'), F('LOEKZ', 'EMPTY'), F('STAT` ).
    n( `U', 'NE', '4')], sort: [{ col: 1 }, { col: 2 }] }) },` ).
    a( `  { id: 'vorgang_ohne_merkmal', area: 'Stammdaten', sev: 'warning', title: 'Planvorgang ohne Prüfmerkmal', wer` ).
    n( `k: ['T1', 'WERKS'],` ).
    a( `    why: 'Ein Vorgang ohne Merkmale liefert dem Prüflos keine Prüfvorgaben. Ergebnisse können dort nicht merkm` ).
    n( `alsbezogen erfasst werden.',` ).
    n( `    fix: 'Merkmale zum Vorgang anlegen (QP02) oder den Vorgang entfernen.',` ).
    a( `    q: () => ({ base: 'PLPO', joins: [J('PLMK', 'T2', 'L', AUF('T1', 'PLNTY'), AUF('T1', 'PLNNR'), AUF('T1', '` ).
    n( `PLNKN'), K('LOEKZ', ''))],` ).
    a( `      cols: [C('PLNNR'), C('VORNR'), C('LTXA1'), C('WERKS')], filt: [F('PLNTY', 'EQ', 'Q'), F('LOEKZ', 'EMPTY'` ).
    n( `), F('MERKNR', 'NULL', '', 'T2')], sort: [{ col: 1 }, { col: 2 }] }) },` ).
    a( `  { id: 'stammmerkmal_nicht_frei', area: 'Stammdaten', sev: 'critical', title: 'Plan verwendet ein nicht freig` ).
    n( `egebenes Stammprüfmerkmal', werk: ['T1', 'QPMK_ZAEHL'],` ).
    a( `    why: 'Das Stammprüfmerkmal ist in Erstellung (1), gesperrt (3) oder zum Löschen vorgemerkt (4). Pläne mit ` ).
    n( `solchen Merkmalen lassen sich nicht sauber ändern und sind ein Zeichen für unfertige Stammdaten.',` ).
    n( `    fix: 'Stammprüfmerkmal freigeben (QS23) oder im Plan durch eine gültige Version ersetzen (QP02).',` ).
    a( `    q: () => ({ base: 'PLMK', joins: [J('QPMK', 'T2', 'I', AUF('T1', 'QPMK_ZAEHL', 'ZAEHLER'), AUF('T1', 'VERW` ).
    n( `MERKM', 'MKMNR'), AUF('T1', 'MKVERSION', 'VERSION'))],` ).
    a( `      cols: [C('PLNNR'), C('MERKNR'), C('KURZTEXT'), C('QPMK_ZAEHL'), C('VERWMERKM'), C('MKVERSION'), C('LOEKZ` ).
    a( `', '', 'T2')], filt: [F('PLNTY', 'EQ', 'Q'), F('LOEKZ', 'EMPTY'), F('LOEKZ', 'NE', '2', 'T2')], sort: [{ col: ` ).
    n( `1 }, { col: 2 }] }) },` ).
    n( `  { id: 'merkmal_ohne_methode', area: 'Stammdaten', sev: 'info', title: 'Planmerkmal ohne Prüfmethode',` ).
    a( `    why: 'Ohne Prüfmethode steht am Merkmal nicht, wie geprüft wird. Das ist zulässig, erschwert aber gleichbl` ).
    n( `eibende Prüfungen und Audits.',` ).
    a( `    fix: 'Wo Methoden vorgesehen sind: Prüfmethode am Merkmal oder am Stammprüfmerkmal hinterlegen (QP02, QS23` ).
    n( `).',` ).
    a( `    q: () => ({ base: 'PLMK', cols: [C('PLNNR'), C('MERKNR'), C('KURZTEXT'), C('VERWMERKM')], filt: [F('PLNTY'` ).
    n( `, 'EQ', 'Q'), F('LOEKZ', 'EMPTY'), F('PMETHODE', 'EMPTY')], sort: [{ col: 1 }, { col: 2 }] }) },` ).
    a( `  { id: 'qinfo_abgelaufen', area: 'Stammdaten', sev: 'warning', title: 'Qualitätsinfosatz mit abgelaufener Fre` ).
    n( `igabe', werk: ['T1', 'WERK'],` ).
    a( `    why: 'Die Freigabe des Lieferanten für dieses Material ist abgelaufen. Je nach Einstellung blockiert SAP B` ).
    n( `estellungen oder Wareneingänge.',` ).
    n( `    fix: 'Freigabedatum verlängern oder den Infosatz bewusst auslaufen lassen (QI02).',` ).
    a( `    q: (x) => ({ base: 'QINF', cols: [C('MATNR'), C('LIEFERANT'), C('WERK'), C('FREI_DAT'), C('SPERRFKT')], fi` ).
    n( `lt: [F('LOEKZ', 'EMPTY'), F('FREI_DAT', 'FILLED'), F('FREI_DAT', 'LT', x.heute)], sort: [{ col: 4 }] }) },` ).
    n( `` ).
    a( `  { id: 'los_eroeffnet', area: 'Prüflose', sev: 'critical', title: 'Prüflos nur eröffnet, nicht freigegeben', ` ).
    n( `werk: ['T1', 'WERK'],` ).
    a( `    why: 'Dem Los fehlt der Prüfplan oder die Stichprobe (Status CRTD). Solange das so ist, lassen sich keine ` ).
    n( `Ergebnisse erfassen und der Bestand bleibt gesperrt.',` ).
    a( `    fix: 'Im Prüflos den Plan zuordnen und die Stichprobe berechnen (QA02). Dahinter steckt fast immer ein Sta` ).
    n( `mmdatenfehler: fehlende Materialzuordnung, Planstatus oder Gültigkeitsdatum.',` ).
    a( `    q: () => ({ base: 'QALS', joins: [STATUS('T2', 'I0001', 'I'), STATUS('T3', 'I0224', 'L')], cols: LOS_SPALT` ).
    n( `EN(), filt: [F('OBJNR', 'NULL', '', 'T3')], sort: [{ col: 5 }] }) },` ).
    a( `  { id: 'los_ohne_ve', area: 'Prüflose', sev: 'warning', title: (x) => ``Prüflos ohne Verwendungsentscheid, ält` ).
    n( `er als ${x.tage} Tage``, werk: ['T1', 'WERK'],` ).
    a( `    why: 'Alte offene Prüflose binden Bestand im Qualitätsprüfbestand und verfälschen Durchlaufzeiten und Qual` ).
    n( `itätskennzahlen.',` ).
    a( `    fix: 'Ergebnisse abschließen und Verwendungsentscheid treffen (QA11, QA32). Lose, die nicht mehr geprüft w` ).
  ENDMETHOD.

  METHOD p3.
    n( `erden: stornieren oder mit Sammel-VE abschließen (QA16).',` ).
    a( `    q: (x) => ({ base: 'QALS', joins: [STATUS('T2', 'I0218', 'L'), STATUS('T3', 'I0224', 'L')], cols: LOS_SPAL` ).
    n( `TEN(),` ).
    a( `      filt: [F('OBJNR', 'NULL', '', 'T2'), F('OBJNR', 'NULL', '', 'T3'), F('ENSTEHDAT', 'FILLED'), F('ENSTEHDA` ).
    n( `T', 'LT', x.alt)], sort: [{ col: 5 }] }) },` ).
    a( `  { id: 've_ohne_buchung', area: 'Prüflose', sev: 'warning', title: 'Verwendungsentscheid getroffen, Bestand n` ).
    n( `och nicht vollständig gebucht', werk: ['T1', 'WERK'],` ).
    a( `    why: 'Der Verwendungsentscheid steht und das Los verlangt eine Bestandsbuchung (Status SPRQ), die Buchung ` ).
    n( `ist aber nicht abgeschlossen (Status SPCO fehlt). Der Bestand liegt weiter im Qualitätsprüfbestand.',` ).
    n( `    fix: 'Bestandsbuchung im Verwendungsentscheid nachholen (QA12, Register Prüflosbestand).',` ).
    a( `    q: () => ({ base: 'QALS', joins: [STATUS('T2', 'I0218', 'I'), STATUS('T3', 'I0203', 'I'), STATUS('T4', 'I0` ).
    a( `220', 'L'), STATUS('T5', 'I0224', 'L')], cols: [...LOS_SPALTEN().slice(0, 7), C('LMENGEZUB')], filt: [F('OBJNR` ).
    n( `', 'NULL', '', 'T4'), F('OBJNR', 'NULL', '', 'T5')], sort: [{ col: 5 }] }) },` ).
    a( `  { id: 'qbestand_ohne_los', area: 'Prüflose', sev: 'warning', title: 'Qualitätsprüfbestand ohne offenes Prüfl` ).
    n( `os', werk: ['T1', 'WERKS'],` ).
    a( `    why: 'Im Qualitätsprüfbestand liegt Menge, zu der es kein Prüflos ohne Verwendungsentscheid gibt. Über ein` ).
    n( `en Verwendungsentscheid lässt sich dieser Bestand nicht freigeben.',` ).
    a( `    fix: 'Herkunft klären (Umbuchung von Hand, storniertes Los) und den Bestand umbuchen (MIGO, Bewegungsart 3` ).
    n( `21) oder ein Prüflos von Hand anlegen (QA01).',` ).
    a( `    q: () => ({ base: 'MARD', joins: [J('QALS', 'T2', 'L', AUF('T1', 'MATNR'), AUF('T1', 'WERKS', 'WERK'), K('` ).
    n( `STAT35', ''))],` ).
    a( `      cols: [C('MATNR'), C('WERKS'), C('LGORT'), C('INSME')], filt: [F('INSME', 'GT', '0'), F('PRUEFLOS', 'NUL` ).
    n( `L', '', 'T2')], sort: [{ col: 1 }, { col: 2 }] }) },` ).
    n( `` ).
    a( `  { id: 'meldung_ueberfaellig', area: 'Meldungen', sev: 'warning', title: 'Offene Qualitätsmeldung mit übersch` ).
    n( `rittenem Wunschtermin', werk: ['T1', 'MAWERK'],` ).
    n( `    why: 'Der gewünschte Endtermin ist vorbei, die Meldung ist noch nicht abgeschlossen.',` ).
    n( `    fix: 'Meldung bearbeiten und abschließen oder den Termin bewusst neu setzen (QM02).',` ).
    a( `    q: (x) => qm('QMEL', [C('QMNUM'), C('QMART'), C('QMTXT'), C('MATNR'), C('MAWERK'), C('ERDAT'), C('LTRMN'),` ).
    a( ` C('PRIOK')], [F('QMDAB', 'EMPTY'), F('LTRMN', 'FILLED'), F('LTRMN', 'LT', x.heute)], { sort: [{ col: 7 }] }) ` ).
    n( `},` ).
    a( `  { id: 'meldung_alt', area: 'Meldungen', sev: 'info', title: (x) => ``Offene Qualitätsmeldung, älter als ${x.t` ).
    n( `age} Tage``, werk: ['T1', 'MAWERK'],` ).
    n( `    why: 'Lange offene Meldungen deuten auf liegengebliebene Reklamationen hin.',` ).
    n( `    fix: 'Stand klären und die Meldung abschließen, sobald die Maßnahmen erledigt sind (QM02).',` ).
    a( `    q: (x) => qm('QMEL', [C('QMNUM'), C('QMART'), C('QMTXT'), C('MATNR'), C('MAWERK'), C('ERDAT'), C('PRIOK')]` ).
    n( `, [F('QMDAB', 'EMPTY'), F('ERDAT', 'LT', x.alt)], { sort: [{ col: 6 }] }) },` ).
    a( `  { id: 'massnahme_ueberfaellig', area: 'Meldungen', sev: 'critical', title: 'Überfällige Maßnahme', werk: ['T` ).
    n( `2', 'MAWERK'],` ).
    n( `    why: 'Das geplante Ende der Maßnahme ist vorbei, sie ist weder erledigt noch gelöscht.',` ).
    n( `    fix: 'Maßnahme erledigen oder neu terminieren (QM02, Arbeitsvorrat QM12).',` ).
    a( `    q: (x) => qm('QMSM', [C('QMNUM'), C('MANUM'), C('MATXT'), C('MNGRP'), C('MNCOD'), C('PETER'), C('ERNAM'), ` ).
    n( `C('QMTXT', '', 'T2')], [...OFFEN, F('PETER', 'FILLED'), F('PETER', 'LT', x.heute)], { sort: [{ col: 6 }] }) },` ).
    a( `  { id: 'meldung_ohne_fehler', area: 'Meldungen', sev: 'info', title: 'Abgeschlossene Qualitätsmeldung ohne Fe` ).
    n( `hlerposition', werk: ['T1', 'MAWERK'],` ).
    a( `    why: 'Meldungen ohne Fehlerposition fehlen in jeder Auswertung nach Fehlerart. Die Fehlerschwerpunkte sind` ).
    n( ` dann unvollständig.',` ).
    a( `    fix: 'Fehlerart künftig vor dem Abschluss erfassen; bei Bedarf als Pflicht im Meldungsabschluss einrichten` ).
    n( `.',` ).
    a( `    q: () => ({ base: 'QMEL', joins: [ZU_ART('T1', 'T2'), J('QMFE', 'T3', 'L', AUF('T1', 'QMNUM'))], cols: [C(` ).
    n( `'QMNUM'), C('QMART'), C('QMTXT'), C('MATNR'), C('MAWERK'), C('ERDAT'), C('QMDAB')],` ).
    a( `      filt: [F('QMTYP', 'EQ', '02', 'T2'), F('QMDAB', 'FILLED'), F('FENUM', 'NULL', '', 'T3')], sort: [{ col: ` ).
    n( `6, desc: true }] }) },` ).
    n( `];` ).
    a( `const SEV = { critical: 'Kritisch', warning: 'Warnung', info: 'Hinweis', good: 'In Ordnung', none: 'Nicht prüf` ).
    n( `bar' };` ).
    a( `ICON.warning = '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><path d="M7 .8l6.6 12H.4z" ` ).
    n( `fill="#fbb315"/><path d="M7 5v4M7 10.4v1.4" stroke="#191919" stroke-width="1.6"/></svg>';` ).
    a( `ICON.info = '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><circle cx="7" cy="7" r="7" fi` ).
    n( `ll="#5f6672"/><path d="M7 6v4.4M7 3.2v1.6" stroke="#fff" stroke-width="1.8"/></svg>';` ).
    a( `ICON.none = '<svg width="14" height="14" viewBox="0 0 14 14" aria-hidden="true"><circle cx="7" cy="7" r="6.2" ` ).
    a( `fill="none" stroke="#5f6672" stroke-width="1.6"/><path d="M4 7h6" stroke="#5f6672" stroke-width="1.8"/></svg>'` ).
    n( `;` ).
    n( `` ).
    n( `const S = { werk: '', tage: 30, res: {}, open: {}, rows: {}, stand: '', info: null };` ).
    a( `const tage = (n) => { const d = new Date(); d.setDate(d.getDate() - n); return ``${d.getFullYear()}${String(d.g` ).
    n( `etMonth() + 1).padStart(2, '0')}${String(d.getDate()).padStart(2, '0')}``; };` ).
    n( `const ctx = () => ({ heute: today(), alt: tage(S.tage), tage: S.tage });` ).
    n( `const titel = (c) => (typeof c.title === 'function' ? c.title(ctx()) : c.title);` ).
    n( `function build(c) {` ).
    n( `  const q = clone(c.q(ctx()));` ).
    n( `  if (c.werk && S.werk.trim()) (q.filt = q.filt || []).push(F(c.werk[1], 'EQ', S.werk.trim(), c.werk[0]));` ).
    n( `  return q;` ).
    n( `}` ).
    a( `const state = (c) => { const r = S.res[c.id]; return !r ? 'busy' : r.err ? 'none' : r.n > 0 ? c.sev : 'good'; ` ).
    n( `};` ).
    n( `async function runAll() {` ).
    a( `  S.res = {}; S.rows = {}; S.stand = new Date().toLocaleString('de-DE', { dateStyle: 'medium', timeStyle: 'sho` ).
    n( `rt' }); render();` ).
    n( `  const todo = [...CHECKS];` ).
    n( `  const worker = async () => {` ).
    n( `    for (let c = todo.shift(); c; c = todo.shift()) {` ).
    a( `      try { const r = await runQuery({ ...build(c), cols: [N()], sort: [], maxrows: 1 }); S.res[c.id] = { n: N` ).
    n( `umber(r.rows[0] ? r.rows[0][0] : 0) || 0 }; } catch (e) { S.res[c.id] = { err: e.message }; }` ).
    n( `      render();` ).
    n( `    }` ).
    n( `  };` ).
    n( `  await Promise.all([worker(), worker(), worker()]);` ).
    n( `}` ).
    a( `function badge(st) { return st === 'busy' ? h('span', { class: 'badge muted' }, h('span', { class: 'spin', rol` ).
    a( `e: 'status', 'aria-label': 'wird geprüft' }), 'wird geprüft') : h('span', { class: 'badge' }, h('span', { clas` ).
    n( `s: 'stat', html: ICON[st] }), SEV[st]); }` ).
    n( `function render() {` ).
    n( `  const done = CHECKS.filter((c) => S.res[c.id]), cnt = (st) => CHECKS.filter((c) => state(c) === st).length;` ).
    n( `  const busy = done.length < CHECKS.length, hits = cnt('critical') + cnt('warning') + cnt('info');` ).
    a( `  const tile = (num, lbl, st) => h('section', { class: 'card tile' }, h('div', { class: 'num' }, st && num > 0` ).
    a( ` ? h('span', { class: 'stat', html: ICON[st].replace(/"14"/g, '"22"'), style: 'margin-right:8px' }) : null, St` ).
    n( `ring(num)), h('div', { class: 'lbl' }, lbl));` ).
    n( `  const page = h('div', {}, h('h1', {}, 'QM Health Check'),` ).
    a( `    h('p', { class: 'sub' }, ``${CHECKS.length} Prüfungen auf Schwachstellen in Stammdaten, Prüflosen und Meldu` ).
    n( `ngen. Gelesen wird direkt aus SAP, geändert wird nichts.``),` ).
    a( `    h('form', { class: 'bar', onsubmit: (e) => { e.preventDefault(); S.werk = $('#f-werk').value; S.tage = Num` ).
    n( `ber($('#f-tage').value); S.open = {}; runAll(); } },` ).
    a( `      h('label', { class: 'f' }, 'Werk', h('input', { id: 'f-werk', value: S.werk, placeholder: 'alle', size: ` ).
    n( `8 })),` ).
    a( `      h('label', { class: 'f' }, 'Als alt gilt nach', h('select', { id: 'f-tage' }, [14, 30, 60, 90, 180, 365]` ).
    n( `.map((n) => h('option', { value: n, selected: n === S.tage }, ``${n} Tagen``)))),` ).
    n( `      h('button', { class: 'btn p', disabled: busy }, 'Prüfen'),` ).
    a( `      h('button', { class: 'btn', type: 'button', disabled: busy || !done.length, onclick: summaryCsv }, 'Zusa` ).
    n( `mmenfassung als CSV'),` ).
    a( `      h('span', { class: 'muted small' }, busy ? ``${done.length} von ${CHECKS.length} geprüft …`` : ``Stand ${S.` ).
    n( `stand}${S.werk.trim() ? ' · Werk ' + S.werk.trim() : ' · alle Werke'}``)),` ).
    a( `    h('div', { class: 'sum' }, tile(hits, 'Prüfungen mit Befund'), tile(cnt('critical'), 'davon kritisch', 'cr` ).
    n( `itical'), tile(cnt('warning'), 'davon Warnung', 'warning'), tile(cnt('good'), 'in Ordnung', 'good'),` ).
    n( `      cnt('none') ? tile(cnt('none'), 'nicht prüfbar', 'none') : null));` ).
    n( `  for (const area of [...new Set(CHECKS.map((c) => c.area))]) {` ).
    n( `    const box = h('section', { class: 'card wide area' }, h('h2', {}, area));` ).
    n( `    for (const c of CHECKS.filter((x) => x.area === area)) box.append(checkRow(c));` ).
    n( `    page.append(box);` ).
    n( `  }` ).
    n( `  const keep = scrollY; set($('#view'), page); scrollTo(0, keep);` ).
    a( `  $('#nav').replaceChildren(h('button', { 'aria-current': 'page', onclick: () => scrollTo({ top: 0 }) }, 'Über` ).
    n( `sicht'),` ).
    a( `    ...[...document.querySelectorAll('.area')].map((a) => h('button', { onclick: () => a.scrollIntoView({ bloc` ).
    n( `k: 'start' }) }, a.querySelector('h2').textContent)));` ).
    n( `}` ).
    n( `function checkRow(c) {` ).
    n( `  const st = state(c), r = S.res[c.id], open = !!S.open[c.id];` ).
    a( `  const row = h('div', { class: 'chk' }, h('button', { class: 'chk-h', type: 'button', 'aria-expanded': String` ).
    n( `(open), onclick: () => { S.open[c.id] = !open; render(); } },` ).
    n( `    badge(st), h('span', { class: 't' }, titel(c)),` ).
    a( `    h('span', { class: 'n' }, !r ? '' : r.err ? '' : r.n > 0 ? [nf(0).format(r.n), h('small', {}, ' Treffer')]` ).
    n( ` : h('small', {}, 'kein Treffer')),` ).
    n( `    h('span', { class: 'arrow', 'aria-hidden': 'true' }, '›')));` ).
    n( `  if (open) row.append(detail(c, r));` ).
    n( `  return row;` ).
    n( `}` ).
    n( `function detail(c, r) {` ).
    a( `  const box = h('div', { class: 'chk-b' }, h('dl', {}, h('dt', {}, 'Bedeutung'), h('dd', {}, c.why), h('dt', {` ).
    n( `}, 'Empfehlung'), h('dd', {}, c.fix), c.scope ? [h('dt', {}, 'Umfang'), h('dd', {}, c.scope)] : null));` ).
    n( `  if (!r) { box.append(h('span', { class: 'spin' })); return box; }` ).
    a( `  if (r.err) { box.append(h('div', { class: 'msg err' }, 'Diese Prüfung konnte nicht laufen: ', r.err)); retur` ).
    n( `n box; }` ).
    n( `  const q = { ...build(c), maxrows: 200 };` ).
    a( `  const tools = h('div', { class: 'line' }, DASH ? h('a', { class: 'btn s', href: DASH + (KEEP.toString() ? '?` ).
    a( `' + KEEP.toString() : '') + '#abfrage=' + encodeURIComponent(JSON.stringify(q)), style: 'display:inline-flex;a` ).
    n( `lign-items:center;text-decoration:none' }, 'In QM Dashboards öffnen') : null);` ).
    a( `  if (!r.n) { box.append(h('div', { class: 'msg' }, 'Kein Treffer: Hier ist alles in Ordnung.'), tools); retur` ).
    n( `n box; }` ).
    n( `  const area = h('div', {}, h('span', { class: 'spin', role: 'status', 'aria-label': 'lädt' }));` ).
    n( `  box.append(area, tools);` ).
    a( `  const show = (res) => { tools.prepend(h('button', { class: 'btn s', type: 'button', onclick: () => csv(res, ` ).
    a( ```qm_check_${c.id}``) }, 'Als CSV speichern')); set(area, resultTable(res), r.n > res.rows.length ? h('p', { cla` ).
    a( `ss: 'muted small' }, ``Gezeigt sind die ersten ${nf(0).format(res.rows.length)} von ${nf(0).format(r.n)} Treffe` ).
    n( `rn.``) : null); };` ).
    n( `  if (S.rows[c.id]) show(S.rows[c.id]);` ).
    a( `  else runQuery(q).then((res) => { res.more = false; S.rows[c.id] = res; if (S.open[c.id]) render(); }).catch(` ).
    n( `(e) => set(area, h('div', { class: 'msg err' }, e.message)));` ).
    n( `  return box;` ).
    n( `}` ).
    n( `function save(text, name) {` ).
    a( `  const a = h('a', { href: URL.createObjectURL(new Blob(['\ufeff' + text], { type: 'text/csv' })), download: ``` ).
    n( `${name}_${today()}.csv`` });` ).
    n( `  document.body.append(a); a.click(); a.remove();` ).
    n( `}` ).
    n( `const esc = (v) => ``"${String(v == null ? '' : v).replace(/"/g, '""')}"``;` ).
    a( `function csv(r, name) { save([r.columns.map((c) => esc(colTitle(c))).join(';'), ...r.rows.map((row) => row.map` ).
    n( `((v, i) => esc(fmt(r.columns[i], v))).join(';'))].join('\r\n'), name); }` ).
    n( `function summaryCsv() {` ).
    n( `  const head = ['Bereich', 'Prüfung', 'Einstufung', 'Treffer', 'Bedeutung', 'Empfehlung'];` ).
    a( `  const lines = CHECKS.map((c) => { const r = S.res[c.id] || {}; return [c.area, titel(c), SEV[state(c)], r.er` ).
    n( `r ? '' : r.n, r.err ? 'Nicht prüfbar: ' + r.err : c.why, c.fix]; });` ).
    a( `  save([[``QM Health Check``, ``Stand ${S.stand}``, S.info ? ``SAP ${S.info.system} Mandant ${S.info.client}`` : '',` ).
    a( ` S.werk.trim() ? ``Werk ${S.werk.trim()}`` : 'alle Werke', ``alt ab ${S.tage} Tagen``].map(esc).join(';'), head.ma` ).
    n( `p(esc).join(';'), ...lines.map((l) => l.map(esc).join(';'))].join('\r\n'), 'qm_health_check');` ).
    n( `}` ).
    n( `` ).
    n( `/* ---------- Start ---------- */` ).
    n( `const dashDa = () => render();` ).
    a( `// Laufen die QM Dashboards auf demselben System? Dann lässt sich jede Abfrage dort im Baukasten öffnen. Nötig` ).
    n( ` sind sie nicht.` ).
    n( `let DASH = null;` ).
    n( `const dashWeg = BASE.replace(/zqm_(check|ask)\/$/, 'zqm_dash/');` ).
    a( `if (dashWeg !== BASE) fetch(dashWeg + 'api/info' + (KEEP.toString() ? '?' + KEEP.toString() : ''), { credentia` ).
    a( `ls: 'same-origin' }).then((r) => (r.ok ? r.json() : null)).then((i) => { if (i && i.system) { DASH = dashWeg; ` ).
    n( `dashDa(); } }).catch(() => {});` ).
    a( `api('info').then((i) => { S.info = i; $('#sys').textContent = ``SAP ${i.system} · Mandant ${i.client} · ${i.use` ).
    n( `r}``; }).catch((e) => { $('#sys').textContent = e.message; });` ).
    n( `runAll();` ).
    n( `</script>` ).
    n( `</body>` ).
    n( `</html>` ).
    n( `` ).
  ENDMETHOD.

ENDCLASS.
