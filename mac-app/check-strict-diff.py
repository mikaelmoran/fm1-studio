#!/usr/bin/env python3
"""Compare strict-mode audio before/after for several firmware packages."""
import hashlib
import os
import pathlib
import subprocess
import tempfile

root = pathlib.Path(__file__).resolve().parent.parent
old = root / 'dist/FM1 Studio.app/Contents/Resources/fm1-live'
new = root / 'target/release/fm1-live'
for name in ('mvave-v15', 'felucca', 'sloop', 'x0x', 'sid'):
    results = []
    for binary in (old, new):
        with tempfile.NamedTemporaryFile() as raw:
            env = dict(os.environ, FM1_STRICT='1', FM1_BENCH_WAV=raw.name,
                       FM1_BENCH_KEYS='2000:C4@100,2500:E4@100,3500:C4^,3500:E4^')
            result = subprocess.run([str(binary), '--fwsc', str(root / f'reference/firmwares/{name}.fwsc'), '--mhz', '240', '--bench', '4000'], cwd=root, env=env, capture_output=True, text=True, check=True, timeout=60)
            results.append((hashlib.sha256(pathlib.Path(raw.name).read_bytes()).hexdigest(), result.stdout))
    if results[0][0] != results[1][0]:
        raise SystemExit(f'{name}: AUDIO DIFFERS\n{results[0][1]}\n{results[1][1]}')
    print(name, 'audio identical', results[0][0][:12], flush=True)
