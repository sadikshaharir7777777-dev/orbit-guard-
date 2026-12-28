<!doctype html>
<html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>SAFEORBIT – ORBIT GUARD 0.4 | Command Center</title>
<link rel="icon" href="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjE0MCA2MCA1ODAgNTYwIiB3aWR0aD0iNTgwIiBoZWlnaHQ9IjU2MCIgcm9sZT0iaW1nIiBhcmlhLWxhYmVsPSJPcmJpdCBHdWFyZCI+CjxwYXRoIGQ9Ik00MDAgOTAgNTkwIDE2MFYzNDBDNTkwIDQ2MCA1MTAgNTQ1IDQwMCA1OTAgMjkwIDU0NSAyMTAgNDYwIDIxMCAzNDBWMTYwWiIgZmlsbD0iIzEwMWMzMSIgc3Ryb2tlPSIjNmJkY2YyIiBzdHJva2Utd2lkdGg9IjE0IiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+CjxjaXJjbGUgY3g9IjQwMCIgY3k9IjMyNSIgcj0iODgiIGZpbGw9IiMyNzdlYjYiLz4KPGcgdHJhbnNmb3JtPSJyb3RhdGUoLTIyIDQwMCAzMjUpIj4KPGVsbGlwc2UgY3g9IjQwMCIgY3k9IjMyNSIgcng9IjI0NSIgcnk9Ijg4IiBmaWxsPSJub25lIiBzdHJva2U9IiMwODExMjAiIHN0cm9rZS13aWR0aD0iMzAiLz4KPGVsbGlwc2UgY3g9IjQwMCIgY3k9IjMyNSIgcng9IjI0NSIgcnk9Ijg4IiBmaWxsPSJub25lIiBzdHJva2U9IiNlYWYyZmMiIHN0cm9rZS13aWR0aD0iMTAiLz4KPGNpcmNsZSBjeD0iNjQ1IiBjeT0iMzI1IiByPSIyNCIgZmlsbD0iIzZiZGNmMiIvPgo8L2c+CjxwYXRoIGQ9Ik02NjAgMTEwbDMwIDggOCAyOC0yNCAyMC0yOC0xNC0yLTI4eiIgZmlsbD0iI2ZmYzA2NCIvPgo8L3N2Zz4K">
<meta name="claude:search" content="A student prototype of a space debris alert dashboard. Drag a moving Earth, satellite and debris view, enter close-approach values, and see the risk level, next checks and timeline. Dark space theme.">
<style>
:root{color-scheme:dark;--bg:#081120;--panel:#101c31;--line:#263a59;--text:#eaf2fc;--mute:#9bb0cc;--cyan:#6bdcf2;--amber:#ffc064;--red:#ff6f81;--green:#5bdca6;box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
*{box-sizing:inherit}body{margin:0;background:var(--bg);color:var(--text);font:15px/1.5 system-ui,sans-serif}
main{max-width:1100px;margin:auto;padding:18px 14px 40px;display:grid;gap:14px;grid-template-columns:minmax(0,1fr)}
h1{margin:0;font-size:26px} .brand{color:var(--cyan);font-size:12px;font-weight:800;letter-spacing:.18em;text-transform:uppercase} .subhead{font-size:12px;color:var(--mute);margin-top:3px} .hint{font-size:11px;color:var(--mute);margin-top:4px} .info-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(210px,1fr));gap:12px} .info-card{background:#0a1628;border:1px solid var(--line);border-radius:10px;padding:12px} .info-card h3{font-size:13px;margin:0 0 5px;color:var(--cyan)} .info-card p{font-size:12px;color:var(--mute)}h2{margin:0 0 10px;font-size:16px}p{margin:0}.mute{color:var(--mute);font-size:13px}
section{background:var(--panel);border:1px solid var(--line);border-radius:14px;padding:14px}
canvas{width:100%;height:340px;display:block;touch-action:none;cursor:grab;border-radius:10px;background:#050b17}
.row{display:flex;gap:10px;flex-wrap:wrap;align-items:center;margin-top:10px}
button{font:inherit;background:#1a3352;color:var(--text);border:1px solid #3a5b82;border-radius:8px;padding:8px 14px;cursor:pointer}
.fields{display:grid;grid-template-columns:1fr 1fr;gap:10px}label{font-size:12px;color:var(--mute);display:flex;flex-direction:column;justify-content:flex-end}
input{width:100%;font:inherit;background:#07111f;color:var(--text);border:1px solid var(--line);border-radius:8px;padding:9px;margin-top:3px}
input[aria-invalid=true]{border-color:var(--red)}input[type=range]{width:120px;padding:0}
#status{font-size:26px;font-weight:800}
.gauge{height:10px;border-radius:9px;position:relative;margin:14px 0 4px;background:linear-gradient(90deg,var(--green) 0 40%,var(--amber) 40% 60%,var(--red) 60%)}
#mark{position:absolute;top:-4px;width:4px;height:18px;margin-left:-2px;background:#fff;border-radius:2px}
li{margin:6px 0}ol,ul{padding-left:20px;margin:0}

.compare-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(240px,1fr));gap:12px;margin-top:12px}
.compare-card{background:#091426;border:1px solid var(--line);border-radius:12px;padding:12px;min-width:0}
.compare-card h3{margin:0 0 8px;font-size:14px;color:var(--cyan)}
.model-stage{height:190px;position:relative;overflow:hidden;border-radius:10px;background:radial-gradient(ellipse at 50% 55%,#102d50 0,#071326 55%,#030914 100%);perspective:650px;display:grid;place-items:center}
.space3d{width:150px;height:130px;position:relative;transform-style:preserve-3d;transform:rotateX(62deg) rotateZ(-22deg)}
.planet3d{position:absolute;width:78px;height:78px;left:36px;top:25px;border-radius:50%;background:radial-gradient(circle at 30% 28%,#8ce3ff 0,#277eb6 25%,#0b3769 66%,#03152e 100%);box-shadow:0 0 18px #248bd788,inset -12px -8px 20px #020a1c}
.orbit3d{position:absolute;left:4px;top:7px;width:134px;height:112px;border:1px dashed #64c9e7aa;border-radius:50%;transform:rotateX(2deg)}
.sat3d,.debris3d{position:absolute;transform-style:preserve-3d;z-index:2}
.sat3d{width:32px;height:12px;left:103px;top:51px;background:linear-gradient(90deg,#1d5790 0 28%,#d9e7ef 28% 72%,#1d5790 72%);border:1px solid #a8d7ff;box-shadow:0 0 8px #60cfff88}
.debris3d{width:12px;height:10px;left:22px;top:21px;background:linear-gradient(135deg,#ffe4a2,#9b6330);clip-path:polygon(20% 0,80% 12%,100% 65%,55% 100%,0 70%)}
.model-caption{font-size:11px;color:var(--mute);text-align:center;margin-top:7px}
.delta-list{font-size:12px;padding-left:18px;margin:8px 0 0;color:var(--mute)}
.delta-list li{margin:4px 0}
.status-pill{display:inline-block;border:1px solid var(--line);border-radius:20px;padding:2px 8px;font-size:11px;color:var(--cyan);margin:2px 0 8px}
@media(max-width:520px){.fields{grid-template-columns:1fr}.model-stage{height:165px}}
@media(min-width:800px){main{grid-template-columns:1.2fr 1fr}header,.wide{grid-column:1/-1}}
#action{border:2px solid var(--line);border-radius:10px;padding:12px;margin:10px 0;font-size:18px;font-weight:700}#impact{font-size:13px;color:var(--amber);margin-top:6px}
h3.sh{font-size:14px;margin:12px 0 4px;color:var(--cyan)}#choices{display:grid;gap:6px;margin:8px 0}#choices div{border:1px solid var(--line);border-radius:8px;padding:8px 10px;color:var(--mute)}#choices div.on{border:2px solid var(--cyan);color:var(--text);font-weight:700}
#count{display:grid;grid-template-columns:repeat(auto-fit,minmax(130px,1fr));gap:8px;margin-bottom:10px}#count div{border:1px solid var(--line);border-radius:8px;padding:8px;font-size:12px;color:var(--mute)}#count b{display:block;font-size:20px;color:var(--text);font-variant-numeric:tabular-nums}
</style></head><body><main>
<header><img src="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjE0MCA2MCA1ODAgNTYwIiB3aWR0aD0iNTgwIiBoZWlnaHQ9IjU2MCIgcm9sZT0iaW1nIiBhcmlhLWxhYmVsPSJPcmJpdCBHdWFyZCI+CjxwYXRoIGQ9Ik00MDAgOTAgNTkwIDE2MFYzNDBDNTkwIDQ2MCA1MTAgNTQ1IDQwMCA1OTAgMjkwIDU0NSAyMTAgNDYwIDIxMCAzNDBWMTYwWiIgZmlsbD0iIzEwMWMzMSIgc3Ryb2tlPSIjNmJkY2YyIiBzdHJva2Utd2lkdGg9IjE0IiBzdHJva2UtbGluZWpvaW49InJvdW5kIi8+CjxjaXJjbGUgY3g9IjQwMCIgY3k9IjMyNSIgcj0iODgiIGZpbGw9IiMyNzdlYjYiLz4KPGcgdHJhbnNmb3JtPSJyb3RhdGUoLTIyIDQwMCAzMjUpIj4KPGVsbGlwc2UgY3g9IjQwMCIgY3k9IjMyNSIgcng9IjI0NSIgcnk9Ijg4IiBmaWxsPSJub25lIiBzdHJva2U9IiMwODExMjAiIHN0cm9rZS13aWR0aD0iMzAiLz4KPGVsbGlwc2UgY3g9IjQwMCIgY3k9IjMyNSIgcng9IjI0NSIgcnk9Ijg4IiBmaWxsPSJub25lIiBzdHJva2U9IiNlYWYyZmMiIHN0cm9rZS13aWR0aD0iMTAiLz4KPGNpcmNsZSBjeD0iNjQ1IiBjeT0iMzI1IiByPSIyNCIgZmlsbD0iIzZiZGNmMiIvPgo8L2c+CjxwYXRoIGQ9Ik02NjAgMTEwbDMwIDggOCAyOC0yNCAyMC0yOC0xNC0yLTI4eiIgZmlsbD0iI2ZmYzA2NCIvPgo8L3N2Zz4K" alt="Orbit Guard logo" width="83" height="80" style="float:left;margin:0 12px 6px 0"><div class="brand">SafeOrbit Project</div><h1>Orbit Guard <span class="subhead">Version 0.4</span></h1><p class="mute">Space debris monitoring &amp; decision-support dashboard · BSCF National Astronomy Camp · Team 20 – Secondary Group</p></header><div style="border:2px solid var(--amber);border-radius:8px;padding:10px 12px;margin:10px 0;color:var(--text);font-size:14px"><b>AI disclosure:</b> An AI assistant, Claude (by Anthropic), was used to add features and fix bugs in this tool. This is a simulation with no live data.</div>
<section style="clear:both"><h2>Orbital view</h2>
<canvas id="cv" aria-label="Animated Earth, satellite and debris. Drag to move."></canvas>
<div class="row"><button id="play">Pause</button><button id="home">Reset camera</button><button id="orbitReset">Reset orbit positions</button><label>Speed<input id="speed" type="range" min="0" max="3" step=".1" value="1"></label></div>
<p class="mute">Drag empty space to rotate the camera. Drag the satellite or debris to reposition it along its illustrated orbit. Reset camera restores the viewing angle; Reset orbit positions restores the illustrated object positions. Illustration only, not to scale.</p></section>
<section aria-live="polite"><h2>Risk summary</h2><div id="status"></div><p id="facts" style="font-weight:700"></p><div id="count"></div><h3 class="sh">Final Recommendation</h3><div id="choices"></div><div id="action"></div><h3 class="sh">Why This Matters</h3><p id="why"></p><p id="impact"></p><h3 class="sh">After the fresh radar update</h3><ul id="after"></ul>
<div class="gauge"><div id="mark"></div></div><p class="mute">Log scale. High risk is above 1 in 10,000.</p>
<h2 style="margin-top:14px">Next checks</h2><ol id="checks"></ol></section>
<section class="wide" aria-live="polite"><h2>Collision chance</h2><ul id="plan"></ul><p class="mute">Repeat chance assumes each approach is independent with the same probability. Timing follows the deadlines you enter. Educational estimate only.</p></section>
<section><h2>Alert inputs</h2><div class="fields" id="fields"></div><div class="row"><button id="sample">Reset sample case</button></div></section>
<section><h2>Mission timeline</h2><ul id="time"></ul></section>
<section class="wide" id="projectExport"><h2>Live project file generator</h2><p class="mute">The project snapshot updates whenever an input changes. Download a standalone HTML copy containing the current alert data and orbital positions.</p><div class="row"><button id="downloadProject">Download new project file</button><span id="projectStatus" class="hint" aria-live="polite">Project file is ready.</span></div></section>
<section class="wide" id="stateCompare"><h2>Past vs Current Mission State</h2>
<p class="mute">Compare the last saved project state with the live values. The two orbital models are illustrative 3D views, not physical trajectory calculations.</p>
<div class="compare-grid">
 <div class="compare-card"><h3>Previous saved state</h3><span class="status-pill" id="previousRisk">Previous snapshot</span><div class="model-stage"><div class="space3d" id="previousModel"><div class="orbit3d"></div><div class="planet3d"></div><div class="sat3d"></div><div class="debris3d"></div></div></div><p class="model-caption" id="previousCaption">Loaded baseline</p></div>
 <div class="compare-card"><h3>Current live state</h3><span class="status-pill" id="currentRisk">Current snapshot</span><div class="model-stage"><div class="space3d" id="currentModel"><div class="orbit3d"></div><div class="planet3d"></div><div class="sat3d"></div><div class="debris3d"></div></div></div><p class="model-caption" id="currentCaption">Updates as values change</p></div>
</div>
<div class="compare-card" style="margin-top:12px"><h3>Change report</h3><ul class="delta-list" id="comparisonList"><li>Loading comparison…</li></ul></div>
<div class="row"><button id="setBaseline">Set current state as new previous state</button><span id="baselineStatus" class="hint" aria-live="polite">Previous state is the last saved snapshot.</span></div>
</section>
<section class="wide"><h2>Project information</h2><div class="info-grid">
<div class="info-card"><h3>1. Problem &amp; solution</h3><p>Space debris can pass close to working satellites. Orbit Guard organizes close-approach inputs, indicates a project-defined risk level and highlights useful next checks for human review.</p></div>
<div class="info-card"><h3>2. How it works</h3><p>Enter alert data → validate numeric inputs → compare collision probability with the project thresholds → review reminders and the mission timeline. People remain responsible for decisions.</p></div>
<div class="info-card"><h3>3. Technology</h3><p>HTML for structure, CSS for visual design, JavaScript for interactive behaviour, and a browser-based canvas for the orbital illustration.</p></div>
<div class="info-card"><h3>4. Limitations</h3><p>This is a learning prototype, not a live tracking or operational satellite-safety system. It does not calculate orbital trajectories, collision geometry, manoeuvre sizes or a new orbit. Miss distance, uncertainty, fuel and mission timing provide context but do not independently change the risk classification.</p></div>
<div class="info-card"><h3>5. Future improvements</h3><p>Possible future work includes testing with real conjunction data, adding validated orbital-analysis methods, improving decision-support logic and review by qualified experts.</p></div>
<div class="info-card"><h3>6. Objective</h3><p>Explore how astronomy, programming and decision-support systems can make complex satellite information easier to interpret and support informed human decisions.</p></div>
</div></section>
<p class="mute wide">SAFEORBIT – ORBIT GUARD 0.4 · Educational prototype only · Not for operational use. It does not make manoeuvre decisions or command satellites.</p>
</main>
<!-- ORBIT_GUARD_SNAPSHOT -->
<script>
const $=id=>document.getElementById(id);
const snapshotNode=$("orbit-guard-snapshot");
let savedSnapshot={};
try{savedSnapshot=snapshotNode?JSON.parse(snapshotNode.textContent):{}}catch(e){savedSnapshot={}}
const F=[["sat","Protected satellite","Meghna-Sat 1"],["deb","Debris object","SL-16 DEB"],["alt","Altitude (km)",540],["size","Debris size (m)",.8],["pc","Collision probability (0 to 1)",.00085],["miss","Miss distance (m)",420],["unc","Position uncertainty (m)",650],["tca","Closest approach (hours)",26],["radar","Next radar update (hours)",5],["burn","Burn upload deadline (hours)",14],["pass","Mission pass (hours)",18],["fuel","Fuel remaining (%)",18],["rep","Number of similar approaches",10]];
if(savedSnapshot.fields)F.forEach(item=>{if(Object.prototype.hasOwnProperty.call(savedSnapshot.fields,item[0]))item[2]=typeof item[2]==="number"?Number(savedSnapshot.fields[item[0]]):String(savedSnapshot.fields[item[0]])});
const LIMITS={alt:{min:100,max:50000,step:"any",hint:"Valid range: 100 to 50,000 km."},size:{min:0,max:1000,step:"any",hint:"Valid range: 0 to 1,000 metres."},rep:{min:1,max:100000,step:1,hint:"Whole number from 1 to 100,000."},pc:{min:0,max:1,step:"any",hint:"Valid range: 0 to 1."},miss:{min:0,max:10000000,step:"any",hint:"Valid range: 0 to 10,000,000 metres."},unc:{min:0,max:10000000,step:"any",hint:"Valid range: 0 to 10,000,000 metres."},tca:{min:0,max:720,step:"any",hint:"Valid range: 0 to 720 hours."},radar:{min:0,max:720,step:"any",hint:"Valid range: 0 to 720 hours."},burn:{min:0,max:720,step:"any",hint:"Valid range: 0 to 720 hours."},pass:{min:0,max:720,step:"any",hint:"Valid range: 0 to 720 hours."},fuel:{min:0,max:100,step:"any",hint:"Valid range: 0 to 100 percent."}};
$("fields").replaceChildren();
F.forEach(([id,name,v])=>{const l=document.createElement("label");l.textContent=name;const i=document.createElement("input");i.id=id;i.value=v;if(typeof v=="number"){i.type="number";const lim=LIMITS[id];i.step=lim.step;i.min=lim.min;i.max=lim.max}i.oninput=()=>{if(["tca","radar","burn","pass"].includes(id))t0=Date.now();analyze()};l.append(i);if(LIMITS[id]){const h=document.createElement("span");h.className="hint";h.id=id+"-hint";h.textContent=LIMITS[id].hint;l.append(h)}$("fields").append(l)});
function show(el,items){$(el).replaceChildren(...items.map(t=>{const li=document.createElement("li");li.textContent=t;return li}))}
let inputsValid=true,t0=Date.now();
function tick(){
 const box=$("count");if(!inputsValid){box.replaceChildren();return}
 box.replaceChildren(...[["Burn upload deadline","burn"],["Fresh radar","radar"],["Closest approach","tca"],["Flood-mapping pass","pass"]].map(([name,id])=>{
  const sec=Math.max(0,Math.round((t0+Number($(id).value)*36e5-Date.now())/1000)),d=document.createElement("div"),b=document.createElement("b");
  b.textContent=sec?[Math.floor(sec/3600),Math.floor(sec/60)%60,sec%60].map(n=>String(n).padStart(2,"0")).join(":"):"Time passed";
  d.append(name,b);return d}));
}
setInterval(tick,1000);
function updateProjectStatus(){const el=$("projectStatus");if(el)el.textContent=inputsValid?"Project snapshot updated — ready to download.":"Correct the invalid inputs before downloading a project file.";const b=$("downloadProject");if(b)b.disabled=!inputsValid}
function analyze(){
 const v={};let ok=true;
 F.forEach(([id,,d])=>{const i=$(id);if(typeof d!="number")return;const n=Number(i.value),lim=LIMITS[id],bad=i.value.trim()===""||!Number.isFinite(n)||n<lim.min||n>lim.max||(id==="rep"&&!Number.isInteger(n));i.setAttribute("aria-invalid",bad);i.setAttribute("aria-describedby",id+"-hint");if(bad)ok=false;v[id]=n});
 const st=$("status");$("mark").hidden=!ok;
 inputsValid=ok;updateProjectStatus();if(typeof updateComparison==="function")updateComparison();
 if(!ok){st.textContent="Check inputs";st.style.color="var(--red)";$("why").textContent="Fill every red box with a valid number. Use the range shown under each field. Probability must be 0–1, fuel 0–100%, and time values 0–720 hours. Red fields need correction.";$("action").textContent="";$("choices").replaceChildren();$("after").replaceChildren();$("facts").textContent="";tick();$("impact").textContent="";show("checks",[]);show("time",[]);show("plan",[]);return}
 const high=v.pc>1e-4,mid=v.pc>1e-5,late=v.radar>=Math.min(v.burn,v.tca);
 st.textContent=high?"High risk":mid?"Elevated, review":"Lower indicated risk";st.style.color=high?"var(--red)":mid?"var(--amber)":"var(--green)";
 $("why").textContent=(v.pc?"About 1 in "+Math.round(1/v.pc).toLocaleString()+". ":"Probability entered as zero. ")+(v.unc>=v.miss?"Uncertainty is at least as large as the miss distance, so the paths may overlap.":"Uncertainty is smaller than the miss distance, which alone does not prove safety.");
 $("mark").style.left=Math.min(99,Math.max(1,(Math.log10(v.pc||1e-7)+7)*20))+"%";
 show("checks",[late?(high?"Radar update is too late. Escalate to mission operators now.":"Radar update will arrive after the deadline. Keep monitoring with the current data."):"Review the radar update due in "+v.radar+" hours.",high?(Math.min(v.burn,v.tca)<=0?"Upload deadline has passed. Reassess with qualified operators now.":"Reassess with qualified operators before the upload deadline."):"Keep monitoring and reassess if the data changes.","Weigh "+v.fuel+"% fuel and the mission pass, then record the decision."]);
 const pct=x=>x===0?"0%":x<1e-6?"less than 0.0001%":Number((x*100).toPrecision(3))+"%";
 const total=-Math.expm1(v.rep*Math.log1p(-v.pc)),limit=Math.min(v.burn,v.tca);
 const clock=h=>new Date(t0+h*36e5).toLocaleString([], {weekday:"short",day:"numeric",month:"short",hour:"2-digit",minute:"2-digit"});
 const overlap=v.unc>=v.miss;
 const when=limit<=0?"Deadline has passed. Escalate to mission operators now.":
  high&&overlap&&v.radar<limit?"Prepare the burn now. Decide after the radar update in "+v.radar+" hours. If risk stays high, upload within "+limit+" hours (before "+clock(limit)+").":
  high?"Plan the burn and get operator approval now. Upload within "+limit+" hours (before "+clock(limit)+").":
  mid?"Do not move yet. Review again before "+clock(limit)+".":"No move indicated now. Keep monitoring.";
 const pick=limit<=0?-1:!high?0:overlap&&v.radar<limit?1:2;
 $("choices").replaceChildren(...["Monitor Only","Prep & Wait for Fresh Radar","Immediate Avoidance Burn"].map((t,i)=>{const d=document.createElement("div");d.textContent=(i===pick?"✓ Recommended: ":"")+t;if(i===pick)d.className="on";return d}));
 show("after",v.radar<limit?["Radar arrives in "+v.radar+" hours, leaving "+Number((limit-v.radar).toFixed(2))+" hours to act.","New Pc above 1 in 10,000: Immediate Avoidance Burn, with operator approval, before the deadline.","New Pc 1 in 10,000 or lower: Monitor Only. Keep reviewing if it is still above 1 in 100,000."]:["The radar update will not arrive in time. Decide with the current data."]);
 tick();
 $("facts").textContent="Altitude: "+v.alt+" km · Debris: "+$("deb").value+", "+v.size+" m";
 $("action").textContent=when;$("action").style.borderColor=st.style.color;
 $("impact").textContent=high||mid?"Cost of a burn: about 2 months of mission life (sample case estimate), with "+v.fuel+"% fuel left."+(v.pass>0&&v.pass<v.tca?" The flood-mapping pass in "+v.pass+" hours (south of Bangladesh) may be disrupted, so plan a backup.":""):"";
 show("plan",["Chance this approach: "+pct(v.pc),"Chance of at least one collision in "+v.rep+" similar approaches: "+pct(total),"Average expected collisions in "+v.rep+" approaches: "+Number((v.rep*v.pc).toPrecision(3)),v.fuel<20?"Fuel is low ("+v.fuel+"%). Check it is enough before planning a move.":"Fuel remaining: "+v.fuel+"%."]);
 objs[1].r=objs[0].r+.04+.4*Math.min(1,Math.log10(v.miss+1)/7);
 show("time",[["Radar update",v.radar],["Burn upload deadline",v.burn],["Mission pass",v.pass],["Closest approach",v.tca]].sort((a,b)=>a[1]-b[1]).map(e=>e[0]+": in "+e[1]+" hours"));
}
$("sample").onclick=()=>{t0=Date.now();F.forEach(([id])=>$(id).value=DEFAULT_FIELDS[id]);analyze()};

const cv=$("cv"),g=cv.getContext("2d");
let W,H,yaw=.4,pitch=.35,spin=0,playing=!matchMedia("(prefers-reduced-motion:reduce)").matches,drag=null,last=0;
const initialOrbits=[{id:"sat",r:1.55,tilt:.35,a:.5,w:.45},{id:"deb",r:1.8,tilt:-.75,a:2.6,w:-.33}];
if(Array.isArray(savedSnapshot.orbits))initialOrbits.forEach(o=>{const saved=savedSnapshot.orbits.find(x=>x.id===o.id);if(saved)Object.assign(o,saved)});
const objs=initialOrbits.map(o=>({...o}));
const land=[];for(let i=0;i<2600;i++){const y=1-2*(i+.5)/2600,t=i*2.39996,s=Math.sqrt(1-y*y),p=[s*Math.cos(t),y,s*Math.sin(t)];if(Math.sin(3.1*p[0]+1)+Math.sin(4.3*p[1]+2)+Math.sin(3.7*p[2])+Math.sin(7*p[0]*p[2])>.9)land.push(p)}
const R=()=>Math.min(W,H*1.15)*.24;
function proj([x,y,z]){const c=Math.cos(yaw),s=Math.sin(yaw),x1=x*c+z*s,z1=z*c-x*s,cp=Math.cos(pitch),sp=Math.sin(pitch),y1=y*cp-z1*sp,z2=y*sp+z1*cp;return[W/2+x1*R(),H/2-y1*R(),z2]}
const orbit=(o,a)=>proj([o.r*Math.cos(a),o.r*Math.sin(a)*Math.sin(o.tilt),o.r*Math.sin(a)*Math.cos(o.tilt)]);
const behind=p=>p[2]<0&&Math.hypot(p[0]-W/2,p[1]-H/2)<R();
function dot(x,y,r,c){g.fillStyle=c;g.beginPath();g.arc(x,y,r,0,7);g.fill()}
function draw(){
 const d=devicePixelRatio||1;W=cv.clientWidth;H=cv.clientHeight;
 if(cv.width!=Math.round(W*d)){cv.width=Math.round(W*d);cv.height=Math.round(H*d)}
 g.setTransform(d,0,0,d,0,0);g.clearRect(0,0,W,H);

 // Deep-space star field
 for(let i=0;i<150;i++){
  const x=(i*137.508+17)%W,y=(i*83.17+29)%H;
  const r=i%13===0?1.25:.55;
  dot(x,y,r,i%7===0?"#dcecff":"#7894b8");
 }

 // Soft nebula haze behind the planet
 const haze=g.createRadialGradient(W*.5,H*.52,R()*.65,W*.5,H*.52,R()*2.25);
 haze.addColorStop(0,"rgba(24,91,150,.13)");haze.addColorStop(1,"rgba(4,12,28,0)");
 g.fillStyle=haze;g.fillRect(0,0,W,H);

 // Earth: layered ocean, atmospheric rim, shaded spherical surface
 const cx=W/2,cy=H/2,rad=R();
 const atmosphere=g.createRadialGradient(cx,cy,rad*.82,cx,cy,rad*1.13);
 atmosphere.addColorStop(0,"rgba(52,165,255,0)");
 atmosphere.addColorStop(.84,"rgba(63,177,255,.08)");
 atmosphere.addColorStop(.94,"rgba(93,197,255,.34)");
 atmosphere.addColorStop(1,"rgba(36,119,231,0)");
 dot(cx,cy,rad*1.13,atmosphere);
 const ocean=g.createRadialGradient(cx-rad*.34,cy-rad*.42,rad*.05,cx+rad*.18,cy+rad*.2,rad*1.12);
 ocean.addColorStop(0,"#328fc0");ocean.addColorStop(.42,"#12639a");ocean.addColorStop(.78,"#08345f");ocean.addColorStop(1,"#020d25");
 dot(cx,cy,rad,ocean);

 // Subtle limb shading
 g.save();g.beginPath();g.arc(cx,cy,rad,0,Math.PI*2);g.clip();
 const limb=g.createRadialGradient(cx-rad*.25,cy-rad*.32,rad*.2,cx,cy,rad*1.04);
 limb.addColorStop(.58,"rgba(0,0,0,0)");limb.addColorStop(1,"rgba(0,5,20,.72)");
 g.fillStyle=limb;g.fillRect(cx-rad,cy-rad,rad*2,rad*2);
 const c=Math.cos(spin),sn=Math.sin(spin);

 // Continents with softly varying greens and tan highlands
 land.forEach(([x,y,z],i)=>{
  const p=proj([x*c+z*sn,y,z*c-x*sn]);
  if(p[2]>0){
   const shade=Math.max(.25,Math.min(1,.45+p[2]*.55));
   dot(p[0],p[1],Math.max(1,rad/34),`rgba(${55+Math.sin(i)*18},${126+Math.cos(i)*28},${76+Math.sin(i*.3)*14},${shade*.9})`);
  }
 });
 // Fine cloud wisps, fixed in the rotating frame
 for(let i=0;i<520;i++){
  const yy=Math.sin(i*12.9898)*.78,xx=Math.cos(i*78.233)*Math.sqrt(1-yy*yy),zz=Math.sin(i*37.719)*Math.sqrt(1-yy*yy);
  const p=proj([xx*c+zz*sn,yy,zz*c-xx*sn]);
  if(p[2]>.08&&Math.hypot(p[0]-cx,p[1]-cy)<rad*.98){
   dot(p[0],p[1],.8+((i*7)%4)*.22,`rgba(222,242,255,${.08+p[2]*.17})`);
  }
 }
 g.restore();

 // A few sunlit orbital dust motes, separate from the tracked debris object
 for(let i=0;i<46;i++){
  const a=i*2.39996+spin*.12,rr=rad*(1.25+(i%9)*.105);
  const x=cx+Math.cos(a)*rr*1.42,y=cy+Math.sin(a)*rr*.58;
  const alpha=.18+(i%5)*.09;
  dot(x,y,i%8===0?1.8:1,`rgba(220,232,245,${alpha})`);
 }

 // Orbital tracks and spacecraft
 objs.forEach(o=>{
  const col=o.id==="sat"?"#8bdcff":"#ffc879";
  g.save();g.setLineDash([3,7]);g.lineWidth=1;g.strokeStyle=o.id==="sat"?"rgba(105,208,255,.42)":"rgba(255,190,105,.36)";
  g.beginPath();
  for(let i=0;i<=180;i++){const p=orbit(o,i/180*6.283);if(i===0)g.moveTo(p[0],p[1]);else g.lineTo(p[0],p[1])}
  g.stroke();g.restore();

  const p=orbit(o,o.a);o.p=p;g.globalAlpha=behind(p)?.35:1;
  if(o.id==="sat"){
   // Satellite solar arrays: blue photovoltaic cells with metallic grid lines
   const panel=(x,y,w,h)=>{
    const grad=g.createLinearGradient(x,y,x+w,y+h);grad.addColorStop(0,"#245d9b");grad.addColorStop(.5,"#173f78");grad.addColorStop(1,"#0b2854");
    g.fillStyle=grad;g.fillRect(x,y,w,h);g.strokeStyle="#8bbce9";g.lineWidth=.8;g.strokeRect(x,y,w,h);
    g.strokeStyle="rgba(166,213,255,.55)";g.lineWidth=.55;
    for(let k=1;k<5;k++){g.beginPath();g.moveTo(x+w*k/5,y);g.lineTo(x+w*k/5,y+h);g.stroke()}
    g.beginPath();g.moveTo(x,y+h/2);g.lineTo(x+w,y+h/2);g.stroke();
   };
   g.save();g.translate(p[0],p[1]);g.rotate(-.18);
   panel(-31,-7,21,14);panel(10,-7,21,14);
   // Central spacecraft bus, gold insulation and dark equipment face
   g.fillStyle="#b7a477";g.fillRect(-9,-9,18,18);
   g.fillStyle="#d8d0b8";g.fillRect(-6,-7,12,14);
   g.fillStyle="#263b53";g.fillRect(-4,-5,8,10);
   g.fillStyle="#9ddfff";g.fillRect(-2,-3,4,6);
   // Antenna boom and dish
   g.strokeStyle="#d9e5ef";g.lineWidth=1.2;g.beginPath();g.moveTo(0,-9);g.lineTo(0,-15);g.stroke();
   g.fillStyle="#dce8ef";g.beginPath();g.arc(0,-16,3,Math.PI,Math.PI*2);g.fill();
   g.restore();
  }else{
   // Irregular reflective debris fragment with a faint particle wake
   for(let i=1;i<8;i++){const q=orbit(o,o.a-Math.sign(o.w)*i*.055);dot(q[0],q[1],2.8-i*.28,`rgba(255,190,105,${.36-i*.035})`)}
   g.save();g.translate(p[0],p[1]);g.rotate(o.a*.7);
   const grad=g.createLinearGradient(-8,-7,8,8);grad.addColorStop(0,"#fff0c8");grad.addColorStop(.45,"#d39a52");grad.addColorStop(1,"#72502f");
   g.fillStyle=grad;g.strokeStyle="#ffe0a5";g.lineWidth=.8;g.beginPath();
   g.moveTo(-8,-3);g.lineTo(-3,-8);g.lineTo(2,-5);g.lineTo(8,-1);g.lineTo(5,5);g.lineTo(-2,8);g.lineTo(-7,3);g.closePath();g.fill();g.stroke();
   g.restore();
  }
  g.globalAlpha=1;g.fillStyle="#eaf2fc";g.font="12px system-ui";g.textAlign="center";
  g.fillText($(o.id).value,p[0],p[1]-22);
 });
}
function loop(t){const dt=Math.min(.05,(t-last)/1000);last=t;if(playing){const k=dt*$("speed").value;spin+=k*.25;objs.forEach(o=>{if(o!==drag?.o)o.a+=o.w*k})}draw();requestAnimationFrame(loop)}
const at=e=>{const r=cv.getBoundingClientRect();return[e.clientX-r.left,e.clientY-r.top]};
cv.onpointerdown=e=>{const[x,y]=at(e);drag={x,y,o:objs.find(o=>o.p&&Math.hypot(o.p[0]-x,o.p[1]-y)<28)};cv.setPointerCapture(e.pointerId)};
cv.onpointermove=e=>{if(!drag)return;const[x,y]=at(e),o=drag.o;
 if(o){let best=1e9;for(let i=0;i<360;i++){const a=i/360*6.283,p=orbit(o,a),m=Math.hypot(p[0]-x,p[1]-y);if(m<best){best=m;o.a=a}}}
 else{yaw+=(x-drag.x)*.01;pitch=Math.max(-1.3,Math.min(1.3,pitch+(y-drag.y)*.01))}drag.x=x;drag.y=y};
cv.onpointerup=cv.onpointercancel=()=>{drag=null;updateComparison()};
const label=()=>$("play").textContent=playing?"Pause":"Play";
$("play").onclick=()=>{playing=!playing;label()};$("home").onclick=()=>{yaw=.4;pitch=.35};$("orbitReset").onclick=()=>{objs.forEach((o,i)=>o.a=initialOrbits[i].a);updateComparison()};

const DEFAULT_FIELDS={sat:"Meghna-Sat 1",deb:"SL-16 DEB",alt:540,size:.8,pc:.00085,miss:420,unc:650,tca:26,radar:5,burn:14,pass:18,fuel:18,rep:10};
function readFields(){const out={};F.forEach(([id,,def])=>out[id]=typeof def==="number"?Number($(id).value):$(id).value);return out}
function riskOf(f){return Number(f.pc)>1e-4?"High":Number(f.pc)>1e-5?"Elevated":"Lower"}
let previousState={
 fields:{...DEFAULT_FIELDS,...(savedSnapshot.previousState?.fields||savedSnapshot.fields||{})},
 orbits:savedSnapshot.previousState?.orbits||savedSnapshot.orbits||initialOrbits.map(o=>({...o}))
};
function updateComparison(){
 const now=readFields(),old=previousState.fields||DEFAULT_FIELDS;
 $("previousRisk").textContent="Risk: "+riskOf(old);
 $("currentRisk").textContent="Risk: "+riskOf(now);
 $("previousCaption").textContent="Saved: "+(savedSnapshot.savedAt?new Date(savedSnapshot.savedAt).toLocaleString():"initial sample");
 $("currentCaption").textContent="Live values · "+new Date().toLocaleTimeString();
 const oldOrbits=previousState.orbits||initialOrbits,curOrbits=objs;
 const setModel=(id,fields,orbits)=>{
  const model=$(id),sat=orbits.find(o=>o.id==="sat"),deb=orbits.find(o=>o.id==="deb");
  if(sat)model.querySelector(".sat3d").style.transform=`translate3d(${Math.cos(sat.a)*25}px,${Math.sin(sat.a)*17}px,${Math.sin(sat.a)*18}px) rotateZ(${sat.a*25}deg)`;
  if(deb)model.querySelector(".debris3d").style.transform=`translate3d(${Math.cos(deb.a)*35}px,${Math.sin(deb.a)*25}px,${Math.sin(deb.a)*22}px) rotateZ(${deb.a*50}deg)`;
  model.querySelector(".orbit3d").style.transform=`rotateX(${5+Number(fields.unc||0)/1000000*12}deg) rotateZ(${Number(fields.miss||0)/10000000*25}deg)`;
 };
 setModel("previousModel",old,oldOrbits);setModel("currentModel",now,curOrbits);
 const rows=[
  ["Altitude (km)",old.alt,now.alt],
  ["Debris size (m)",old.size,now.size],
  ["Collision probability",old.pc,now.pc],
  ["Miss distance (m)",old.miss,now.miss],
  ["Position uncertainty (m)",old.unc,now.unc],
  ["Closest approach (h)",old.tca,now.tca],
  ["Radar update (h)",old.radar,now.radar],
  ["Burn deadline (h)",old.burn,now.burn],
  ["Mission pass (h)",old.pass,now.pass],
  ["Fuel remaining (%)",old.fuel,now.fuel],
  ["Similar approaches",old.rep,now.rep],
  ["Satellite",old.sat,now.sat],["Debris",old.deb,now.deb]
 ];
 const list=$("comparisonList");list.replaceChildren();
 let changed=0;
 rows.forEach(([label,a,b])=>{
  const same=String(a)===String(b);if(!same)changed++;
  const li=document.createElement("li");
  let diff="";
  if(typeof a==="number"&&typeof b==="number"&&Number.isFinite(a)&&Number.isFinite(b)){
   const d=b-a;diff=` · change ${d>0?"+":""}${Number(d.toPrecision(5))}`;
  }
  li.textContent=`${label}: ${a} → ${b}${diff}${same?" · unchanged":""}`;
  list.append(li);
 });
 if(!changed){const li=document.createElement("li");li.textContent="No input changes compared with the previous saved state.";list.append(li)}
 $("baselineStatus").textContent=changed+" changed field(s) compared with previous state.";
}
$("setBaseline").onclick=()=>{
 previousState={fields:readFields(),orbits:objs.map(o=>({...o}))};
 updateComparison();
 $("baselineStatus").textContent="New comparison baseline set. It will be included in the next project file.";
};
function downloadProjectFile(){
 if(!inputsValid)return;
 const fields={};F.forEach(([id,,def])=>{fields[id]=$(id).value});
 const snapshot={version:"0.4",savedAt:new Date().toISOString(),fields,orbits:objs.map(o=>({id:o.id,r:o.r,tilt:o.tilt,a:o.a,w:o.w})),previousState:{fields:previousState.fields,orbits:previousState.orbits}};
 const safeJson=JSON.stringify(snapshot).replace(/</g,"\\u003c").replace(/>/g,"\\u003e").replace(/&/g,"\\u0026");
 const doc=document.documentElement.cloneNode(true);
 doc.querySelector("#orbit-guard-snapshot")?.remove();
 const node=document.createElement("script");node.id="orbit-guard-snapshot";node.type="application/json";node.textContent=safeJson;
 const main=doc.querySelector("body > script:not([id])");main.before(node);
 const output="<!doctype html>\n"+doc.outerHTML;
 const blob=new Blob([output],{type:"text/html;charset=utf-8"});
 const url=URL.createObjectURL(blob);const a=document.createElement("a");
 const stamp=new Date().toISOString().replace(/[:.]/g,"-");
 a.href=url;a.download="Orbit_Guard_Project_"+stamp+".html";document.body.append(a);a.click();a.remove();
 setTimeout(()=>URL.revokeObjectURL(url),1500);
 $("projectStatus").textContent="New project file generated with the current values.";
}
$("downloadProject").addEventListener("click",downloadProjectFile);
label();analyze();updateComparison();requestAnimationFrame(loop);
</script></body></html>
