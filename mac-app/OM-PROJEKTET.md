# FM1 Studio

FM1 Studio är en lokal vidareutveckling av Joakim Erikssons `fm1-emu`, inte en
emulator skriven från noll. Motorn modellerar FM-1:ans processor och kringkretsar
och kör firmwarepaketen. Vår version har bland annat optimerad beräkning av
instruktionstider, en integrerad macOS-app och egna färgteman. Den ursprungliga
MIT-licensen och upphovsrättstexten finns i `LICENSE` och följer med appen.
Motorn innehåller även Joakim Erikssons förslag #242, commit `f5dc1d9`, för
effektivare exekvering av 64-bitars instruktionspar.
Fyra instruktionsord (`45 00` till `48 00`) avkodas som no-op, i enlighet
med hårdvaruprov som beskrivs i upstreams förslag #201. Övriga omtvistade
ord har inte ändrats utan motsvarande underlag.
Motorn innehåller också en försiktig anpassning av Joakim Erikssons förslag
[#194](https://github.com/joakimeriksson/fm1-emu/pull/194). Den kompletterar
den befintliga avkodaren med instruktioner från Julius Vitkauskas
[pi32v2-isa](https://github.com/jvitkauskas/pi32v2-isa); instruktionstabellen
är CC0-1.0 och licenstexten finns i `PI32V2-CC0-1.0.txt` och i appen. Osäkra
systemhändelser och returformer förblir ej implementerade i den nya vägen.

Vid jämförelse mot 13 769 inspelade instruktionsfall matchade den utökade
motorn 13 321 fall mot 6 584 före ändringen. Ytterligare 1 377 fall uteslöts
av jämförelseverktyget eftersom de kräver särskild uppsättning. Resultatet
är inte ett bevis för full hårdvarukompatibilitet: vissa avvikelser kan även
bero på vad jämförelseverktyget kan återskapa av hårdvarans tillstånd.
Senaste utökningarna rättar avkodningen för vektorinstruktioner, mättad
aritmetik och ett villkorligt hopp. Regressionstester använder inspelade
hårdvaruvärden. Instruktionen `copex` är fortfarande omodellerad eftersom
de inspelade försöken visar beroende av internt tillstånd som ännu inte är
känt; fel stoppas hellre än att ett påhittat resultat levereras.
I huvudjämförelsen saknas delar av koden runt NPC-relativa läsningar. Det
separata `tools/hw_npc_replay.py` återskapar kända kodord: 23 av 23 sådana
fall matchar, medan sex fall saknar tillräckligt underlag och utelämnas.
Testskriptet använder en rekonstruktionsmetod från pi32v2-isa (MIT-0); dess
licenstext finns i `tools/LICENSE-pi32v2-isa-MIT-0.txt`.
Den fristående appens utgång använder samma takt som den emulerade DAC:en:
24 MHz / 544 ≈ 44 117,65 stereoramar/s. Ljudet räknas om till ljudenhetens
frekvens; WAV-inspelningar anger närmaste heltal, 44 118 Hz. Det minskar en
liten hastighets- och tonhöjdsavvikelse jämfört med att anta exakt 44 100 Hz.
Detta stämmer med motorns klockmodell och är inte en ny fysisk mätning.
På Mac kontrolleras tangentbordet upp till 120 gånger per sekund, medan
panelen ritas om ungefär 60 gånger per sekund. Ny standard för appens
ljudbuffert är 12 ms; den kan höjas vid ljudhack och den automatiska
buffertanpassningen ökar också bufferten vid underruns. Detta är inte ett
mått på den totala svarstiden från tangenttryckning till högtalare.

Firmwarepaketen har sina respektive upphovsmän och licenser; uppgifter från
katalogen finns i `mac-app/library.json`.
Biblioteket listar 694 paket. Bara M-VAVE:s V15 följer med i appen; övriga hämtas från sin källa första gången du väljer dem (markerade med ↓) och sparas i `~/Library/Application Support/FM1 Studio/firmwares/`. Ett hämtat paket används bara om dess SHA-256 stämmer med katalogens, alltså den version som har startprovats. De senaste 500 hämtades från FM-1 Firmware
Hub och projektkällor via fm1-firmware-collection, deduplicerades och kördes
1,5 sekunder i emulatorn med tangenttryckningar. Kontrollresultat, paketets
källadress och SHA-256 finns i `mac-app/library-700-check.json` respektive
`mac-app/library.json`. Förhandsbilder märkta som startprov visar LCD:n från
det testade paketet. Ett genomfört startprov garanterar inte att varje funktion,
ljud eller MIDI-läge fungerar; vissa paket är spel eller verktyg.

## Kontroll vid fortsatt motorutveckling

Bygg med `cargo build --release -p fm1-live` och kör `cargo test --release
-p fm1-core -p fm1-soc` samt `cargo test -p fm1-live`. `mac-app/check-library.py`
gör korta startprov av biblioteksfirmware. `mac-app/check-strict-diff.py`
jämför ljuddata för fem firmware mellan Studio-appens referensmotor och den
lokalt byggda motorn i det noggrannare läget. Dessa tester visar inte att
emuleringen låter identiskt med fysisk hårdvara; det kräver separata mätningar.
