# FM1 Mac

Öppna `dist/FM1 Mac.app` för att spela M-VAVE V15. Appen använder fm1-live
från joakimeriksson/fm1-emu och kör firmware vid 100 MHz, som länken.
Tryck F1 i appen för tangentbordsinstruktioner. Anslutna MIDI-ingångar används
automatiskt; V15 lyssnar på MIDI-kanal 2. Stäng fönstret normalt för att spara
inställningar och ljud i `~/Library/Application Support/FM1 Mac/v15-flash.bin`.

Bygg om med `bash mac-app/build.sh`. V15-firmware hämtas med
`node tools/fetch_firmwares.mjs mvave-v15`. Emulatorn är MIT-licensierad;
firmware tillhör respektive upphovsrättsinnehavare.
