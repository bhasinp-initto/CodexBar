#!/usr/bin/env python3
"""Serve the embedded dashboard against synthetic data only (no credentials or probes)."""
import base64
import datetime
import http.server
import json
import pathlib
import re
import urllib.parse

ROOT = pathlib.Path(__file__).resolve().parent.parent

def embedded():
    html = (ROOT / 'Sources/CodexBarCLI/CLIServeWebUI+HTML.swift').read_text().split('#"""', 1)[1].rsplit('"""#', 1)[0]
    personal = (ROOT / 'Sources/CodexBarCLI/CLIServeWebUI+Personal.swift').read_text()
    blocks = re.findall(r'#"""(.*?)"""#', personal, re.S)
    app = (ROOT / 'Sources/CodexBarCLI/CLIServeWebUI+App.swift').read_text()
    app_blocks = re.findall(r'#"""(.*?)"""#', app, re.S)
    return html.replace('__PERSONAL_HEAD__', blocks[0]).replace('__PERSONAL_STYLE__', blocks[1]).replace('__PERSONAL_SCRIPT__', blocks[2] + '\n' + app_blocks[2]).replace('__PROVIDER_ICON_URLS__', json.dumps({name: 'data:image/svg+xml;base64,' + base64.b64encode((ROOT / f'Sources/CodexBar/Resources/ProviderIcon-{name}.svg').read_bytes()).decode() for name in ['codex', 'claude', 'grok', 'openrouter']}))

def snapshot(scenario):
    now = datetime.datetime.now(datetime.timezone.utc)
    stamp = lambda hours: (now + datetime.timedelta(hours=hours)).isoformat()
    providers = []
    for i, (name, used) in enumerate([('Codex', 32), ('Claude', 88), ('Grok', 51), ('OpenRouter', 0)]):
        p = dict(id=name.lower(), name=name, enabled=True, updatedAt=stamp(-0.01), display=dict(sortKey=i),
                 windows=[dict(label='Session', usedPercent=used, remainingPercent=100-used, resetAt=stamp(2+i)),
                          dict(label='Weekly', usedPercent=max(0, used-12), remainingPercent=112-used, resetAt=stamp(36+i))],
                 cost=dict(last30DaysUSD=[42.20, 68.45, 12.10, 18.60][i]))
        if name == 'Grok': p['windows'] = [p['windows'][1]]
        if name == 'Claude':
            p['windows'].append(dict(label='Model quota', usedPercent=58, remainingPercent=42, resetAt=stamp(42)))
            p['identity'] = dict(plan='Synthetic plan')
        if name == 'OpenRouter':
            p['windows'] = []
            p['credits'] = dict(remaining=81.40, unit='USD')
        if scenario == 'expired' and name == 'Claude':
            p['error'] = dict(message='Claude login expired. Reconnect to refresh usage.')
            p['windows'] = []
        if scenario == 'stale': p['updatedAt'] = stamp(-2)
        if scenario == 'no-limit' and name == 'Grok': p['windows'] = []
        providers.append(p)
    return dict(schemaVersion=1, generatedAt=stamp(0), staleAfterSeconds=180,
                host=dict(codexBarVersion='synthetic', refreshIntervalSeconds=60), providers=providers)

class Handler(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        path = urllib.parse.urlparse(self.path)
        if path.path == '/':
            content = embedded().replace('        startProgressiveFill();', '        renderSnapshot(window.syntheticSnapshot);')
            scenario = urllib.parse.parse_qs(path.query).get('scenario', ['healthy'])[0]
            if scenario == 'auth': content = content.replace('renderSnapshot(window.syntheticSnapshot);', 'showTokenForm();')
            content = content.replace('<script>', '<script>window.syntheticSnapshot=' + json.dumps(snapshot(scenario)) + ';')
            body, kind = content.encode(), 'text/html'
        elif path.path in ('/manifest.webmanifest', '/service-worker.js'):
            app = (ROOT / 'Sources/CodexBarCLI/CLIServeWebUI+App.swift').read_text()
            blocks = re.findall(r'#"""(.*?)"""#', app, re.S)
            index = 0 if path.path == '/manifest.webmanifest' else 1
            body = blocks[index].encode()
            kind = 'application/manifest+json' if index == 0 else 'text/javascript'
        elif path.path in ('/app-icons/app-192.png', '/app-icons/app-512.png'):
            size = 192 if '192' in path.path else 512
            source = (ROOT / 'Sources/CodexBarCLI/CLIServeAppIcons.swift').read_text()
            encoded = re.search(rf'{size}: "([^"]+)"', source).group(1)
            body, kind = base64.b64decode(encoded), 'image/png'
        else:
            body, kind = b'[]', 'application/json'
        self.send_response(200)
        self.send_header('Content-Type', kind)
        self.end_headers()
        self.wfile.write(body)

if __name__ == '__main__':
    print('Synthetic dashboard: http://127.0.0.1:8329', flush=True)
    http.server.ThreadingHTTPServer(('127.0.0.1', 8329), Handler).serve_forever()
