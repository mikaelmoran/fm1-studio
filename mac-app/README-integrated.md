# FM1 Studio – gemensamt fönster

Öppna `dist/FM1 Studio Integrated.app`. Syntpanelen och verktygsraden med
firmwarebibliotek, egna `.fwsc`-filer, DX7-bank, klocka, ljudbuffert och
noggrannhet visas i samma fönster. Välj färg på panelen i verktygsraden;
den sparas mellan körningar och byts direkt utan omstart. Ljudbufferten
anpassas också medan synten körs. Ändringar av firmware, ljudbank eller
andra motorinställningar startar om den emulerade synten i samma fönster:
den gamla firmwaren sparar först sin flash, och fönster, ljudutgång och
MIDI-ingångar ligger kvar. Ett paket som inte går att ladda, eller ett för
SMK-37, startar i stället en ny emuleringsprocess som tidigare.
Panelen tonas mellan färger och in/ut vid laddning. Toningarna gäller bilden;
de utför ingen separat ljudfade.

Menyraden har samma val med kortkommandon: ⌘L bibliotek, ⌘O egen firmware,
⌘B DX7-bank, ⇧⌘M spela MIDI-fil, ⌘. stoppa MIDI, och färgerna under Visa.
⌘Q stänger fönstret på samma sätt som stängknappen, så att flashinnehållet
sparas innan appen avslutas.

Biblioteket listar 694 paket. Bara M-VAVE:s V15 följer med i appen; övriga hämtas från sin källa första gången du väljer dem (markerade med ↓) och sparas i `~/Library/Application Support/FM1 Studio/firmwares/`. Ett hämtat paket används bara om dess SHA-256 stämmer med katalogens, alltså den version som har startprovats. Paket med samma namn visas med skapare
och vid behov version i firmwarelistan. Välj Bibliotek för att söka, läsa
beskrivningar och se förhandsbilder. Egna paket väljs med Öppna. Alla paket
har separata sparfiler under `~/Library/Application Support/FM1 Studio/`,
som delas med den tidigare Studio-versionen. En vald DX7-bank får en egen
sparfil för kombinationen firmware/bank. Stäng appens fönster normalt så
att flashinnehållet sparas. F3 spelar in WAV i `~/Music/fm1-emu/`.

Med Spela MIDI väljer du en `.mid`- eller `.midi`-fil. Appen visar spår,
notkanaler och sitt förslag innan den spelar. För V15 skickar automatiken
melodikanaler till kanal 2 och utelämnar kanal 10 om det finns melodier.
För Rainbow och Felucca mappas kanaler till spår 1–4 med antagandet att
firmwarens MIDI-läge är CH1–4; en trumkanal placeras på spår 4, vars ljud
du själv kan behöva välja. Automatiska mappningar hoppar över programbyten.
För andra firmware behålls filens kanaler eftersom mottagarläget är okänt.
Du kan även välja originalkanalerna eller en bestämd mottagarkanal. Stoppa avbryter
uppspelningen och släpper filens kvarhållna toner. Format 0 och 1 med vanlig
musikalisk tidsindelning stöds, inklusive tempoändringar; format 2, SMPTE och
SysEx-meddelanden stöds inte. Resultatet beror på firmware och valt ljud.

Noggrann timing är experimentell och kan vara långsammare än realtid.
Bygg om med `FM1_BUILD_APP='dist/FM1 Studio Integrated.app' bash
mac-app/build-complete.sh`. Emulatorns kod är MIT-licensierad; de
enskilda firmwarepaketens upphov och licenser beskrivs i `library.json`.
