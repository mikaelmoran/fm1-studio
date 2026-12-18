// For each package in mac-app/library.json, find where it can be downloaded and check that the
// bytes there are the bundled ones (reference/firmwares/<id>.fwsc): writes `url` and `sha256`
// into library.json. The app downloads a package from `url` and accepts it only with that hash.
// Run from the repository root: node mac-app/resolve-sources.mjs
import { readFile, writeFile } from 'node:fs/promises';
import { createHash } from 'node:crypto';
import { fetchPackage } from '../web/fwsc.js';

const lib = JSON.parse(await readFile('mac-app/library.json', 'utf8'));
const web = JSON.parse(await readFile('web/firmwares.json', 'utf8')).firmwares;
const old = JSON.parse(await readFile('mac-app/library-700.json', 'utf8'));
const sha = (b) => createHash('sha256').update(b).digest('hex');
const fetchT = (url, o) => fetch(url, { ...o, signal: AbortSignal.timeout(30000) });
const bad = [];
async function resolve(e) {
  const local = sha(await readFile(e.id === 'mvave-v15' ? 'reference/firmwares/mvave-v15.fwsc' : `reference/firmwares/${e.id}.fwsc`));
  const cands = [web.find((w) => w.id === e.id), old.find((o) => o.id === e.id && o.package)].filter(Boolean);
  for (const c of cands) {
    try {
      const r = await fetchPackage(c, fetchT);
      if (sha(r.bytes) === local) { e.url = r.url; e.sha256 = local; return; }
      bad.push(`${e.id}: ${r.url} has other bytes`);
    } catch (err) { bad.push(`${e.id}: ${err.message}`); }
  }
  e.sha256 = local; delete e.url;
}
for (let i = 0; i < lib.length; i += 8) await Promise.all(lib.slice(i, i + 8).map(resolve));
await writeFile('mac-app/library.json', JSON.stringify(lib, null, 2) + '\n');
console.log(`${lib.filter((e) => e.url).length}/${lib.length} with a download that matches`);
console.log(bad.join('\n'));
