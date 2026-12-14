# fm1-emu against FM-1 hardware captures

13769 cases of 975 forms: 13321 cases agree; 965 forms agree on every case. Skipped: {'block/setup': 1377}.

| id | group | ok/n | what differs | first case |
|---|---|---|---|---|
| `li.sr_u32` | constants | 0/1 | error 1 | `pc = 29524528`: error: Unsupported |
| `bkpt` | control | 0/1 | error 1 | `bkpt`: error: Unsupported |
| `sevg` | control | 0/1 | error 1 | `sevg`: error: Unsupported |
| `sevl` | control | 0/2 | error 2 | `sevl`: error: Unsupported |
| `copex.ppi` | dsp | 0/364 | error 364 | `r1_r0 = copex(r5_r4) (0)`: error: Decode |
| `ld.w.npc` | memory | 1/17 | r 16 | `r5 = [npc + 0]`: r5: in 0x8c1c9dff hw 0xff96eaff emu 0x0 |
| `ld.w.npc.r` | memory | 0/12 | r 12 | `r3 = [npc + r12]`: r3: in 0x7fc00000 hw 0xff3aeaff emu 0x0 |
| `mov.r_sr` | moves | 69/100 | r 31 | `r1 = reti`: r1: in 0x40371c89 hw 0x1e01674 emu 0x0 |
| `push.srmask` | stack | 7/17 | mem 10 | `[--sp] = {pc, sp, ssp, usp, icfg, icfgs, icfgn, sspn, uspn, cnum, psr, sr4, rets, retx, rete, reti}`: mem: hw/emu {'0x1c220cc': (17368832, 0), '0x1c220d0': (29364604, 0), '0x1c220d4': (29363712, 0)} |
| `push.srmask.c` | stack | 6/16 | mem 10 | `[--sp] = {pc, sp, ssp, usp, icfg, icfgs, icfgn, sspn, uspn, cnum, psr, sr4, rets, retx, rete, reti} (c)`: mem: hw/emu {'0x1c220cc': (17368832, 0), '0x1c220d0': (29364604, 0), '0x1c220d4': (29363712, 0)} |
