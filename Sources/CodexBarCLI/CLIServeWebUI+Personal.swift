import Foundation

/// Fork presentation only; transport, authentication and provider detail rendering remain upstream-owned.
extension CLIServeWebUI {
    static let personalHead = #"""
    <script data-dashboard-theme>
      try {
        const theme = localStorage.getItem("codexbar.dashboard.theme");
        if (theme === "light" || theme === "dark") {
          document.documentElement.setAttribute("data-theme", theme);
          document.getElementById("dashboard-color-scheme").setAttribute("content", theme);
        }
      } catch {}
    </script>
    """#

    static let personalStyle = #"""
    :root {
      color-scheme:light dark;
      --page:#eff2f2; --surface:#ffffff; --surface-muted:#f5f7f7; --text:#1c292e;
      --muted:#58686e; --line:#d2dada; --gauge-track:#e3e9e9; --warning:#995000; --critical:#b12525;
      --ok:#18764c; --unknown:#64737a; --shadow:0 10px 30px rgb(27 35 30 / 8%);
    }
    :root[data-theme=light] { color-scheme:light; }
    :root[data-theme=dark] {
      color-scheme:dark;
      --page:#0d1318; --surface:#172127; --surface-muted:#121b21; --text:#edf3f3;
      --muted:#a3b4bc; --line:#34434b; --gauge-track:#303e46; --warning:#f3b760; --critical:#ff8f8f;
      --ok:#67ce9b; --unknown:#a3b4bc; --shadow:0 14px 38px rgb(0 0 0 / 24%);
    }
    @media(prefers-color-scheme:dark) {
      :root:not([data-theme=light]) {
      --page:#0d1318; --surface:#172127; --surface-muted:#121b21; --text:#edf3f3;
      --muted:#a3b4bc; --line:#34434b; --gauge-track:#303e46; --warning:#f3b760; --critical:#ff8f8f;
      --ok:#67ce9b; --unknown:#a3b4bc; --shadow:0 14px 38px rgb(0 0 0 / 24%);
      }
    }
    body { background:var(--page); min-height:100dvh; }
    .shell { width:min(1440px,100%); padding:12px 18px; }
    .brand h1 { font-size:20px; font-weight:600; letter-spacing:-.02em; }
    .mark,.display-preferences { display:none; }
    .topbar { min-height:36px; margin-bottom:10px; gap:16px; flex-wrap:wrap; justify-content:start; }
    .topbar > .meta { margin-left:auto; }
    .dashboard-menu { position:relative; }
    #dashboard-menu-toggle { display:grid; place-items:center; min-height:36px; width:40px; padding:6px; }
    .personal-toolbar {
      position:absolute; right:0; top:calc(100% + 8px); z-index:20;
      display:flex; flex-direction:column; align-items:stretch; gap:12px; padding:16px;
      width:min(292px,calc(100vw - 32px)); border:1px solid var(--line); border-radius:10px;
      background:var(--surface); box-shadow:var(--shadow);
    }
    .personal-toolbar[hidden],.personal-toolbar [hidden] { display:none!important; }
    .personal-toolbar .layout-control { justify-content:space-between; }
    .install-help,.install-status { margin:0; color:var(--muted); font-size:12px; }
    .install-status:empty { display:none; }
    .layout-control { display:flex; align-items:center; gap:8px; color:var(--muted); font-size:12px; }
    .personal-toolbar select,.personal-toolbar button { min-height:36px; padding:6px 8px; }
    button,select { border-radius:6px; }
    button:hover { transform:translateY(-1px); }
    button:active { transform:translateY(1px); }
    :focus-visible { outline:3px solid #208caa; outline-offset:3px; }
    .comparison-list { display:grid; grid-template-columns:minmax(0,1fr); gap:12px; align-items:stretch; }
    #providers[data-layout=landscape] .comparison-list {
      grid-template-columns:minmax(0,1fr);
    }
    @media(min-width:760px) {
      #providers[data-layout=landscape] .comparison-list { grid-template-columns:repeat(2,minmax(0,1fr)); }
    }
    @media(min-width:760px) and (orientation:landscape) {
      #providers[data-layout=auto] .comparison-list {
        grid-template-columns:repeat(2,minmax(0,1fr));
      }
    }
    .provider-row {
      container-type:inline-size; display:flex; flex-direction:column; min-width:0;
      padding:16px; border:1px solid var(--line);
      border-radius:14px; background:var(--surface);
      --provider-accent:#218679; --accent:var(--provider-accent);
    }
    .provider-row[data-provider=claude] { --provider-accent:#d9825c; }
    .provider-row[data-provider=codex] { --provider-accent:#289e8e; }
    .provider-row[data-provider=grok] { --provider-accent:#6486a7; }
    .provider-row[data-provider=openrouter] { --provider-accent:#4785bb; }
    @media(prefers-color-scheme:dark) {
      :root:not([data-theme=light]) .provider-row[data-provider=grok] { --provider-accent:#e4ebf1; }
      :root:not([data-theme=light]) .provider-row[data-provider=codex] { --provider-accent:#56c8b4; }
      :root:not([data-theme=light]) .provider-row[data-provider=openrouter] { --provider-accent:#77b7e9; }
    }
    :root[data-theme=dark] .provider-row[data-provider=grok] { --provider-accent:#e4ebf1; }
    :root[data-theme=dark] .provider-row[data-provider=codex] { --provider-accent:#56c8b4; }
    :root[data-theme=dark] .provider-row[data-provider=openrouter] { --provider-accent:#77b7e9; }
    .provider-heading { min-height:40px; display:flex; justify-content:space-between; align-items:start; gap:12px; }
    .provider-heading h2 { display:flex; align-items:center; gap:8px; margin:0; font-size:17px; line-height:1.3; }
    .provider-heading .provider-icon { color:var(--provider-accent); flex:none; }
    .provider-plan { margin:4px 0 0 26px; color:var(--muted); font-size:12px; overflow-wrap:anywhere; }
    .row-updated { color:var(--muted); font-size:11px; text-align:right; max-width:130px; }
    .row-updated.stale { color:var(--warning); }
    .gauge-grid {
      display:grid; grid-template-columns:repeat(auto-fit,minmax(min(100%,100px),1fr));
      gap:16px 12px; margin:20px 0 16px;
    }
    .window-summary { min-width:0; text-align:center; }
    .gauge {
      display:grid; place-items:center; position:relative; isolation:isolate;
      width:min(100%,132px); aspect-ratio:1; margin:0 auto 10px; border-radius:50%;
      background:conic-gradient(var(--provider-accent) calc(var(--remaining)*1%),var(--gauge-track) 0);
    }
    .gauge::before { content:""; position:absolute; inset:8px; border-radius:50%; background:var(--surface);
      z-index:-1; }
    .gauge-value { font:600 30px ui-monospace,SFMono-Regular,Consolas,monospace; letter-spacing:-.04em; }
    .gauge-unit { display:block; font:11px -apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif; color:var(--muted); }
    .window-name { font-size:13px; font-weight:600; overflow-wrap:anywhere; }
    .window-reset { font-size:12px; color:var(--muted); margin-top:4px; }
    .window-warning { color:var(--muted); font-size:11px; margin-top:4px; }
    .window-warning.warning { color:var(--warning); }
    .window-warning.critical { color:var(--critical); }
    .balance-block { padding:22px 0; text-align:center; }
    .balance-value { font:600 38px ui-monospace,SFMono-Regular,Consolas,monospace; letter-spacing:-.04em; }
    .balance-label,.empty-allowance { color:var(--muted); font-size:13px; }
    .empty-allowance { margin:24px 0; }
    .provider-footer { margin-top:auto; display:flex; align-items:center; justify-content:space-between; gap:12px; }
    .spend-summary { font-size:12px; color:var(--muted); }
    .spend-summary strong { display:block; color:var(--text); font-size:15px; font-variant-numeric:tabular-nums; }
    .provider-footer button { min-height:36px; padding:6px 10px; white-space:nowrap; }
    .row-actions { display:none; gap:8px; flex-wrap:wrap; margin-top:12px; }
    .editing .row-actions { display:flex; }
    .row-actions button { min-height:36px; padding:6px 10px; }
    .row-actions button[aria-pressed=true] { background:var(--text); color:var(--page); }
    .provider-detail { margin-top:16px; display:grid;
      grid-template-columns:repeat(auto-fit,minmax(min(100%,240px),1fr));
    }
    .provider-detail[hidden] { display:none; }
    .provider-detail .card { box-shadow:none; border-radius:0; border:0; background:var(--page); }
    .recovery { color:var(--critical); margin:12px 0; overflow-wrap:anywhere; }
    .sr-only { position:absolute; width:1px; height:1px; overflow:hidden; clip-path:inset(50%); }
    @container(max-width:420px) {
      .gauge-grid { gap:12px 8px; margin:16px 0; }
      .gauge { width:min(100%,104px); }
      .gauge::before { inset:6px; }
      .gauge-value { font-size:25px; }
    }
    @media(max-width:650px) {
      .shell { padding:8px; }
      .topbar { align-items:center; flex-direction:row; }
      .meta { flex-wrap:wrap; font-size:11px; }
      .version { display:none; }
      .provider-row { padding:12px; }
      .comparison-list { gap:8px; }
      .personal-toolbar { gap:12px; }
      .layout-control { gap:8px; flex-direction:row; align-items:center; font-size:12px; }

      .topbar { gap:6px 8px; }
    }
    @media(prefers-reduced-motion:reduce) {
      *,*::before,*::after { transition:none!important; animation:none!important; }
    }
    """#

    static let personalScript = #"""
    const personalKey = "codexbar.dashboard.layout.v1";
    const personalLayouts = ["auto", "portrait", "landscape"];
    let personal = {pins:["codex","claude","grok","openrouter"], order:[], expanded:null, layout:"auto"};
    try {
      const saved = JSON.parse(localStorage.getItem(personalKey));
      if (saved && Array.isArray(saved.pins) && Array.isArray(saved.order)) personal = {...personal,...saved};
    } catch {}
    personal.layout = personalLayouts.includes(personal.layout) ? personal.layout : "auto";
    function savePersonal() {
      try { localStorage.setItem(personalKey, JSON.stringify(personal)); } catch {}
    }
    function setPersonalLayout(value) {
      personal.layout = personalLayouts.includes(value) ? value : "auto";
      elements.providers.setAttribute("data-layout", personal.layout);
      if (personalLayoutSelect) personalLayoutSelect.value = personal.layout;
      savePersonal();
    }
    const personalThemeKey = "codexbar.dashboard.theme";
    let personalThemeSelect;
    let personalLayoutSelect;
    function storedPersonalTheme() {
      try {
        const value = localStorage.getItem(personalThemeKey);
        return value === "light" || value === "dark" ? value : "auto";
      } catch { return "auto"; }
    }
    function applyPersonalTheme(value, persist = false) {
      const theme = value === "light" || value === "dark" ? value : "auto";
      document.documentElement.setAttribute("data-theme", theme);
      document.getElementById("dashboard-color-scheme").setAttribute("content",
        theme === "auto" ? "light dark" : theme);
      if (personalThemeSelect) personalThemeSelect.value = theme;
      if (persist) {
        try {
          if (theme === "auto") localStorage.removeItem(personalThemeKey);
          else localStorage.setItem(personalThemeKey, theme);
        } catch {}
      }
    }
    function personalThemeStorageChanged(event) {
      if (event.key === personalThemeKey || event.key === null) applyPersonalTheme(storedPersonalTheme());
    }
    function initializePersonalControls() {
      const controls = document.getElementById("dashboard-controls");
      if (controls.childElementCount) return;
      function selector(label, values, selected, change) {
        const wrapper = node("label", "layout-control");
        wrapper.append(node("span", "", label));
        const select = node("select");
        select.dataset.focus = label.toLowerCase();
        select.setAttribute("aria-label", `Dashboard ${label.toLowerCase()}`);
        for (const value of values) {
          const option = node("option", "", value[0].toUpperCase()+value.slice(1));
          option.value = value;
          select.append(option);
        }
        select.value = selected;
        select.addEventListener("change", () => change(select.value));
        wrapper.append(select);
        controls.append(wrapper);
        return select;
      }
      personalLayoutSelect = selector("Layout", personalLayouts, personal.layout, setPersonalLayout);
      personalThemeSelect = selector("Theme", ["auto", "light", "dark"], storedPersonalTheme(),
        value => applyPersonalTheme(value, true));
      const edit = node("button", "layout-edit", "Arrange");
      edit.type = "button";
      edit.setAttribute("aria-label", "Arrange providers");
      edit.setAttribute("aria-pressed", String(Boolean(personal.editing)));
      elements.providers.classList.toggle("editing", Boolean(personal.editing));
      edit.addEventListener("click", () => {
        personal.editing = !personal.editing;
        elements.providers.classList.toggle("editing", personal.editing);
        edit.setAttribute("aria-pressed", String(personal.editing));
      });
      controls.append(edit);
      applyPersonalTheme(storedPersonalTheme());
      if (typeof window !== "undefined") window.addEventListener("storage", personalThemeStorageChanged);
    }
    function orderedProviders(providers) {
      const index = id => personal.order.includes(id) ? personal.order.indexOf(id) : 10000;
      return [...providers].sort((a,b) => Number(personal.pins.includes(b.id))-Number(personal.pins.includes(a.id))
        || index(a.id)-index(b.id) || finiteNumber(a.display?.sortKey)-finiteNumber(b.display?.sortKey));
    }
    function personalGauge(provider, window, tightest) {
      const item = node("div", "window-summary");
      const remaining = window.remainingPercent ?? Math.max(0,100-window.usedPercent);
      const gauge = node("div", "gauge");
      gauge.style.setProperty("--remaining", Math.min(100,Math.max(0,remaining)));
      gauge.setAttribute("role", "meter");
      gauge.setAttribute("aria-label", `${provider.name} ${window.label || "usage"} remaining`);
      gauge.setAttribute("aria-valuemin", "0");
      gauge.setAttribute("aria-valuemax", "100");
      gauge.setAttribute("aria-valuenow", Math.min(100,Math.max(0,remaining)));
      gauge.setAttribute("aria-valuetext", `${percent(remaining)} remaining`);
      const value = node("div", "gauge-value", percent(remaining));
      value.append(node("span", "gauge-unit", "remaining"));
      gauge.append(value);
      const reset = node("div", "window-reset", resetTime(window.resetAt) || "Reset not reported");
      if (dateValue(window.resetAt) !== null) reset.title = new Date(window.resetAt).toLocaleString();
      item.append(gauge, node("div", "window-name", window.label || "Usage"), reset);
      if (window === tightest) {
        const level = worstWindowLevel([window]);
        item.append(node("div", `window-warning ${level}`, "Closest limit"));
      }
      return item;
    }
    function renderPersonalDashboard(snapshot) {
      elements.providers.removeAttribute("aria-live");
      elements.providers.setAttribute("data-layout", personal.layout);
      const focused = document.activeElement?.dataset.focus;
      const announcement = node("p", "sr-only");
      announcement.setAttribute("role", "status");
      const list = node("div", "comparison-list");
      const providers = orderedProviders(snapshot.providers || []);
      function arrange() {
        const active = document.activeElement;
        const rows = [...list.children];
        for (const provider of orderedProviders(providers)) {
          const row = rows.find(row => row.dataset.provider === provider.id);
          if (list.moveBefore) list.moveBefore(row, null); else list.append(row);
        }
        active?.focus();
      }
      for (const provider of providers) {
        const row = node("article", "provider-row");
        row.dataset.provider = provider.id;
        const heading = node("div", "provider-heading");
        const identity = node("div");
        const title = node("h2");
        title.append(providerGlyph(provider), node("span", "", provider.name || provider.id));
        identity.append(title);
        if (provider.identity?.plan) identity.append(node("div", "provider-plan", provider.identity.plan));
        const age = dateValue(provider.updatedAt);
        const stale = state.forceStale || (age !== null && Date.now()-age > (snapshot.staleAfterSeconds || 180)*1000);
        const updated = node("div", `row-updated${stale ? " stale" : ""}`,
          age === null ? "Update time unavailable" : `${stale ? "Stale · " : ""}${relativeTime(provider.updatedAt)}`);
        if (age !== null) updated.title = `Updated ${new Date(age).toLocaleString()}`;
        heading.append(identity, updated);
        row.append(heading);
        const windows = visibleWindows(provider.windows).filter(window =>
          typeof window.usedPercent === "number" && Number.isFinite(window.usedPercent));
        const tightest = [...windows].sort((a,b) => b.usedPercent-a.usedPercent)[0];
        if (provider._pending) {
          row.append(node("p", "empty-allowance", "Refreshing provider…"));
        } else if (windows.length) {
          const gauges = node("div", "gauge-grid");
          for (const window of windows) gauges.append(personalGauge(provider, window, tightest));
          row.append(gauges);
        } else if (!provider.credits || provider.credits.remaining == null) {
          row.append(node("p", "empty-allowance", "No reported limit · reset unavailable"));
        }
        if (provider.credits?.remaining != null && !provider._pending) {
          const credit = provider.credits;
          const isUSD = /^(usd|\$|dollars?)$/i.test(credit.unit || "");
          const balance = node("div", "balance-block");
          balance.append(node("div", "balance-value", isUSD ? dollars(credit.remaining) : amount(credit.remaining)),
            node("div", "balance-label", `Credit remaining · ${isUSD ? "USD" : credit.unit || "unit not reported"}`));
          // Selected-account credits must not be mistaken for a shared multi-account balance.
          if (!(provider.accounts || []).length) row.append(balance);
        }
        if (provider.error) {
          row.append(node("p", "recovery", provider.error.message || "Provider data unavailable."));
          if (windows.length) row.append(node("p", "recovery", "Allowances above are last known values."));
          if (provider.id === "claude") row.append(node("p", "",
            "Reconnect Claude in CodexBar Settings → Providers, then refresh this dashboard. " +
            "Other providers remain available."));
        }
        if (provider.accountsError) row.append(node("p", "recovery", provider.accountsError));
        const footer = node("div", "provider-footer");
        const spend = node("div", "spend-summary");
        spend.append(node("strong", "",
          provider.cost?.last30DaysUSD == null ? "—" : dollars(provider.cost.last30DaysUSD)),
          node("span", "", "Last 30 days · USD" +
            (provider.cost?.last30DaysIncompleteRequestCount > 0 ? " · Incomplete" : "")));
        footer.append(spend);
        const actions = node("div", "row-actions");
        function actionButton(label, key, action) {
          const button = node("button", "", label);
          button.type = "button";
          button.dataset.focus = `${provider.id}-${key}`;
          button.addEventListener("click", action);
          return button;
        }
        const pin = actionButton(personal.pins.includes(provider.id) ? "Pinned" : "Pin provider", "pin", () => {
          personal.pins = personal.pins.includes(provider.id)
            ? personal.pins.filter(id => id !== provider.id) : [...personal.pins, provider.id];
          pin.textContent = personal.pins.includes(provider.id) ? "Pinned" : "Pin provider";
          pin.setAttribute("aria-pressed", String(personal.pins.includes(provider.id)));
          savePersonal();
          arrange();
          announcement.textContent = `${provider.name} ${personal.pins.includes(provider.id) ? "pinned" : "unpinned"}`;
        });
        pin.setAttribute("aria-pressed", String(personal.pins.includes(provider.id)));
        actions.append(pin);
        for (const [label, delta] of [["Move up", -1], ["Move down", 1]]) {
          actions.append(actionButton(label, label, () => {
            const ordered = orderedProviders(providers);
            const index = ordered.findIndex(item => item.id === provider.id);
            const next = ordered[index+delta];
            if (!next || personal.pins.includes(next.id) !== personal.pins.includes(provider.id)) {
              announcement.textContent = "Already at the edge of this pinned group.";
              return;
            }
            [ordered[index], ordered[index+delta]] = [ordered[index+delta], ordered[index]];
            personal.order = ordered.map(item => item.id);
            savePersonal();
            arrange();
            announcement.textContent = `${provider.name} moved ${delta < 0 ? "up" : "down"}`;
          }));
        }
        const detail = node("div", "provider-detail");
        detail.hidden = personal.expanded !== provider.id;
        const toggle = actionButton(detail.hidden ? "Show details" : "Hide details", "details", () => {
          personal.expanded = detail.hidden ? provider.id : null;
          savePersonal();
          renderPersonalDashboard(snapshot);
        });
        toggle.setAttribute("aria-expanded", String(!detail.hidden));
        footer.append(toggle);
        if (!(provider.accounts || []).length) {
          detail.append(renderProvider({...provider,error:null,accountsError:null}));
        }
        else {
          const costs = node("div", "card");
          appendCostSummary(costs, provider);
          if (costs.childElementCount) detail.append(costs);
        }
        for (const account of provider.accounts || []) detail.append(renderAccountCard(provider, account));
        row.append(footer, actions, detail);
        list.append(row);
      }
      if (!providers.length) list.append(node("p", "empty", "No providers are configured."));
      elements.providers.replaceChildren(announcement, list);
      if (focused) [...elements.providers.querySelectorAll("button, select")]
        .find(control => control.dataset.focus === focused)?.focus();
    }
    initializePersonalControls();
    """#
}
