#!/usr/bin/env python3
"""Embed install icons from the repository's real application icon for the standalone CLI."""
import base64
import pathlib
import subprocess
import tempfile

root = pathlib.Path(__file__).resolve().parent.parent
with tempfile.TemporaryDirectory() as temp:
    source = pathlib.Path(temp) / 'source.png'
    subprocess.run(['sips', '-s', 'format', 'png', str(root / 'Icon.icns'), '--out', str(source)], check=True, capture_output=True)
    lines = ['// Generated from Icon.icns by Scripts/generate_serve_app_icons.py.',
             'enum CLIServeAppIcons {', '    static let base64BySize: [Int: String] = [']
    for size in (192, 512):
        target = pathlib.Path(temp) / f'{size}.png'
        subprocess.run(['sips', '-z', str(size), str(size), str(source), '--out', str(target)], check=True, capture_output=True)
        encoded = base64.b64encode(target.read_bytes()).decode()
        lines.append("        // swiftlint:disable:next line_length")
        lines.append(f'        {size}: "{encoded}",')
    lines.extend(['    ]', '}', ''])
    (root / 'Sources/CodexBarCLI/CLIServeAppIcons.swift').write_text('\n'.join(lines))
