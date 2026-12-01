# Personal dashboard

`codexbar serve` is a quick-glance operating surface for comparing provider capacity.
The current visual direction follows the owner's instrument-panel references: small
provider headers, clear ring measurements, restrained provider accents, and readable
window labels and reset times. There is no introduction, decorative device frame,
carousel, or unrelated machine telemetry.

Every reported non-idle usage window has a ring explicitly labeled **remaining**.
Its percentage, provider window name, and reset sit together. The most consumed
window is labeled **Closest limit**. Unknown limits never get a ring; dollar balances
remain dollar values because no percentage denominator is implied. OpenRouter shows
USD credit and separately reported 30-day spend. Account details and histories remain
inside the upstream detail renderer. Provider errors retain other providers' panels.

The native **Layout** selector offers Auto, Portrait, and Landscape. Auto uses two
columns when the viewport is landscape and at least 760px wide; otherwise it stacks.
Portrait always stacks providers in reading order. Landscape uses two columns when
space permits and safely falls back to one below 760px. Container queries scale gauges
by panel width, so three reported windows remain legible without horizontal scrolling.
Layout, pins, order, and expanded provider remain local browser preferences. Layout
changes preserve the actual DOM, focus, reading order, and open details.

Light mode uses a neutral pale canvas and white panels. Dark mode uses near-black
canvas and subdued blue-gray panels. Codex uses teal, Claude terracotta, Grok slate
(or near-white in dark mode), and OpenRouter blue. Warning copy is amber or red;
color is never the only limit signal. Native buttons and selects retain visible focus.
Arrange controls stay out of the normal glance view.

Phonebox's orientation modes and top-to-bottom reading order informed the interaction;
no Phonebox source code or assets are embedded in this project.

The top bar owns Layout, Theme, and Arrange beside the brand. On narrow windows it
wraps those controls into one compact line beneath the brand and update status.
The controls are initialized once before authentication or snapshot loading and remain
stable during refreshes. Theme offers Auto, Light, and Dark. Explicit overrides apply
before paint, include native controls and detail surfaces, persist in local storage,
and synchronize across tabs. Auto removes the override and follows OS changes through
CSS; blocked storage still permits an in-session choice.

The top bar now keeps only brand, update/auth status, and a compact Dashboard menu
button visible. The menu contains the existing native selectors and arrangement
control, plus browser installation controls when supported. It is a nonmodal disclosure:
Escape closes it and returns focus; outside clicks close it without stealing focus.
It stays within a 320px window and uses the same light/dark surfaces and focus styles.
The installed app uses the real CodexBar application icon. Its offline shell contains
no provider data; disconnected messaging distinguishes stale local snapshots from
current usage and explains that the local server must be running.
