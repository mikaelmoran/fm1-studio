#!/usr/bin/env python3
"""Compare compiled emulation audio with the installed reference engine."""
import hashlib
import os
import pathlib
import subprocess
import tempfile

root = pathlib.Path(__file__).resolve().parent.parent
reference = root / 'dist/FM1 Studio Integrated.app/Contents/Resources/fm1-live'
candidate = root / 'target/release/fm1-live'
for firmware in ('mvave-v15', 'felucca', 'sloop', 'x0x', 'sid'):
    hashes = []
    for binary in (reference, candidate):
        with tempfile.NamedTemporaryFile() as raw:
            env = dict(os.environ, FM1_BENCH_WAV=raw.name, FM1_BENCH_KEYS='2000:C4@100,2500:E4@100,3500:C4^,3500:E4^')
            env.pop('FM1_STRICT', None)
            subprocess.run([str(binary), '--fwsc', str(root / f'reference/firmwares/{firmware}.fwsc'), '--mhz', '240', '--bench', '4000'], cwd=root, env=env, capture_output=True, check=True, timeout=60)
            hashes.append(hashlib.sha256(pathlib.Path(raw.name).read_bytes()).hexdigest())
    if hashes[0] != hashes[1]:
        raise SystemExit(f'{firmware}: ljuddata skiljer sig {hashes}')
    print(firmware, 'ljuddata identiska', hashes[0][:12], flush=True)
