#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
cargo build --release -p fm1-live
app="dist/FM1 Mac.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp mac-app/Info.plist "$app/Contents/Info.plist"
cp mac-app/launch.sh "$app/Contents/MacOS/FM1-Mac"
chmod +x "$app/Contents/MacOS/FM1-Mac"
cp target/release/fm1-live reference/firmwares/mvave-v15.fwsc LICENSE "$app/Contents/Resources/"
cp mac-app/FM1Studio.icns "$app/Contents/Resources/FM1Studio.icns"
codesign --force --deep --sign - "$app"
echo "Built $app"
