#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
cargo build --release -p fm1-live
app="${FM1_BUILD_APP:-dist/FM1 Studio Complete.app}"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources/firmwares" "$app/Contents/Resources/previews"
cp mac-app/Info.plist "$app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleName FM1 Studio Complete' "$app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleDisplayName FM1 Studio Complete' "$app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleIdentifier se.local.fm1complete' "$app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleExecutable FM1-Complete' "$app/Contents/Info.plist"
swiftc -O mac-app/Standalone.swift -o "$app/Contents/MacOS/FM1-Complete" -framework AppKit
swiftc -O -emit-library mac-app/WindowControls.swift -o "$app/Contents/Resources/WindowControls.dylib" -framework AppKit
cp target/release/fm1-live reference/firmwares/mvave-v15.fwsc LICENSE "$app/Contents/Resources/"
cp mac-app/FM1Studio.icns "$app/Contents/Resources/FM1Studio.icns"
cp mac-app/PI32V2-CC0-1.0.txt "$app/Contents/Resources/"
rm -rf "$app/Contents/Resources/third-party"
rsync -a --exclude .cache --exclude .gitignore mac-app/third-party/ "$app/Contents/Resources/third-party/"
rm -f "$app/Contents/Resources/firmwares/"*.fwsc
cp reference/firmwares/*.fwsc "$app/Contents/Resources/firmwares/"
cp mac-app/library.json "$app/Contents/Resources/library.json"
cp web/shots/*.webp "$app/Contents/Resources/previews/"
for preview in web/shots/*.png; do
    if [ -f "$preview" ]; then cp "$preview" "$app/Contents/Resources/previews/"; fi
done
codesign --force --deep --sign - "$app"
echo "Built $app"
