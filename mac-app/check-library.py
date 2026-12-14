#!/usr/bin/env python3
"""Boot each bundled package briefly; this does not certify its sound or features."""
import concurrent.futures
import json
import pathlib
import subprocess
import sys

root = pathlib.Path(__file__).resolve().parent.parent
candidate = root / ('mac-app/library-200.json' if '--new-only' in sys.argv else 'mac-app/library.json')
entries = json.loads(candidate.read_text())
if '--new-only' in sys.argv:
    previous = {x['id'] for x in json.loads((root / 'mac-app/library.json').read_text())}
    entries = [entry for entry in entries if entry['id'] not in previous]

def check(entry):
    cmd = [str(root / 'target/release/fm1-live'), '--fwsc', str(root / 'reference/firmwares' / (entry['id'] + '.fwsc')), '--mhz', '240', '--bench', '1500']
    try:
        result = subprocess.run(cmd, cwd=root, capture_output=True, text=True, timeout=35)
        return {'id': entry['id'], 'exit': result.returncode, 'output': (result.stdout + result.stderr)[-1000:]}
    except subprocess.TimeoutExpired:
        return {'id': entry['id'], 'exit': None, 'output': 'timeout after 35 s'}

with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
    results = list(pool.map(check, entries))
(root / ('mac-app/library-new-check.json' if '--new-only' in sys.argv else 'mac-app/library-check.json')).write_text(json.dumps(results, indent=2) + '\n')
failed = [r for r in results if r['exit'] != 0]
print(f"{len(results) - len(failed)}/{len(results)} completed; failed: {', '.join(r['id'] for r in failed) or 'none'}")
