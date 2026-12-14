import { readFile, writeFile, mkdir, access } from 'node:fs/promises';
import { appFromPackage, fetchPackage } from '../web/fwsc.js';

const catalog = JSON.parse(await readFile('web/firmwares.json', 'utf8')).firmwares;
const preferred = ['mvave-v15', 'felucca', 'sloop', 'sid', 'x0x', 'melodee', 'scintilla'];
const target = 200;
const candidates = [...preferred.map(id => catalog.find(f => f.id === id)).filter(Boolean),
  ...catalog.filter(f => !preferred.includes(f.id) && !f.byo)];
await mkdir('reference/firmwares', {recursive: true});
const chosen = [];
async function get(f) {
  const path = `reference/firmwares/${f.id}.fwsc`;
  try {
    try { await access(path); appFromPackage(await readFile(path)); }
    catch {
      const result = await fetchPackage(f, (url, options) => fetch(url, {...options, signal: AbortSignal.timeout(18000)}));
      appFromPackage(result.bytes);
      await writeFile(path, result.bytes);
    }
    return {id: f.id, name: f.name, version: f.version || '', author: f.author || '', license: f.license || '', repo: f.repo || '', about: f.about || ''};
  } catch (e) { console.log(`${f.id}: ${e.message}`); return null; }
}
for (let i = 0; i < candidates.length && chosen.length < target; i += 8) {
  const batch = await Promise.all(candidates.slice(i, i + Math.min(8, target - chosen.length)).map(get));
  chosen.push(...batch.filter(Boolean));
  console.log(`Hämtade: ${chosen.length}/${target}`);
}
await writeFile('mac-app/library-200.json', JSON.stringify(chosen, null, 2) + '\n');
if (chosen.length < target) process.exitCode = 1;
