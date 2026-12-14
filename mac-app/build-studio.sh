#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
cargo build --release -p fm1-live
app="dist/FM1 Studio.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp mac-app/Info.plist "$app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleName FM1 Studio' "$app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleDisplayName FM1 Studio' "$app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleIdentifier se.local.fm1studio' "$app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleExecutable FM1-Studio' "$app/Contents/Info.plist"
swiftc -O mac-app/Studio.swift -o "$app/Contents/MacOS/FM1-Studio" -framework AppKit
cp target/release/fm1-live reference/firmwares/mvave-v15.fwsc LICENSE "$app/Contents/Resources/"
cp mac-app/FM1Studio.icns "$app/Contents/Resources/FM1Studio.icns"
mkdir -p "$app/Contents/Resources/firmwares"
cp reference/firmwares/*.fwsc "$app/Contents/Resources/firmwares/"
cp mac-app/library.json "$app/Contents/Resources/library.json"
codesign --force --deep --sign - "$app"
echo "Built $app"
