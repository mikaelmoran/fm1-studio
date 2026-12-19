#!/usr/bin/env python3
"""Look for new versions of the library's packages, boot test them, and update mac-app/library.json.

FM1 Studio reads library.json from this repository's main branch at start, so once the result is
committed and pushed, the apps offer the new versions (marked ↻) and the new packages.

Sources, for a package's repository:
  - the FM-1 Firmware Hub's catalogue (https://thefirmwarehub.com/catalog.json): version, package, SHA-256;
  - the latest CI build in 2bbb/fm1-firmware-collection (catalog/builds.json and its releases).
A package keeps the kind of source it has (Hub or collection build); one downloaded from its
author's release or repository moves to the Hub when the Hub has a newer version, else stays.

Each new version is downloaded, its SHA-256 checked against the source's, and booted for 1.5 s
in target/release/fm1-live (as mac-app/check-library.py does); only one that boots is taken.

Run from the repository root:
  python3 mac-app/update-library.py            (update library.json and reference/firmwares/)
  python3 mac-app/update-library.py --dry-run  (only list what would change)
  python3 mac-app/update-library.py --only ID [--only ID ...]
Then: python3 mac-app/make-third-party.py, check the diff, commit and push.
"""
import argparse
import hashlib
import json
import os
import subprocess
import sys
import tempfile
import urllib.parse
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LIB = os.path.join(ROOT, "mac-app", "library.json")
FW = os.path.join(ROOT, "reference", "firmwares")
LIVE = os.path.join(ROOT, "target", "release", "fm1-live")
HUB = "https://thefirmwarehub.com/"
COLL = "2bbb/fm1-firmware-collection"
UA = {"User-Agent": "fm1-studio-library-update"}


def get(url, limit=8 << 20):
    with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=60) as r:
        data = r.read(limit + 1)
    if len(data) > limit:
        raise ValueError(f"{url}: larger than {limit >> 20} MB")
    return data


def gh(path, raw=False):
    cmd = ["gh", "api", "--paginate", path] + (["-H", "Accept: application/vnd.github.raw"] if raw else [])
    out = subprocess.run(cmd, capture_output=True, text=True, check=True).stdout
    if raw:
        return json.loads(out)
    # (--paginate prints one JSON array per page)
    dec, items, i = json.JSONDecoder(), [], 0
    while i < len(out):
        if out[i].isspace():
            i += 1
            continue
        part, i = dec.raw_decode(out, i)
        items += part
    return items


def slug(repo):
    return "/".join(repo.rstrip("/").split("/")[3:5]).lower()


def hub_candidates():
    """repository (lower case) -> Hub entries that have a package"""
    cat = json.loads(get(HUB + "catalog.json"))["firmwares"]
    out = {}
    for h in cat:
        if h.get("pkg") and h.get("sha256") and h.get("repo"):
            out.setdefault(h["repo"].lower(), []).append(h)
    return out


def collection_candidates():
    """repository (lower case) -> (url, sha256, commit) of its latest collection build"""
    builds = gh(f"repos/{COLL}/contents/catalog/builds.json", raw=True)
    assets = {}
    for rel in gh(f"repos/{COLL}/releases?per_page=100"):
        for a in rel.get("assets", []):
            if (a.get("digest") or "").startswith("sha256:"):
                assets.setdefault(a["name"], (a["browser_download_url"], a["digest"][7:]))
    out = {}
    for b in builds.values():
        if b.get("status") != "success" or not b.get("assets"):
            continue
        name = b["assets"][0]
        if name in assets:
            out[b["repo"].lower()] = (*assets[name], b["commit"])
    return out


def boots(data):
    with tempfile.NamedTemporaryFile(suffix=".fwsc", delete=False) as f:
        f.write(data)
    try:
        r = subprocess.run([LIVE, "--fwsc", f.name, "--mhz", "240", "--bench", "1500"],
                           capture_output=True, timeout=40)
        return r.returncode == 0
    except subprocess.TimeoutExpired:
        return False
    finally:
        os.unlink(f.name)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--only", action="append", default=[])
    args = ap.parse_args()
    if not os.path.exists(LIVE):
        sys.exit("build the engine first: cargo build --release -p fm1-live")

    lib = json.load(open(LIB))
    hub, coll = hub_candidates(), collection_candidates()
    changed, failed = [], []
    for e in lib:
        if e["id"] == "mvave-v15" or (args.only and e["id"] not in args.only):
            continue
        repo, url = slug(e["repo"]), e.get("url", "")
        hubs = hub.get(repo, [])
        h = next((x for x in hubs if x["id"] == e["id"]), hubs[0] if len(hubs) == 1 else None)
        c = coll.get(repo)
        if url.startswith(HUB) or (h and "2bbb/fm1-firmware-collection" not in url):
            cand = h and (urllib.parse.urljoin(HUB, h["pkg"]), h["sha256"], str(h.get("version") or e.get("version", "")))
        elif "2bbb/fm1-firmware-collection" in url:
            cand = c and (c[0], c[1], f"git {c[2][:7]}")
        else:
            cand = None
        if not cand or cand[1] == e["sha256"]:
            continue
        new_url, new_sha, version = cand
        line = f'{e["id"]}: {e.get("version", "")} -> {version}  ({new_url})'
        if args.dry_run:
            changed.append(line)
            continue
        try:
            data = get(new_url)
        except Exception as err:
            failed.append(f"{line}: {err}")
            continue
        if hashlib.sha256(data).hexdigest() != new_sha:
            failed.append(f"{line}: the download's SHA-256 is not the one the source lists")
            continue
        if not boots(data):
            failed.append(f"{line}: did not boot in the emulator")
            continue
        with open(os.path.join(FW, e["id"] + ".fwsc"), "wb") as f:
            f.write(data)
        e.update(url=new_url, sha256=new_sha, version=version)
        changed.append(line)

    if not args.dry_run and changed:
        with open(LIB, "w") as f:
            json.dump(lib, f, ensure_ascii=False, indent=2)
            f.write("\n")
    print(f"{len(changed)} {'would change' if args.dry_run else 'updated'}:")
    print("\n".join(changed))
    if failed:
        print(f"\n{len(failed)} not taken:")
        print("\n".join(failed))


if __name__ == "__main__":
    main()
