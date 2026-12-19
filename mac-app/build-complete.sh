#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
# A universal app: Intel and Apple chip (rustup's cargo has both targets; Homebrew's only the host).
# FM1_ARCHS="x86_64" (or "arm64") builds for one only.
archs="${FM1_ARCHS:-x86_64 arm64}"
export MACOSX_DEPLOYMENT_TARGET=11.0
cargo_bin="cargo"; [ -x "$HOME/.cargo/bin/cargo" ] && cargo_bin="$HOME/.cargo/bin/cargo"
build="${TMPDIR:-/tmp}/fm1-studio-build.$$"; mkdir -p "$build"; trap 'rm -rf "$build"' EXIT
live=() standalone=() controls=()
for a in $archs; do
    t=$([ "$a" = arm64 ] && echo aarch64-apple-darwin || echo x86_64-apple-darwin)
    "$cargo_bin" build --release -p fm1-live --target "$t"
    live+=("target/$t/release/fm1-live")
    swiftc -O -target "$a-apple-macos11.0" mac-app/Standalone.swift -o "$build/FM1-Complete-$a" -framework AppKit
    swiftc -O -target "$a-apple-macos11.0" -emit-library mac-app/WindowControls.swift -o "$build/WindowControls-$a.dylib" -framework AppKit
    standalone+=("$build/FM1-Complete-$a"); controls+=("$build/WindowControls-$a.dylib")
done
app="${FM1_BUILD_APP:-dist/FM1 Studio Complete.app}"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources/previews"
cp mac-app/Info.plist "$app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleName FM1 Studio Complete' "$app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleDisplayName FM1 Studio Complete' "$app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleIdentifier se.local.fm1complete' "$app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c 'Set :CFBundleExecutable FM1-Complete' "$app/Contents/Info.plist"
lipo -create "${standalone[@]}" -output "$app/Contents/MacOS/FM1-Complete"
lipo -create "${controls[@]}" -output "$app/Contents/Resources/WindowControls.dylib"
lipo -create "${live[@]}" -output "$app/Contents/Resources/fm1-live"
/usr/libexec/PlistBuddy -c 'Delete :LSMinimumSystemVersion' "$app/Contents/Info.plist" 2>/dev/null || true
/usr/libexec/PlistBuddy -c 'Add :LSMinimumSystemVersion string 11.0' "$app/Contents/Info.plist"
cp reference/firmwares/mvave-v15.fwsc LICENSE "$app/Contents/Resources/"
cp mac-app/FM1Studio.icns "$app/Contents/Resources/FM1Studio.icns"
cp mac-app/PI32V2-CC0-1.0.txt "$app/Contents/Resources/"
rm -rf "$app/Contents/Resources/third-party"
rsync -a --exclude .cache --exclude .gitignore mac-app/third-party/ "$app/Contents/Resources/third-party/"
# (other firmware is not bundled: the app downloads each package from its source when chosen)
rm -rf "$app/Contents/Resources/firmwares"
cp mac-app/library.json "$app/Contents/Resources/library.json"
cp web/shots/*.webp "$app/Contents/Resources/previews/"
for preview in web/shots/*.png; do
    if [ -f "$preview" ]; then cp "$preview" "$app/Contents/Resources/previews/"; fi
done
codesign --force --deep --sign - "$app"
echo "Built $app"
