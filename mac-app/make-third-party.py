#!/usr/bin/env python3
"""Build mac-app/third-party/: each library package's own licence file, fetched from its
GitHub repository (`gh api repos/OWNER/REPO/license`), M-VAVE's FM1 SDK notices, and
THIRD-PARTY-NOTICES.md, which lists every package with its author, licence, repository,
licence file and the SHA-256 of the bundled .fwsc.

Run from the repository root:  python3 mac-app/make-third-party.py
Needs `gh` signed in. Fetched licences are cached in mac-app/third-party/.cache/ (ignored).
A package whose repository or licence cannot be fetched stops the run: such a package
must not ship, since its licence terms and source cannot be shown.
"""
import base64
import concurrent.futures as cf
import hashlib
import json
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LIB = os.path.join(ROOT, "mac-app", "library.json")
FW = os.path.join(ROOT, "reference", "firmwares")
OUT = os.path.join(ROOT, "mac-app", "third-party")
CACHE = os.path.join(OUT, ".cache")
SDK_REPO = "m-vave/fm1_open"


def gh(path):
    r = subprocess.run(["gh", "api", path], capture_output=True, text=True)
    if r.returncode != 0:
        return None
    return json.loads(r.stdout)


def slug(repo):
    return "/".join(repo.split("/")[3:5])


def licence(item):
    dst = os.path.join(CACHE, item["id"] + ".json")
    if os.path.exists(dst):
        return json.load(open(dst))
    j = gh(f"repos/{slug(item['repo'])}/license")
    if j is None:
        return None
    res = {
        "path": j["path"],
        "spdx": (j.get("license") or {}).get("spdx_id"),
        "text": base64.b64decode(j["content"]).decode("utf-8", "replace"),
    }
    json.dump(res, open(dst, "w"))
    return res


def fwsc(item):
    p = os.path.join(FW, item["id"] + ".fwsc")
    if item["id"] == "mvave-v15" and not os.path.exists(p):
        p = os.path.join(FW, "mvave-v15.fwsc")
    return p


def main():
    items = json.load(open(LIB))
    os.makedirs(CACHE, exist_ok=True)
    os.makedirs(os.path.join(OUT, "licenses"), exist_ok=True)
    with cf.ThreadPoolExecutor(8) as ex:
        lics = list(ex.map(licence, items))
    missing = [i["id"] for i, l in zip(items, lics) if l is None]
    nofile = [i["id"] for i in items if not os.path.exists(fwsc(i))]
    if missing or nofile:
        sys.exit(f"no licence fetched: {missing}\nno .fwsc: {nofile}")

    # one file per distinct licence text, named by its SPDX id and a hash of the text
    names, rows = {}, []
    for item, lic in zip(items, lics):
        h = hashlib.sha256(lic["text"].encode()).hexdigest()[:10]
        name = names.setdefault(h, f"{(lic['spdx'] or 'other').lower()}-{h}.txt")
        rows.append((item, lic, name, hashlib.sha256(open(fwsc(item), "rb").read()).hexdigest()))
        with open(os.path.join(OUT, "licenses", name), "w") as f:
            f.write(lic["text"])
    keep = set(names.values())
    for f in os.listdir(os.path.join(OUT, "licenses")):
        if f not in keep:
            os.remove(os.path.join(OUT, "licenses", f))

    with open(os.path.join(OUT, "index.json"), "w") as f:
        json.dump({item["id"]: f"licenses/{name}" for item, _, name, _ in rows}, f, indent=1, sort_keys=True)
        f.write("\n")

    tp = gh(f"repos/{SDK_REPO}/contents/THIRD_PARTY.md")
    with open(os.path.join(OUT, "M-VAVE-FM1-SDK-THIRD_PARTY.md"), "w") as f:
        f.write(base64.b64decode(tp["content"]).decode("utf-8"))

    def cell(s):
        return str(s).replace("|", "\\|").replace("\n", " ")

    with open(os.path.join(OUT, "THIRD-PARTY-NOTICES.md"), "w") as f:
        f.write(f"""# Third-party firmware in FM1 Studio

FM1 Studio's firmware library lists {len(rows)} packages written by other people. Only M-VAVE's
V15 (Apache-2.0) ships inside the app; every other package is downloaded from its source (the
author's release, the FM-1 Firmware Hub or the fm1-firmware-collection build) when the user
chooses it, and is accepted only with the SHA-256 below. Each package keeps its own licence;
none of them is relicensed by FM1 Studio. The emulator itself is under the
MIT licence in `LICENSE`, and the pi32v2 instruction table under CC0-1.0 in `PI32V2-CC0-1.0.txt`.

For each package below: its author, the licence its catalogue entry names, its source
repository, the licence file copied verbatim from that repository (in `licenses/`), and the
SHA-256 of the `.fwsc` file the app accepts. The source code of each package is published
by its author at the repository listed.

Many packages are built with M-VAVE's FM1 binary SDK (`libfm1_engine.a`). Its terms, and the
notices for the components it includes, are in `M-VAVE-FM1-SDK-THIRD_PARTY.md`.

Each package is provided by its authors without warranty, as its licence states.

| Package | Author | Licence | Source | Download | Licence file | SHA-256 (.fwsc) |
|---|---|---|---|---|---|---|
""")
        for item, lic, name, sha in rows:
            f.write(f"| {cell(item['name'])} | {cell(item['author'])} | {cell(item['license'])} | "
                    f"{item['repo']} | {item['url']} | licenses/{name} | `{sha}` |\n")
    print(f"{len(rows)} packages, {len(keep)} distinct licence texts -> {OUT}")


if __name__ == "__main__":
    main()
