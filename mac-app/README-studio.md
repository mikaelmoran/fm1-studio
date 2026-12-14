# FM1 Studio

Öppna `dist/FM1 Studio.app`, välj firmware och tryck Starta FM-1. Biblioteket
innehåller 100 firmwarepaket. Uppgifter om skapare, licens och källor finns i
`mac-app/library.json`. Urvalet bygger på tillgänglighet, inte popularitetsdata.
Andra `.fwsc`-filer och DX7-banker i `.syx`-format kan väljas i startfönstret.
Byt firmware via startfönstret när synten är stängd. 240 MHz och 25 ms är
grundinställningen; öka ljudfördröjningen om ljudet hackar.
Noggrann timing är ett experimentellt alternativ som modellerar fler delar av
hårdvarans tidsåtgång, men är mycket långsammare och kan hacka. Snabb emulering
är rekommenderad för normalt spelande. Ingen av metoderna garanterar identiskt
ljud eller beteende med en fysisk FM-1.

Stäng syntfönstret normalt eller tryck Escape för att spara. Varje firmware
och vald DX7-bank har en egen sparfil under `~/Library/Application Support/FM1 Studio/`. Den
tidigare appens V15-sparfil kopieras vid första start om den finns; därefter
är de två apparnas sparfiler separata. Den senaste körningens logg ligger i
samma mapp. F3 spelar in WAV i `~/Music/fm1-emu/`. MIDI-ingångar används
automatiskt; V15 lyssnar på kanal 2.

Hämta biblioteket med `node mac-app/fetch-library.mjs` och bygg om med
`bash mac-app/build-studio.sh`. Bygget använder fm1-live från
joakimeriksson/fm1-emu, MIT-licens; firmwaren har egen licens.
