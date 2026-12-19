# FM1 Studio

FM1 Studio is a macOS app for playing M-VAVE FM-1 firmware on a Mac. It is a fork of
Joakim Eriksson's [fm1-emu](https://github.com/joakimeriksson/fm1-emu) (MIT) with a native
Mac window, a firmware library, MIDI file playback and a few changes to the engine. It is
not affiliated with M-VAVE or with the firmware authors.

## Install

1. Download `FM1-Studio-<version>.zip` from the [Releases](../../releases) page, unzip it
   and move **FM1 Studio** to Applications.
2. The app is not signed with an Apple developer account, so macOS warns the first time.
   Right-click the app and choose **Open**, or go to System Settings → Privacy & Security →
   **Open Anyway**.
3. The app is universal: it runs natively on Apple-chip Macs (M1 and later) and on Intel
   Macs, macOS 11 or later. Its tests run on an Apple-chip Mac on every push
   (`.github/workflows/studio-tests.yml`).

## What it does

- **One window:** the FM-1's front panel with a toolbar for firmware, the library, your own
  `.fwsc` files, a DX7 bank (`.syx`), clock speed, audio buffer, accuracy and colour theme.
  Changing firmware restarts the emulated synth in the same window; its flash is saved first.
- **Firmware library:** 694 community firmwares, searchable, with descriptions and preview
  images. Only M-VAVE's stock firmware V15 (Apache-2.0) ships inside the app. Every other
  package, marked **↓**, is downloaded from its source the first time you choose it (the
  author's release, the FM-1 Firmware Hub, or the
  [fm1-firmware-collection](https://github.com/2bbb/fm1-firmware-collection) build) and kept
  in `~/Library/Application Support/FM1 Studio/firmwares/`. A download is used only if its
  SHA-256 matches the library's, the version that was boot-tested in the emulator; if the
  source has changed, the app says so and keeps the firmware it was running.
- **Library updates:** at start the app fetches the library from this repository
  (`mac-app/library.json` on `main`), so new packages and new versions appear without a new
  app. A downloaded package with a newer version is marked **↻**; **Update** in the library
  downloads it (its flash save starts empty; the old version's save is kept). **FM1 Studio →
  Check for Library Updates…** checks by hand. In the library, **Downloaded only** filters the
  list and **Remove** deletes a download. Maintainers: `mac-app/update-library.py` finds new
  versions on the FM-1 Firmware Hub and in the collection's builds, boot tests them and
  updates `library.json`.
- **Licences in the app:** **Licence** and **Source** in the library show the selected
  package's licence file and repository; **Help → Third-Party Notices** and **Licence Files**
  open the full list and the licence texts.
- **Saves:** each firmware (and firmware + DX7 bank) has its own flash save in
  `~/Library/Application Support/FM1 Studio/`. Quit with ⌘Q or the close button so the flash
  is written.
- **MIDI:** MIDI keyboards play the synth. **Play MIDI file** (⇧⌘M) shows a file's tracks and
  channels and suggests a channel mapping for the firmware before it plays.
- **Recording:** F3 records a WAV into `~/Music/fm1-emu/`.

Shortcuts: ⌘L library, ⌘O open firmware, ⌘B DX7 bank, ⇧⌘M play MIDI file, ⌘. stop MIDI.
The app's menus and dialogs are in English.

## Engine changes

- A pi32v2 instruction decoder based on Julius Vitkauskas'
  [pi32v2-isa](https://github.com/jvitkauskas/pi32v2-isa) table (CC0-1.0), a cautious
  adaptation of upstream proposal #194. Against 13,769 instruction cases recorded on a real
  FM-1, 13,324 agree (`tools/hw_replay.py`). The remaining differences are `copex`, whose
  semantics are unknown, `bkpt`, and state the replay harness cannot set up. This is not a
  proof of full hardware compatibility.
- `sevl`, `sevg` and `wfe` run as no-ops, as measured on hardware.
- Audio runs at the emulated DAC's rate, 24 MHz / 544 ≈ 44,117.65 frames/s, resampled to the
  output device.
- Upstream's releases are merged in; the current base is fm1-emu 0.6.0.

## Licences

The emulator is under the MIT licence (`LICENSE`, Joakim Eriksson and contributors); the
pi32v2 instruction table under CC0-1.0 (`mac-app/PI32V2-CC0-1.0.txt`). Each firmware keeps
its own licence (mostly GPL-3.0 and MPL-2.0, some MIT and Apache-2.0).
[`third-party/THIRD-PARTY-NOTICES.md`](third-party/THIRD-PARTY-NOTICES.md) lists every
package with its author, licence, source repository, download address and SHA-256, and
`third-party/licenses/` holds each package's licence file as published in its repository.
The app carries the same folder. M-VAVE's FM1 SDK notices are in
`third-party/M-VAVE-FM1-SDK-THIRD_PARTY.md`.

## Building

```sh
cargo build --release -p fm1-live
cargo test --release -p fm1-core -p fm1-soc && cargo test -p fm1-live
FM1_BUILD_APP="dist/FM1 Studio.app" bash mac-app/build-complete.sh
```

The app build is universal and uses rustup's cargo (`~/.cargo/bin`) with the
`aarch64-apple-darwin` and `x86_64-apple-darwin` targets; `FM1_ARCHS=x86_64` builds one only.

`mac-app/check-library.py` boot-tests the library packages in `reference/firmwares/`,
`mac-app/resolve-sources.mjs` finds each package's download address, and
`mac-app/make-third-party.py` regenerates the licence folder.
