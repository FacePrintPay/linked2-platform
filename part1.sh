#!/usr/bin/env bash
set -e
mkdir -p pages

printf '{"cleanUrls":true,"trailingSlash":false}\n' > vercel.json
printf '{"name":"LiNQ2.xyz","short_name":"LiNQ2","start_url":"./index.html","display":"standalone","background_color":"#0f172a","theme_color":"#0f172a"}\n' > manifest.json
printf 'const C="linq2-v6";self.addEventListener("install",e=>{e.waitUntil(caches.open(C).then(c=>c.addAll(["./","./index.html"])));self.skipWaiting()});self.addEventListener("fetch",e=>{if(e.request.method==="GET")e.respondWith(fetch(e.request).catch(()=>caches.match(e.request)))});\n' > sw.js

cat << 'DOC' > README.md
# LiNQ2 Platform (`FacePrintPay/linked2-platform`)
**Time is Money. Stop the Repeat — Just LiNQ In.**
## Email Notice
Users will **only** receive an email confirmation of their submission from **LiNQ2.xyz**. All other email correspondence will come directly from the company or marketplace **LiNQed2**.
DOC

cp README.md ABOUT.md

cat << 'HTML1' > index.html
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="theme-color" content="#0f172a">
<link rel="manifest" href="manifest.json">
<title>LiNQ2.xyz — Time is Money. Stop the Repeat — Just LiNQ In.</title>
<style>
*{box-sizing:border-box;margin:0;padding:0;font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,sans-serif}
body{background:#0f172a;color:#fff;line-height:1.5}
.topbar{display:flex;justify-content:space-between;align-items:center;padding:12px 18px;background:#0b1120;border-bottom:1px solid #1e293b;position:sticky;top:0;z-index:50;gap:8px;flex-wrap:wrap}
.brand{color:#fff;font-weight:800;text-decoration:none}
.nav-tabs,.nav-right{display:flex;gap:8px;align-items:center}
.nav-tab{background:transparent;border:1px solid #334155;color:#cbd5e1;padding:6px 12px;border-radius:50px;font-size:.8rem;font-weight:700;cursor:pointer;width:auto}
.nav-tab.active{background:#3b82f6;border-color:#3b82f6;color:#fff}
.credit-pill{background:rgba(16,185,129,.15);border:1px solid #10b981;color:#34d399;padding:5px 10px;border-radius:50px;font-size:.78rem;font-weight:700}
.auth-pill{background:linear-gradient(90deg,#8b5cf6,#ec4899);border:none;color:#fff;padding:6px 14px;border-radius:50px;font-size:.8rem;font-weight:700;cursor:pointer;width:auto}
header{text-align:center;padding:24px 16px;background:#1e293b;border-bottom:1px solid #334155}
.hero{padding:32px 16px 24px;text-align:center}
.hero h1{font-size:2.3rem;margin-bottom:10px;font-weight:900}
.grad{background:linear-gradient(90deg,#06b6d4,#8b5cf6);-webkit-background-clip:text;-webkit-text-fill-color:transparent}
.usecases{display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:12px;max-width:1060px;margin:20px auto 0;text-align:left}
.uc-card{background:#0f172a;border:1px solid #334155;border-radius:14px;padding:15px;cursor:pointer}
.badge{display:inline-block;padding:4px 12px;border-radius:50px;border:1px solid #475569;font-size:.74rem;margin-bottom:12px;color:#94a3b8;font-weight:700}
.wrap{max-width:960px;margin:12px auto 36px;padding:0 14px}
.mode-tabs{display:grid;grid-template-columns:repeat(4,1fr);gap:8px;margin-bottom:14px}
.mode-btn{background:#1e293b;border:2px solid #334155;color:#cbd5e1;padding:11px 6px;border-radius:12px;font-size:.84rem;font-weight:800;cursor:pointer}
.mode-btn.act{border-color:#06b6d4;background:rgba(6,182,212,.15);color:#fff}
.pane{padding:24px 18px;background:#1e293b;border:1px solid #334155;border-radius:16px}
form{background:rgba(15,23,42,.5);border:1px solid #334155;padding:16px;border-radius:12px;margin-top:14px}
input,textarea{width:100%;padding:11px;margin-bottom:9px;border:1px solid #475569;border-radius:8px;background:#0f172a;color:#fff;font-size:.93rem}
.email-note{background:rgba(59,130,246,.14);border:1px solid #3b82f6;border-radius:10px;padding:10px 12px;font-size:.83rem;color:#dbeafe;margin:10px 0}
.region-bar{display:flex;flex-wrap:wrap;gap:6px;margin:10px 0}
.reg-btn{width:auto;padding:5px 10px;font-size:.73rem;border-radius:50px;background:#0f172a;border:1px solid #334155;color:#94a3b8;font-weight:700}
.reg-btn.active{background:#3b82f6;border-color:#3b82f6;color:#fff}
.pick-bar{display:flex;justify-content:space-between;align-items:center;margin:8px 0;font-size:.82rem;color:#94a3b8}
.pick-bar button{width:auto;padding:4px 10px;font-size:.74rem;border-radius:6px;background:#334155;color:#fff;margin-left:5px}
.cbox{display:grid;grid-template-columns:repeat(auto-fill,minmax(170px,1fr));gap:8px;margin-bottom:14px}
.cbox label{display:flex;align-items:center;gap:7px;font-size:.82rem;padding:8px;border-radius:8px;background:#0f172a;border:1px solid #334155;cursor:pointer}
.cbox input{width:16px;height:16px;margin:0}
.rtag{font-size:.64rem;color:#94a3b8;margin-left:auto}
button{width:100%;padding:13px;border:none;border-radius:50px;font-weight:700;font-size:.96rem;cursor:pointer}
.btn-g{background:linear-gradient(135deg,#ec4899,#ef4444,#f97316);color:#fff}
.btn-s{background:linear-gradient(90deg,#06b6d4,#3b82f6);color:#fff}
.btn-j{background:linear-gradient(90deg,#8b5cf6,#6366f1);color:#fff}
.btn-a{background:linear-gradient(90deg,#10b981,#059669);color:#fff}
.queue{display:grid;gap:10px;margin-top:16px}
.q{border:1px solid #334155;border-radius:12px;padding:14px;background:#0f172a;display:grid;gap:8px}
.q pre{white-space:pre-wrap;background:#1e293b;padding:10px;border-radius:8px;font-size:.85rem;color:#e2e8f0}
.q a,.q button,.next{display:block;text-align:center;padding:10px;border-radius:8px;border:1px solid #06b6d4;background:transparent;color:#67e8f9;font-weight:700;font-size:.9rem;text-decoration:none}
.next{background:#06b6d4;color:#04121a}
.msg{color:#fbbf24;text-align:center;margin-top:8px;font-size:.88rem}
.bio-gate{background:rgba(16,185,129,.1);border:1px solid #10b981;border-radius:12px;padding:16px;margin-bottom:16px}
.avail-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(250px,1fr));gap:12px;margin-top:14px}
.avail-card{background:#0f172a;border:1px solid #334155;border-radius:12px;padding:15px}
.bio-badge{background:rgba(16,185,129,.15);border:1px solid #10b981;color:#34d399;font-size:.7rem;font-weight:800;padding:3px 9px;border-radius:50px}
.pricing{max-width:1020px;margin:24px auto;padding:0 14px;display:grid;grid-template-columns:repeat(auto-fit,minmax(250px,1fr));gap:14px}
.pcard{background:#1e293b;border:1px solid #334155;border-radius:14px;padding:20px}
.cashapp{display:block;text-align:center;padding:12px;border-radius:50px;background:#00d632;color:#04210b;font-weight:800;text-decoration:none;margin-top:12px}
footer{background:#1e293b;padding:30px 16px;text-align:center;border-top:1px solid #334155;color:#64748b;font-size:.84rem}
@media(max-width:760px){.mode-tabs{grid-template-columns:1fr 1fr}.hero h1{font-size:1.85rem}}
</style>
</head>
<body>
HTML1
echo "✅ Part 1 done!"
