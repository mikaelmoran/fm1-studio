#!/usr/bin/env python3
"""Replay NPC-relative loads using independently reconstructed hardware-runner code.

The runner exit-stub reconstruction follows Julius Vitkauskas' pi32v2-isa
`tools/hwtest/semantics/m2.py` (MIT-0). Cases whose code/data cannot be
reconstructed are skipped, not counted as successful.
"""
import argparse, json, pathlib, subprocess, collections
parser = argparse.ArgumentParser()
parser.add_argument('--isa', type=pathlib.Path, required=True)
args = parser.parse_args()
project = pathlib.Path(__file__).resolve().parent.parent
root = args.isa / 'hw'
subprocess.run(['cargo', 'build', '--release', '-q', '-p', 'fm1-soc', '--example', 'hw_replay'], cwd=project, check=True)
exe = str(project / 'target/release/examples/hw_replay')
def goto(addr):
    value=(((addr & ~0x7fff)+0x220-addr)//2)&0x3fffff
    return (0xeac0 | value>>16).to_bytes(2,'little')+(value&0xffff).to_bytes(2,'little')
lines=[]; expected=[]; unknown=0
for folder in ['fm1-2026-10-24','fm1-2026-10-24-v2','fm1-2026-10-24-v3','fm1-2026-10-24-v4','fm1-2026-10-24-v5','fm1-2026-11-14-bit12']:
 for f in (root/folder).glob('*.jsonl'):
  records=[json.loads(s) for s in f.read_text().splitlines() if s.strip()]
  if not any(r['id'] in ('ld.w.npc','ld.w.npc.r') and 'sp_in' in r for r in records):continue
  batches=collections.defaultdict(list)
  for r in records:batches[r['batch']].append(r)
  for rows in batches.values():
   code={}
   for r in rows:
    if 'stub' not in r: continue
    bs=bytes.fromhex(r['bytes']); tail=goto(r['stub']+len(bs))
    for k,v in enumerate(bs+tail):code[r['stub']+k]=v
    if r.get('tgt'):
     for k,v in enumerate(goto(r['tgt'])):code[r['tgt']+k]=v
   if not code: continue
   for a in range(min(code),max(code)+4):code.setdefault(a,0)
   for r in rows:
    if r['id'] not in ('ld.w.npc','ld.w.npc.r') or 'sp_in' not in r:continue
    ins=bytes.fromhex(r['bytes']); values=r['values']; npc=(r['stub']+7)&~3
    off=int.from_bytes(ins[2:6],'little',signed=True) if r['id']=='ld.w.npc' else r['in'][values['s']]
    addr=(npc+off)&0xffffffff
    if any((addr+i) not in code for i in range(4)) or addr%4:unknown+=1;continue
    word=int.from_bytes(bytes(code[addr+i] for i in range(4)),'little')
    line=[ins.hex(),f"{r['stub']:x}"]+[f'{v&0xffffffff:x}' for v in r['in']]+[f"{r['flags_in']&15:x}",f"{r['sp_in']:x}",f"{r['rets_in']:x}",f'{addr:x}','1',f'{word:x}']
    lines.append(' '.join(line));expected.append(r)
r=subprocess.run([exe],input='\n'.join(lines)+'\n',capture_output=True,text=True,check=True)
if len(r.stdout.splitlines()) != len(expected):
 raise SystemExit('The replay runner did not return one result per case')
fail=[]
for rec,entry in zip(expected,r.stdout.splitlines()):
 fields=entry.split(); actual=[int(v,16) for v in fields[1:17]] if fields[0]=='ok' else []
 if (not actual or actual != [x & 0xffffffff for x in rec['out']]
     or int(fields[17], 16) & 15 != rec['psr_out'] & 15
     or int(fields[18], 16) != rec['sp_out']
     or int(fields[19], 16) != rec['rets_out']
     or int(fields[20], 16) != rec['stub'] + len(bytes.fromhex(rec['bytes']))):
  fail.append((rec['id'],rec['text'],entry[:80]))
print(f'{len(expected)-len(fail)}/{len(expected)} NPC reads match with independently reconstructed code; {unknown} cases without reconstructible data skipped')
for f in fail:print(f)
if not expected or fail:raise SystemExit(1)
