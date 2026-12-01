import Foundation

/// Fork presentation only; transport, authentication and provider detail rendering remain upstream-owned.
extension CLIServeWebUI {
    static let personalStyle = #"""
    body { background: var(--page); }
    :root { --page:#f5f5f0; --surface:#fff; --text:#202b30; --muted:#59686e;
         --line:#ced5d3; }
    @media(prefers-color-scheme:dark) {
      :root { --page:#131c21; --surface:#19262d; --text:#edf2ed; --muted:#a5b9bf;
         --line:#3a4a50; }
    }
    .shell { width:min(1320px,100%); padding:12px 18px; }
    .brand h1 { font-family:Georgia,serif; font-size:22px; font-weight:400;
         letter-spacing:-.03em; }
    .mark { display:none; }
    .topbar { border-bottom:2px solid var(--text); padding-bottom:10px;
         margin-bottom:8px; min-height:0; }
    .personal-intro { margin:8px 0; display:flex; justify-content:space-between;
         gap:20px; align-items:end; }
    .personal-intro > div { display:none; }
    .display-preferences { display:none; }
    .personal-intro h2 { font-size:26px; margin:0 0 6px; font-weight:500;
         }
    .personal-intro p { color:var(--muted); margin:0; }
    .comparison-labels,.provider-summary { display:grid; grid-template-columns:minmax(160px,
        1.2fr) 1fr 1fr 1fr; gap:24px; align-items:center; }
    .comparison-labels { padding:12px 24px; color:var(--muted); font-size:12px;
         text-transform:uppercase; letter-spacing:.08em; }
    .provider-row { border-top:1px solid var(--line); padding:10px 16px;
         background:var(--surface); }
    .provider-row:last-child { border-bottom:1px solid var(--line);
         }
    .provider-summary { min-height:48px; }
    .provider-summary h3 { font-size:20px; margin:0; display:flex;
         align-items:center; gap:12px; }
    .allowance { display:flex; align-items:center; gap:16px; }
    .gauge { flex:none; width:48px; height:48px; border-radius:50%;
         background:conic-gradient(var(--gauge-color,#227b70) calc(var(--remaining)*1%),
        var(--line) 0); position:relative; }
    .gauge::after { content:""; position:absolute; inset:6px; border-radius:50%;
         background:var(--surface); }
    .gauge.warning { --gauge-color:var(--warning); } .gauge.critical { --gauge-color:var(--critical);
         }
    .reading { font:24px ui-monospace,SFMono-Regular,Consolas,monospace;
         letter-spacing:-.04em; }
    .reading.warning { color:var(--warning); } .reading.critical { color:var(--critical);
         }
    .reading-note,.row-updated { font-size:12px; color:var(--muted);
         margin-top:6px; }
    .window-overview { display:flex; flex-wrap:wrap; gap:24px; margin:8px 0;
         padding-top:8px; border-top:1px solid var(--line); }
    .window-overview .window-summary { flex:1; min-width:160px; }
    .window-overview meter { width:100%; height:12px; accent-color:#227b70;
         }
    .row-actions button:not([aria-expanded]) { display:none; }
    .editing .row-actions { display:flex; }
    .editing .row-actions button { display:block; }
    .row-actions button[aria-expanded] { min-height:30px; padding:4px 8px;
         }
    .row-actions { display:none; gap:8px; flex-wrap:wrap; margin-top:6px;
         }
    button,select { min-height:44px; border-radius:4px; }
    button:hover { transform:translateY(-1px); } button:active { transform:translateY(1px);
         }
    :focus-visible { outline:3px solid #16839a; outline-offset:3px;
         }
    .row-actions button { background:transparent; color:var(--text);
         border:1px solid var(--line); padding:8px 12px; }
    .row-actions button[aria-pressed=true] { background:var(--text);
         color:var(--page); }
    .reset-cell { display:grid; grid-template-columns:1fr auto; gap:4px 8px; align-items:center; }
    .reset-cell button { grid-column:2; grid-row:1 / span 2; min-height:32px; padding:4px 8px; }
    .reset-cell .reading-note { grid-column:1; }
    .provider-detail { margin-top:20px; display:grid; grid-template-columns:repeat(auto-fit,
        minmax(240px,1fr)); gap:20px; }
    .provider-detail[hidden] { display:none; }
    .provider-detail .card { box-shadow:none; border-radius:0; border:0;
         background:var(--page); }
    .recovery { margin:12px 0; color:var(--critical); }
    .layout-edit { white-space:nowrap; }
    .sr-only { position:absolute; width:1px; height:1px; overflow:hidden;
         clip-path:inset(50%); }
    @media(max-width:650px) {
      .shell { padding:8px; }
      .allowance { gap:8px; } .gauge { width:40px; height:40px; } .gauge::after { inset:5px;
         } .topbar { align-items:start; gap:8px; flex-direction:row;
         margin-bottom:6px; }
      .brand h1 { font-size:20px; } .version { display:none; }
      .personal-intro { margin:6px 0; align-items:center; }
      .personal-intro p,.display-preferences,.window-overview { display:none;
         }
      .meta { font-size:11px; } .layout-edit { min-height:32px; padding:4px 8px;
         }
      .personal-intro > div { display:none; }
    .display-preferences { display:none; }
    .personal-intro h2 { max-width:200px; }
      .provider-row { padding:12px; }
      .provider-summary { gap:8px 12px; min-height:0; }
      .provider-summary > :nth-child(4) { display:none; }
      .provider-summary > :nth-child(3) { grid-column:1 / -1; }
      .provider-summary > :nth-child(3) .reading-note { display:none;
         }
      .row-actions { margin-top:8px; }
      .row-actions button:not([aria-expanded]) { display:none; }
      .editing .row-actions button { display:block; }
      .row-actions button[aria-expanded] { min-height:32px; padding:4px 8px;
         } .personal-intro h2 { font-size:22px; }
      .personal-intro p { font-size:12px; } .comparison-labels { display:none;
         }
      .provider-row { padding:8px; position:relative; }
         top:88px; margin:0; }
         min-height:32px; } .provider-summary { grid-template-columns:1fr 1fr;
         gap:16px 12px; }
      .provider-summary h3 { font-size:18px; } .reading { font-size:25px;
         }
      .row-actions { gap:6px; } .row-actions button { padding:8px 10px;
         }
      .provider-detail { grid-template-columns:minmax(0,1fr); }
      .display-preferences { flex-wrap:wrap; } .meta { flex-wrap:wrap;
         }
    }
    @media(prefers-reduced-motion:reduce) { *,*::before,*::after { transition:none!important;
         animation:none!important; } }
    """#

    static let personalScript = #"""
    const personalKey = "codexbar.dashboard.layout.v1";
    let personal = { pins:["codex","claude","grok","openrouter"], order:[],
         expanded:null };
    try {
      const saved = JSON.parse(localStorage.getItem(personalKey));

      if (saved && Array.isArray(saved.pins) && Array.isArray(saved.order)) personal = {...personal,
        ...saved};
    } catch {}
    function savePersonal() { try { localStorage.setItem(personalKey,
        JSON.stringify(personal)); } catch {} }
    function orderedProviders(providers) {
      const index = id => personal.order.includes(id) ? personal.order.indexOf(id) : 10000;

      return [...providers].sort((a,b) => Number(personal.pins.includes(b.id))-Number(personal.pins.includes(a.id))
        || index(a.id)-index(b.id) || finiteNumber(a.display?.sortKey)-finiteNumber(b.display?.sortKey));

    }
    function renderPersonalDashboard(snapshot) {
      elements.providers.removeAttribute("aria-live");
      const focused = document.activeElement?.dataset.focus;
      const intro = node("div","personal-intro");
      const heading = node("div"); heading.append(node("h2","","Your provider allowances"),
        node("p","","Compare remaining capacity. Pinned providers stay first."));

      const edit=node("button","layout-edit","Arrange providers");
         edit.type="button"; edit.dataset.focus="arrange";
      edit.setAttribute("aria-pressed",String(Boolean(personal.editing)));

      elements.providers.classList.toggle("editing",Boolean(personal.editing));

      edit.addEventListener("click",()=>{ personal.editing=!personal.editing;
         elements.providers.classList.toggle("editing",personal.editing);
         edit.setAttribute("aria-pressed",String(personal.editing));
         });
      intro.append(heading,edit);
      const announcement = node("p","sr-only"); announcement.setAttribute("role",
        "status");
      const labels = node("div","comparison-labels");
      for (const label of ["Provider","Tightest allowance","Next reset",
        "Spend · USD"]) labels.append(node("span","",label));
      const list = node("div","comparison-list");
      const providers = orderedProviders(snapshot.providers || []);

      function arrange() {
        const active = document.activeElement;
        const rows = [...list.children];
        for (const p of orderedProviders(providers)) {
          const row = rows.find(row => row.dataset.provider === p.id);

          if (list.moveBefore) list.moveBefore(row,null); else list.append(row);

        }
        active?.focus();
      }
      for (const provider of providers) {
        const row = node("article","provider-row"); row.dataset.provider = provider.id;

        const summary = node("div","provider-summary");
        const name = node("div"); const title = node("h3"); title.append(providerGlyph(provider),
        node("span","",provider.name || provider.id));
        const age = dateValue(provider.updatedAt);
        const stale = state.forceStale || (age !== null && Date.now()-age > (snapshot.staleAfterSeconds || 180)*1000);

        name.append(title,node("div","row-updated",
          age === null ? "Update time unavailable" :
          `${stale ? "Stale · " : ""}Updated ${relativeTime(provider.updatedAt)}`));

        const windows = visibleWindows(provider.windows).filter(w =>
          typeof w.usedPercent === "number" && Number.isFinite(w.usedPercent));

        const tightest = [...windows].sort((a,b)=>b.usedPercent-a.usedPercent)[0];

        const resets = windows.filter(w=>dateValue(w.resetAt)!==null).sort((a,
        b)=>dateValue(a.resetAt)-dateValue(b.resetAt));
        const allowance = node("div");
        const credit = provider.credits;
        let reading = tightest ? percent(tightest.remainingPercent ?? Math.max(0,
        100-tightest.usedPercent)) : "—";
        let note = tightest ? `${tightest.label || "Usage"} remaining` : "No reported limit";

        if (credit?.remaining != null && provider.id === "openrouter"
          && /^(usd|\$|dollars?)$/i.test(credit.unit || "")) {
          reading = dollars(credit.remaining); note = "Credit remaining · USD";

        }
        if (provider.error) note = "Last known allowance · fetch failed";

        if (provider._pending) { reading = "—"; note = "Refreshing provider…";
         }
        const allowanceText=node("div");
        allowanceText.append(node("div",`reading ${tightest ? worstWindowLevel(windows) : ""}`,
        reading),node("div","reading-note",note));
        allowance.className="allowance";
        if (tightest && !provider._pending) {
          const remaining=Math.min(100,Math.max(0,tightest.remainingPercent ?? 100-tightest.usedPercent));

          const gauge=node("div",`gauge ${worstWindowLevel(windows)}`);
         gauge.style.setProperty("--remaining",remaining);
          gauge.setAttribute("role","meter"); gauge.setAttribute("aria-label",
        `${provider.name} ${tightest.label || "usage"} remaining`);

          gauge.setAttribute("aria-valuemin","0"); gauge.setAttribute("aria-valuemax",
        "100"); gauge.setAttribute("aria-valuenow",remaining); gauge.setAttribute("aria-valuetext",
        `${remaining}% remaining`);
          allowance.append(gauge);
        }
        allowance.append(allowanceText);
        const reset = node("div","reset-cell");
        reset.append(node("div","",resets[0] ? resetTime(resets[0].resetAt) : "Reset not reported"),
        node("div","reading-note",resets[0]?.label || ""));
        if (resets[0]) reset.title = new Date(resets[0].resetAt).toLocaleString();

        const spend = node("div"); spend.append(node("div","reading",
        provider.cost?.last30DaysUSD == null ? "—" : dollars(provider.cost.last30DaysUSD)),
        node("div","reading-note","Last 30 days · USD" +
          (provider.cost?.last30DaysIncompleteRequestCount > 0 ? " · Incomplete" : "")));

        summary.append(name,allowance,reset,spend); row.append(summary);

        if (windows.length) {
          const overview=node("div","window-overview");
          for (const window of windows) {
            const item=node("div","window-summary");
            const remaining=window.remainingPercent ?? Math.max(0,
        100-window.usedPercent);
            item.append(node("div","",`${window.label || "Usage"} · ${percent(remaining)} remaining`));

            const meter=node("meter"); meter.min=0; meter.max=100;
         meter.value=Math.min(100,Math.max(0,remaining));
            meter.setAttribute("aria-label",`${provider.name} ${window.label || "usage"} remaining`);

            item.append(meter,node("div","reading-note",resetTime(window.resetAt) || "Reset not reported"));

            overview.append(item);
          }
          row.append(overview);
        }
        if (provider.error) {
          row.append(node("p","recovery",provider.error.message || "Provider data unavailable."));

          if (provider.id === "claude") row.append(node("p","",
            "Reconnect Claude in CodexBar Settings → Providers, then refresh this dashboard. " +
            "Other providers remain available."));

        }
        if (provider.accountsError) row.append(node("p","recovery",
        provider.accountsError));
        const actions = node("div","row-actions");
        function button(label,key,action) { const b=node("button",
        "",label); b.type="button"; b.dataset.focus=`${provider.id}-${key}`;
         b.addEventListener("click",action); actions.append(b); return b;
         }
        const pin = button(personal.pins.includes(provider.id)?"Pinned":"Pin provider",
        "pin",()=>{
          personal.pins = personal.pins.includes(provider.id)
            ? personal.pins.filter(id=>id!==provider.id) : [...personal.pins,
        provider.id];
          pin.textContent=personal.pins.includes(provider.id)?"Pinned":"Pin provider";

          pin.setAttribute("aria-pressed",String(personal.pins.includes(provider.id)));
         savePersonal(); arrange();
         announcement.textContent=`${provider.name} ${personal.pins.includes(provider.id)?"pinned":"unpinned"}`;

        }); pin.setAttribute("aria-pressed",String(personal.pins.includes(provider.id)));

        for (const [label,delta] of [["Move up",-1],["Move down",1]]) button(label,
        label,()=>{
          const ordered=orderedProviders(providers); const i=ordered.findIndex(p=>p.id===provider.id);
         const next=ordered[i+delta];
          if (!next || personal.pins.includes(next.id)!==personal.pins.includes(provider.id)) {
            announcement.textContent="Already at the edge of this pinned group.";
         return; }
          [ordered[i],ordered[i+delta]]=[ordered[i+delta],ordered[i]];
         personal.order=ordered.map(p=>p.id); savePersonal(); arrange();
         announcement.textContent=`${provider.name} moved ${delta<0?"up":"down"}`;

        });
        const detail = node("div","provider-detail"); detail.hidden=personal.expanded!==provider.id;

        const toggle = button(detail.hidden?"Show details":"Hide details",
        "details",()=>{
          personal.expanded=detail.hidden?provider.id:null; savePersonal();
         renderPersonalDashboard(snapshot);
        }); toggle.setAttribute("aria-expanded",String(!detail.hidden));
        reset.append(toggle);

        if (!(provider.accounts || []).length) detail.append(renderProvider({...provider,
        error:null,accountsError:null}));
        else { const costs=node("div","card"); appendCostSummary(costs,
        provider); if (costs.childElementCount) detail.append(costs);
         }
        for (const account of provider.accounts || []) detail.append(renderAccountCard(provider,
        account));
        row.append(actions,detail); list.append(row);
      }
      if (!providers.length) list.append(node("p","empty","No providers are configured."));

      elements.providers.replaceChildren(intro,announcement,labels,
        list);
      if (focused) [...elements.providers.querySelectorAll("button")].find(b=>b.dataset.focus===focused)?.focus();

    }
    """#
}
