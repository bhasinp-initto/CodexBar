import Foundation

extension CLIServeWebUI {
    static func appAssetResponse(path: String) -> CLILocalHTTPResponse? {
        let body: Data
        let contentType: String
        switch path {
        case "/manifest.webmanifest":
            body = Data(self.appManifest.utf8)
            contentType = "application/manifest+json"
        case "/service-worker.js":
            body = Data(self.appWorker.utf8)
            contentType = "text/javascript; charset=utf-8"
        case "/app-icons/app-192.png", "/app-icons/app-512.png":
            let size = path.contains("192") ? 192 : 512
            guard let encoded = CLIServeAppIcons.base64BySize[size],
                  let decoded = Data(base64Encoded: encoded, options: .ignoreUnknownCharacters)
            else { return nil }
            body = decoded
            contentType = "image/png"
        default:
            return nil
        }
        return CLILocalHTTPResponse(
            status: .ok,
            body: body,
            contentType: contentType,
            extraHeaders: [("Cache-Control", "no-cache")])
    }

    static let appManifest = #"""
    {"id":"/","name":"CodexBar Dashboard","short_name":"CodexBar","start_url":"/","scope":"/",
     "display":"standalone","background_color":"#0d1318","theme_color":"#172127",
     "icons":[{"src":"/app-icons/app-192.png","sizes":"192x192","type":"image/png","purpose":"any"},
              {"src":"/app-icons/app-512.png","sizes":"512x512","type":"image/png","purpose":"any"}]}
    """#

    /// Deliberately excludes every data endpoint and every request containing credentials or query parameters.
    static let appWorker = #"""
    const shellCache = "codexbar-public-shell-v1";
    const publicPaths = ["/", "/manifest.webmanifest", "/app-icons/app-192.png", "/app-icons/app-512.png"];
    self.addEventListener("install", event => {
      event.waitUntil(caches.open(shellCache).then(cache => cache.addAll(
        publicPaths.map(path => new Request(path, {credentials:"omit", cache:"reload"}))
      )).then(() => self.skipWaiting()));
    });
    self.addEventListener("activate", event => {
      event.waitUntil(caches.keys().then(keys => Promise.all(keys
        .filter(key => key.startsWith("codexbar-public-shell-") && key !== shellCache)
        .map(key => caches.delete(key)))).then(() => self.clients.claim()));
    });
    self.addEventListener("fetch", event => {
      const request = event.request;
      const url = new URL(request.url);
      if (request.method !== "GET" || url.origin !== self.location.origin || url.search
          || request.headers.has("Authorization") || !publicPaths.includes(url.pathname)) return;
      event.respondWith(fetch(new Request(request, {credentials:"omit"})).then(async response => {
        if (response.ok && response.type === "basic") {
          try {
            const cache = await caches.open(shellCache);
            await cache.put(url.pathname, response.clone());
          } catch { /* A full or blocked cache must not break an online response. */ }
        }
        return response;
      }).catch(async () => {
        const cached = await caches.match(url.pathname, {cacheName:shellCache});
        return cached || Response.error();
      }));
    });
    """#

    static let appScript = #"""
    function initializeDashboardApp() {
      const toggle = document.getElementById("dashboard-menu-toggle");
      const panel = document.getElementById("dashboard-controls");
      function closeMenu(restoreFocus) {
        panel.hidden = true;
        toggle.setAttribute("aria-expanded", "false");
        if (restoreFocus) toggle.focus();
      }
      toggle.addEventListener("click", () => {
        if (!panel.hidden) { closeMenu(true); return; }
        panel.hidden = false;
        toggle.setAttribute("aria-expanded", "true");
        panel.querySelector("select, button")?.focus();
      });
      if (typeof window === "undefined") return;
      document.addEventListener("click", event => {
        if (!panel.hidden && !panel.contains(event.target) && !toggle.contains(event.target)) closeMenu(false);
      });
      document.addEventListener("keydown", event => {
        if (event.key === "Escape" && !panel.hidden) { event.preventDefault(); closeMenu(true); }
      });
      const installButton = node("button", "install-app", "Install app");
      installButton.type = "button";
      installButton.hidden = typeof navigator.install !== "function";
      const installStatus = node("p", "install-status");
      installStatus.setAttribute("role", "status");
      const help = node("p", "install-help",
        "In Chrome, use the address-bar install icon or the menu's Install page as app action. " +
        "Keep the local CodexBar server running for current usage.");
      panel.append(installButton, installStatus, help);
      let installPrompt;
      window.addEventListener("beforeinstallprompt", event => {
        event.preventDefault();
        installPrompt = event;
        installButton.hidden = false;
      });
      window.addEventListener("appinstalled", () => {
        installPrompt = undefined;
        installButton.hidden = true;
        installStatus.textContent = "App installed.";
      });
      installButton.addEventListener("click", async () => {
        if (installButton.getAttribute("aria-disabled") === "true") return;
        installButton.setAttribute("aria-disabled", "true");
        try {
          if (typeof navigator.install === "function") {
            await navigator.install();
            installButton.hidden = true;
            installStatus.textContent = "The app was installed or opened.";
          } else if (installPrompt) {
            const prompt = installPrompt;
            installPrompt = undefined;
            installButton.hidden = true;
            await prompt.prompt();
            const choice = await prompt.userChoice;
            installStatus.textContent = choice.outcome === "accepted"
              ? "Installation accepted. Follow the browser's confirmation." : "Installation canceled.";
          }
        } catch {
          installStatus.textContent = "Installation canceled or unavailable. Use Chrome's install action to retry.";
        } finally {
          installButton.removeAttribute("aria-disabled");
        }
      });
      if ("serviceWorker" in navigator && window.isSecureContext) {
        navigator.serviceWorker.register("/service-worker.js", {scope:"/", updateViaCache:"none"}).catch(() => {
          installStatus.textContent = "Offline app shell unavailable. The dashboard still works while connected.";
        });
      }
      window.addEventListener("offline", () => showError("Disconnected from the local CodexBar server."));
      window.addEventListener("online", () => {
        if (state.fillComplete) refresh(); else startProgressiveFill();
      });
    }
    initializeDashboardApp();
    """#
}
