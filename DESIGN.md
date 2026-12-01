# Personal dashboard

The `codexbar serve` web surface is an operating tool for comparing provider allowances.
Its visual identity is a quiet ledger: a serif CodexBar wordmark, aligned comparison rows,
monospaced numerical measurements, and restrained amber/red consumption warnings.
Light mode uses a pale neutral page with white rows; dark mode uses blue-black surfaces.
The system follows the operating-system color preference. All assets remain local.

At full width, provider, tightest remaining allowance, next reset, and 30-day USD spend
share stable column edges. Provider details reuse upstream window, account, balance,
and history rendering. At narrow widths, remaining allowances and resets come first;
Arrange providers reveals pin/reorder controls and details retain spend and histories.
Controls use native buttons with visible focus. Reordering moves existing DOM nodes,
restores focus where necessary, and announces one result. Pin and order preferences
stay in this browser. No marketing animation or decorative imagery competes with data.

Provider errors and stale times are local to each row. A missing limit is unknown,
never unlimited. OpenRouter credit is explicitly USD; other credit units stay intact.

The final quick-glance revision removes the introduction and reduces the header.
Each known allowance has an accessible ring meter; all reported windows have labeled
linear meters in the full comparison. No daily, weekly, or monthly limit is invented.
Arrangement controls appear only on demand, and compact reset/detail controls share
one row. Dollar balances have no meter without a known denominator.
