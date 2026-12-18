# Third-party firmware in FM1 Studio

FM1 Studio bundles 696 firmware packages written by other people. Each package keeps
its own licence; none of them is relicensed by FM1 Studio. The emulator itself is under the
MIT licence in `LICENSE`, and the pi32v2 instruction table under CC0-1.0 in `PI32V2-CC0-1.0.txt`.

For each package below: its author, the licence its catalogue entry names, its source
repository, the licence file copied verbatim from that repository (in `licenses/`), and the
SHA-256 of the `.fwsc` file shipped in the app. The source code of each package is published
by its author at the repository listed.

Many packages are built with M-VAVE's FM1 binary SDK (`libfm1_engine.a`). Its terms, and the
notices for the components it includes, are in `M-VAVE-FM1-SDK-THIRD_PARTY.md`.

Each package is provided by its authors without warranty, as its licence states.

| Package | Author | Licence | Source | Licence file | SHA-256 (.fwsc) |
|---|---|---|---|---|---|
| M-VAVE stock firmware | M-VAVE | Apache-2.0 (M-VAVE's FM1 Open recovery image) | https://github.com/m-vave/fm1_open | licenses/noassertion-fe7344af68.txt | `db1642b2b6fa5c2cccb11ffd13878068bb28601678d3644049f99dc40e7edb8a` |
| Felucca | hugelton | GPL-3.0 | https://github.com/hugelton/Felucca | licenses/gpl-3.0-3972dc9744.txt | `fdc33af18a8af69a5c4a490afe94e116a5b486608ebb0a17ecb6e539ee3c4ebe` |
| SLOOP | isod89 | GPL-3.0 | https://github.com/isod89/sloop-fm1 | licenses/gpl-3.0-3972dc9744.txt | `b0446effb840740a3aa5c386ce004e79334e4f833d48d82a9eb5edbfde92ae67` |
| FM-1 SID | joakimeriksson | GPL-3.0 | https://github.com/joakimeriksson/fm1-sid | licenses/gpl-3.0-3972dc9744.txt | `30fbbeb839e34eb9cd06b543b9142cce3a937d6b0a221e9985412cebba324ed3` |
| X0X | charlesvestal | GPL-3.0 | https://github.com/charlesvestal/fm1-x0x | licenses/gpl-3.0-3972dc9744.txt | `6275d8989432eb12f966a9fe80282746c631455c4ee95407d1816e198e9b3fc1` |
| Melodee | keremimo | GPL-3.0 | https://github.com/keremimo/melodee | licenses/gpl-3.0-3972dc9744.txt | `8555dc54670a9e39b352e228cf5fb5ecc877fc2b702f19631f155dd85e58ba66` |
| Scintilla | Joakim Eriksson | GPL-3.0 | https://github.com/joakimeriksson/scintilla-fm1 | licenses/gpl-3.0-3972dc9744.txt | `43454d6763e3f1726a76d157ab962014f7d1a13c494aa194b3c159b671d32aa9` |
| Felucca [Salt] | ChanceTheMaker | GPL-3.0 | https://github.com/ChanceTheMaker/Felucca | licenses/gpl-3.0-3972dc9744.txt | `efb516a7131d12eb5c008ff9af5a380d07e82eb1040bd03990f28d1233417e28` |
| 386DX | seajaysec | GPL-3.0 | https://github.com/seajaysec/386-DX-FM1-KaraokeBot | licenses/gpl-3.0-3972dc9744.txt | `2ba90c24c0586c7519bc524113a9727e43fec60dd3314ddc245179833871e059` |
| AISLING | CU_STE | GPL-3.0 | https://github.com/stephencummins/fm1-aisling | licenses/gpl-3.0-3972dc9744.txt | `0227c321fe87011659d22ceff5760dd0eb965a90b6fd5658266818cc87143770` |
| AMB-1 | charlesvestal | MPL-2.0 | https://github.com/charlesvestal/fm1-amb | licenses/mpl-2.0-fab3dd6bda.txt | `a949a6a2a1ced8b3857d156ad0409a55e6ba53bbdd4094d0a38f2779364064f3` |
| Amenity | Presethead | GPL-3.0 | https://github.com/ejtb76/amenity | licenses/noassertion-beee68a8fd.txt | `698cdcf3748190c93d4420f9492eb74d705c90233d69dd2e241dcefc971cb62b` |
| April OS | beashoko | MIT (its repository, which holds the installer page; the firmware source is not published) | https://github.com/beashoko/april-os | licenses/mit-064eb4cd53.txt | `fde9df40daa9821f64b502c446eb6b472c8be17563308c9cf3ac2cd5e961312f` |
| Arctic Scream | p0larpatch | GPL-3.0 | https://github.com/PolarPatch/Arctic-scream-FM-1 | licenses/gpl-3.0-3972dc9744.txt | `6f7961c41ab62804e63b173682e22c7b0c265d9f6856682a1b0ff656a0e4fa65` |
| Arcturus S6 | Zeptosecond DSP | GPL-3.0 | https://github.com/zeptosecond-dsp/Arcturus-S6 | licenses/gpl-3.0-3972dc9744.txt | `18b829548a23da9ef85087f0cbc1181c4ca0610a25a7d9e393079504172faee3` |
| Argo | echoe | GPL-3.0 | https://github.com/echoe/argo_fm1 | licenses/gpl-3.0-3972dc9744.txt | `08eeb6a0ed015e48704c792014ba35a7506fd0b12afa3437653f77d3dcdf14b3` |
| ARTIHIVE | KHAV | GPL-3.0 | https://github.com/KHAVld/ARTIHIVE | licenses/gpl-3.0-3972dc9744.txt | `db6dfa0d4e36efdb253aeee06aa6baf7b2a2dd08a2e8a7a076f67cd85c06fd16` |
| ASS-ID | altessproduction | GPL-3.0 | https://github.com/altessproduction/ASS-ID_FM1 | licenses/gpl-3.0-3972dc9744.txt | `f869992c2d387301ffc1d099fffe733096ed134e10bbb8d59a642e52997a3ba4` |
| ATEK303 | Animatek | GPL-3.0 | https://github.com/animatek/FM1-Animatek | licenses/gpl-3.0-3972dc9744.txt | `f1c13ebe30cdf0e403cf7d0ec06b58d12c041321322c9d82f5b19339760bb23b` |
| Skiff Atlatl | LIkst4 | GPL-3.0 | https://github.com/LIkst4/skiff-atlatl | licenses/gpl-3.0-3972dc9744.txt | `8dad80fa607534900fa197105ba67a5da8ade7eeeb463f74ac33f87708343695` |
| B1 | Joppe Sikken (SikkenWorks) | GPL-3.0 | https://github.com/SikkenWorks/B1-Drawbar-Organ | licenses/gpl-3.0-3972dc9744.txt | `4efc8646d729844f78fa3f85093cdbc45250738e218526f3f06aa69ce81cac61` |
| B3 ORGAN | R-Jeb | GPL-3.0 | https://github.com/R-Jeb/setBfree-fm1 | licenses/gpl-3.0-3972dc9744.txt | `d9b1166adf3c551a1cfed5cf257db4411ff8d39a6befc361d0f8ff2143627fac` |
| BB1 | Ole Big Beat / TexasRADIO | GPL-3.0 | https://github.com/TexasRADIO/bb1-firmware | licenses/gpl-3.0-3972dc9744.txt | `a272334fd67c16a825f30bb68684ed4dce95dcf571b9607d0530736b1561d23e` |
| BEETLE | Joppe Sikken (SikkenWorks) | GPL-3.0 | https://github.com/SikkenWorks/BEETLE | licenses/gpl-3.0-3972dc9744.txt | `1c88c620b6d8763835597e085c3287b54dba9921d535efc764f4b4c5f3468538` |
| BEETLE BLUE | Joppe Sikken (SikkenWorks) | GPL-3.0 | https://github.com/SikkenWorks/BEETLE-BLUE | licenses/gpl-3.0-3972dc9744.txt | `78de3d0ddd47ffdf98795b4a75c033c33ad96c5c8431cb7e8225e98580f3455d` |
| Berlinan | Jiří Píša | GPL-2.0-or-later | https://github.com/jiripisa/fm1-berlinan | licenses/noassertion-501a69915d.txt | `660b2a0059ec1d002d59dd1fb1ff86f93510a6468ddd385073db22d59cf478d1` |
| Bigorna | Nuno Zimas | GPL-3.0 | https://github.com/nzimas/bigorna | licenses/gpl-3.0-3972dc9744.txt | `aaa7a424cb7ae6c8f1cd37b446bae80df1d9ef22caccaa78be905e2b591f5d3c` |
| Blop | Obsimo | GPL-3.0 | https://github.com/OSR-Experiment/OSR-1 | licenses/gpl-3.0-3972dc9744.txt | `c6caccf8654d03f518c4b1c79449736579a983f9960f7fd6d14a1c7b3b0e901c` |
| bocjuhn | ryuji kanagawa | GPL-3.0 | https://github.com/IanP06/bocjuhn | licenses/gpl-3.0-3972dc9744.txt | `91ef02e0e0f7868c94e2a781449e512fb34070309565533d7ccaeec413e0c09d` |
| Bubba Machine | Erbubar23 | GPL-3.0 | https://github.com/Erbubar23/bubba-machine | licenses/gpl-3.0-3972dc9744.txt | `e1f444059553b7a8e9ea6b916fed0ea3c7d5404a6e913a130f11b9d3d9624e7d` |
| Bunker Evolved | Kid Bunka | GPL-3.0 | https://github.com/kidbee85-beep/bunker-evolved | licenses/gpl-3.0-3972dc9744.txt | `db0b50d0ae9c3bfccee76e3b93de09fffa55389169278a0c5899dad9c79e6bb8` |
| Bytemania | lloyd (llozd) | GPL-3.0 | https://github.com/llozd/bytemania | licenses/gpl-3.0-3972dc9744.txt | `ba94dcb0fb9902fa29a8fa22b0818a7e80dc6ed334bfe9bb86d7c1242ca43925` |
| Caravel | BonszaiMusic | GPL-3.0 | https://github.com/bonszaimusic/caravel | licenses/gpl-3.0-3972dc9744.txt | `3659c24d2fca6b01faedaede0eaeadd132015ec6c35917ba0af8aabf09e2c6a1` |
| Carnac OS | OrbVorgis | GPL-3.0 | https://github.com/OwenKirby/carnac-os | licenses/gpl-3.0-230184f60b.txt | `6d81a8d1186fecc8c4e8be082c163f5cc3d2a3286b70f66e42b4b941e604f1b2` |
| Chipbox | Pasquale Barilla | GPL-3.0 | https://github.com/pbarilla/chipbox | licenses/gpl-3.0-3972dc9744.txt | `9221f8331d0c6e10fa1645579936211337b2f467310002048152e4fc54cc771b` |
| CHOPPAH | profikid | MPL-2.0 | https://github.com/profikid/fm1-break-choppah | licenses/mpl-2.0-fab3dd6bda.txt | `3cf26852f444832ae81d5231cee3c31c5579a4cd8227ffc8148e9c9e82dfd128` |
| ChoralRoot | Quixotic7 | GPL-3.0 | https://github.com/Quixotic7/ChoralRootFM1 | licenses/gpl-3.0-3972dc9744.txt | `8da570760712796eef54aa840f7acdaaf5fc5939bb8d46e8432efd1cd1ce0652` |
| fm1-chord | math0ne | GPL-3.0 | https://github.com/math0ne/fm1-chord | licenses/gpl-3.0-3972dc9744.txt | `e2d06d0bfd4cd93bb0913494496a526775cb4661a3f2973818c4dd696807d145` |
| CLATTER Pocket | allmyfriendsaresynths | GPL-3.0 | https://github.com/clickysteve/clatter-pocket | licenses/gpl-3.0-3972dc9744.txt | `4d661dae903801385adc99abe3387474b059210f1c49037cef3ef1cacb6f5956` |
| Clipper | isod89 | GPL-3.0 | https://github.com/isod89/clipper-fm1 | licenses/gpl-3.0-3972dc9744.txt | `b29d53498a7bc40eb6d8409270b15b53576a6d116c2839217ac6210bf96e752a` |
| COQUÍ | saulofilho | GPL-3.0 | https://github.com/saulofilho/coqui-fm1 | licenses/gpl-3.0-3972dc9744.txt | `9edbd1c8d66b3d9bc908924b33b9001c93625c406be3d4d64eac9efa9d45d238` |
| CoralFlower | FicusFicusov | GPL-3.0 | https://github.com/FicusFicusov/CoralFlower | licenses/gpl-3.0-3972dc9744.txt | `d87d6327e0f98000cfa740bab70487728de85d3d64fd96c3a65dfd6bbdf71bbd` |
| CORD | Chase DeAnda | GPL-3.0 | https://github.com/chasedeanda/cord-fm1 | licenses/gpl-3.0-3972dc9744.txt | `249d4d1802725b245bad395156360c0c8c42d261c89c83b98eee8d2f6a2a8643` |
| CS-1 | twochannels | GPL-3.0 | https://github.com/twochannels/CS-1 | licenses/gpl-3.0-3972dc9744.txt | `25179bef57f6136a36071647bbca6d6b82f718042d8ca6ccb5b13d1c9051110c` |
| CTL-1 | charlesvestal | MPL-2.0 | https://github.com/charlesvestal/fm1-ctl | licenses/mpl-2.0-fab3dd6bda.txt | `1ecf7e3c2af255c7f404fa6232e9a55cdbaaf3e60cc1c549e14ecd310f7d5104` |
| CULTBOX | beatcult | GPL-3.0 | https://github.com/beatcult/CULTBOX | licenses/gpl-3.0-3972dc9744.txt | `472dd790dd2169e6a764ae5be1bf9843b3a1599b45129ba7196d5ec99d17fae5` |
| Cut-A-Dor | Kid Bunka | GPL-3.0 | https://github.com/kidbee85-beep/cut-a-dor-release | licenses/gpl-3.0-3972dc9744.txt | `5d4be92061cc5bf1396d3ff599ac3a1ef9ec1261afe003b74e32f4298307f614` |
| DARK-1 | Polystellarflow | GPL-3.0 | https://github.com/sparky480v/Dark-1 | licenses/gpl-3.0-3972dc9744.txt | `8c036b8b27802e6cbc90e8dfbdafa1bbf64ac0308c73031029ee6324b8d154a7` |
| Daurade | delirioux | GPL-3.0 | https://github.com/delirioux/daurade | licenses/gpl-3.0-3972dc9744.txt | `11c4ce13a13e3ee6cd7f3bf0bf47373c1f79b447fe9a57bdb5e476520f295118` |
| DEEP FIELD | Kyle McCann | MPL-2.0 | https://github.com/WisestWizard/deepfield | licenses/mpl-2.0-3f3d9e0024.txt | `74b1112eaaf22ce95a294aec16d499be1456483766d8e0b6c0690d0b42fbb500` |
| Del Rio | Jess Del Rio | MPL-2.0 | https://github.com/jsopdebeeck/fm1-delrio | licenses/mpl-2.0-fab3dd6bda.txt | `3bcff066a91c221f79c335569c0330fd80f4da262a764e56a9d0a56d4a41aff2` |
| Demake | Sequencist | GPL-3.0 | https://github.com/InigoHernandez/demake-synth | licenses/gpl-3.0-3972dc9744.txt | `426b322abb001271eab63787463884395c73641be35830f6f3ac630bf0b3bd48` |
| Dinghy | zvenson | GPL-3.0 | https://github.com/zvenson/dinghy | licenses/gpl-3.0-3972dc9744.txt | `139da045ea20eb5e772e7da5242ae2efaa0dcd9b533ac169992f7795a77efb90` |
| DRIFT | FBNFRTG | GPL-3.0 | https://github.com/FBNFRTG/drift-fm1 | licenses/gpl-3.0-3972dc9744.txt | `df7b25c88964be5d3c70ef5f19b35a5c98c78bfce8761bc99e3c8f3a28f72d6e` |
| Drumlab | pbarilla | GPL-3.0 | https://github.com/pbarilla/drumlab | licenses/gpl-3.0-3972dc9744.txt | `5f560f3a24515e9093ee541ad86ef012fb42c7959a623cdc4e0367a689ddc5be` |
| DUB-1 | sbegueria | GPL-3.0 | https://github.com/sbegueria/fm1-dub | licenses/gpl-3.0-3972dc9744.txt | `19cc9649583192d0634467e18e28532078d4d7889231c9e842da7fb4ff869c0a` |
| DUELL | OSCILL/R | GPL-3.0 | https://github.com/oscillr/DUELL | licenses/gpl-3.0-3972dc9744.txt | `e6754a533cf970e01e0e7dad6297db48244f0bfdca1859d4b6cfd21a9e3adb38` |
| Dungeon Tracker | Bourbon Weather | GPL-3.0 | https://github.com/BourbonWX/Dungeon-Tracker | licenses/gpl-3.0-3972dc9744.txt | `ba6994ccb82327840c6e475da0fd5a30fb2a097d5fe852be216f0d1d0a353cae` |
| DX747 | Esben von Buchwald | GPL-3.0 + SDK exception | https://github.com/esbenvb/fm1-dx747 | licenses/noassertion-fe7344af68.txt | `91f9acd06e37cea10d2af519d74a50343507709f5edd69b635d7711b69520934` |
| ECHOFIELD | PhilipsKnobs | MIT | https://github.com/Philip-Bos/echofield-fm1 | licenses/mit-e2eda891db.txt | `d536bce30b1fd5726002497e17637f810373651c6e49157e17beac736498120e` |
| Elixir | Dan Majka | GPL-3.0 | https://github.com/dmajka/elixir | licenses/gpl-3.0-3972dc9744.txt | `0668cf321fad6ffa8c068fffe7da483ff17c00a229f522def48684a709a37573` |
| Evander's Music Box | Michail Tsakiroglou | GPL-3.0-or-later | https://github.com/MikeTsak/Evanders-Music-Box--FM-1-LARP-firmware | licenses/noassertion-1131ff0dbc.txt | `4316a6e114912952ed70e1b230b0fc199b353f1fa0bc5c8c04ebb4bcd4801b57` |
| ESTAMPIE | Drew Robinson | GPL-3.0 | https://github.com/ocean/estampie | licenses/gpl-3.0-3972dc9744.txt | `025663c65b269b845f2c59abf6e04fcdf42cdcc9e010abbe8c0a26cdaa2dcceb` |
| ETCH | SikkenWorks | GPL-3.0 | https://github.com/SikkenWorks/ETCH | licenses/gpl-3.0-3972dc9744.txt | `65bcb51012d81c9c8206c4843ce04b5c03177b8f09ed74313799ebec0798330f` |
| Fart Machine One | adamcharleswilsonmusic-code | GPL-3.0 | https://github.com/adamcharleswilsonmusic-code/Fart-Machine-One | licenses/gpl-3.0-3972dc9744.txt | `b9e380061ddc086d5c45cfa4d4e583249a9bfb45869e1fcd6fdaf5249c7ee7e2` |
| Felucca 8 Patterns | echoe | GPL-3.0 | https://github.com/echoe/Felucca_8_patterns | licenses/gpl-3.0-3972dc9744.txt | `08eeb6a0ed015e48704c792014ba35a7506fd0b12afa3437653f77d3dcdf14b3` |
| FiMba-1 | jadamsowers | GPL-3.0 | https://github.com/jadamsowers/fm1-fimba | licenses/gpl-3.0-3972dc9744.txt | `c77036f22fb85a0922310cd50f40c00edbef504cbceffc7506468843dbe4dc34` |
| FIZZ | Quixotic7 | MPL-2.0 | https://github.com/Quixotic7/FIZZ | licenses/mpl-2.0-fab3dd6bda.txt | `f695bf2256f948caa4782fdc0554df17bca83d4b61f23453a5414dec7c614da2` |
| Flyfish | delirioux | GPL-3.0 | https://github.com/delirioux/flyfish | licenses/gpl-3.0-3972dc9744.txt | `ba0908bce9dfa317e7364a8e6371b32f13d014d3c41562186d8476a8579b36db` |
| FM-106 | PatttF | GPL-3.0 | https://github.com/PatttF/fm-106 | licenses/gpl-3.0-e57f1c320b.txt | `f3a1229b4176de901191a6ce1da2985daa7de925bedda78bae20325e47190034` |
| fm1-amy | Dan Ellis | GPL-3.0 | https://github.com/dpwe/fm1-amy | licenses/gpl-3.0-3972dc9744.txt | `6aeeddcc5737c8d92192943ffc3d42b4b4cffbc0a7b50b3cf0b09826eb77162d` |
| fm1-dock | joakimeriksson | GPL-3.0 | https://github.com/joakimeriksson/fm1-dock | licenses/gpl-3.0-3972dc9744.txt | `3c3a6afd47af11de3b654bcb3a4a1bb2ed95159835da036e8f4f7c84c00616d1` |
| FM-1 Doom | zvenson | GPL-3.0 | https://github.com/zvenson/fm1doom | licenses/gpl-2.0-8177f97513.txt | `6e23e322d16923e8653b9ecc5e78d891c7a372f9f0fd786d0031f177f0e242c1` |
| FM1-GM | jartificer | GPL-3.0 | https://github.com/jartificer/fm1-gm | licenses/gpl-3.0-3972dc9744.txt | `42187d51166f2850005aa1235ca440f40e94ec41911f71e8e75d06ce8e45f75e` |
| FM1-TRAX | jartificer | GPL-3.0 | https://github.com/jartificer/fm1-trax | licenses/gpl-3.0-3972dc9744.txt | `86de2ecc0fbba397abae98cfa07315003ee6c5d8bafa99be6acdcc24d22e6478` |
| FMDj | DEADACTIVE | GPL-3.0 | https://github.com/DeadActive/FMDj | licenses/gpl-3.0-3972dc9744.txt | `857bd4fafca1fb78ac47386b5c02ab58acd8c72ca69ce341461f188c49b68342` |
| FMEL-1 | Antonio Altea | GPL-3.0 | https://github.com/AntonioAltea/fmel-1 | licenses/gpl-3.0-3972dc9744.txt | `7145b58e4ff071aff43df2178e7ed63ecd6c53dff145e2648a982c99a88d1d70` |
| FM-FAM | David Amo | MPL-2.0 | https://github.com/davidamomusic/fm-fam | licenses/mpl-2.0-fab3dd6bda.txt | `209aa47e147cefb1d59c7bae5cff205a89808faf9d85ba033bee6ecbc990bba9` |
| FMini-1 | Ruppert | GPL-3.0 | https://github.com/ruppert/fmini-1 | licenses/gpl-3.0-f891e12d75.txt | `625f315af1dcc78ee4251c1626a31b967667c4f396f1bcca454c570930979cf4` |
| FOMAJAM | konsumer | GPL-3.0 | https://github.com/konsumer/fomajam | licenses/gpl-3.0-3972dc9744.txt | `b18d747f4e005f392a4071a00847268fe244d5e4e7d8bd7a359c25bd9dc3ac88` |
| FoMni | charlesvestal | GPL-3.0 | https://github.com/charlesvestal/fm1-fomni | licenses/gpl-3.0-3972dc9744.txt | `f937b807da1cfe13d43bef86c2469fa45d6a88b2b3a7f4b6f5b9741bdb0351ab` |
| FRASIL | Styves Goupil | MPL-2.0 | https://github.com/styvesgoupil/frasil | licenses/mpl-2.0-fab3dd6bda.txt | `9d616e9bdf5c3589bfb19f4d038f766763fab913688a5a5e9293ec4fb3e477e9` |
| Frodhes | Leonardo Mirabal | GPL-3.0 | https://github.com/leonardoMirabal/frodhes | licenses/gpl-3.0-3972dc9744.txt | `9524a3cff24aae8bf2567e18c177f3c945c1849bdc8b538b4ac9414fae5d88f2` |
| FuMi-1 | cartesive | GPL-3.0 | https://github.com/cartesive/fumi-1 | licenses/gpl-3.0-3972dc9744.txt | `03979d6592791f3547e0a1992147434dfdcc0e6df3e9eee8dd6ca588dd21cac7` |
| Pocket GammaWave | ShadowTune (GammaWave Audio) | GPL-3.0 | https://github.com/fvalente/GammaWave-FM1 | licenses/gpl-3.0-3972dc9744.txt | `f8fae2b0191662713225608cd0191e60a18f0347748f60fad0f6327d6f81dc4b` |
| GATOR | ivanvoid | GPL-3.0 | https://github.com/npi3pak/fm1-gator | licenses/gpl-3.0-e57f1c320b.txt | `52bcd2428c098b373f237622a392424069219b83d87f7a5606ca91cf28430bfb` |
| GHOULBOX | jasonpersinger | GPL-3.0 | https://github.com/jasonpersinger/ghoulbox-fm1-dungeon-synth | licenses/gpl-3.0-3972dc9744.txt | `92630ae278d4a0b4233ff2512b62ad9b5dbe976a4c9083046222d9293a8df749` |
| Golana | Gadlele | GPL-3.0 | https://github.com/Gadlele/Golana | licenses/gpl-3.0-3972dc9744.txt | `49806d009e140d1e90a1396d0f8caf54870d9d633d3ade2718ec0461b9501745` |
| Golana DZ Edition | dzwerg | GPL-3.0 | https://github.com/dzwerg/Golana-DZ | licenses/gpl-3.0-3972dc9744.txt | `b93e2c911366037031e83c9a366158ca090aa2eb9c939889e9e5982dfc568ca7` |
| GR!MM | GRiMMBIENT | GPL-3.0 | https://github.com/GRiMMBIENT/grimm | licenses/gpl-3.0-3972dc9744.txt | `d85c0dd3d668f48157afad7b9a1eb2e49e376f931afd2349bebef9014eb1375d` |
| GuitChordi | Stoogs | GPL-3.0 | https://github.com/stoogs/guitchordi | licenses/gpl-3.0-3972dc9744.txt | `330396f043093bcdda65aacbd0098dd1fc1f253a17d5707db19ff5d971e05217` |
| Guru-600 | Marc Massé | GPL-3.0 | https://github.com/MarcGoudy/guru-600 | licenses/gpl-3.0-3972dc9744.txt | `359220b1c96b242e1c07e1eb77a80ee15a9afe018669aac34c473d8a4d545d40` |
| hawk-chua | plieuwski | GPL-3.0 | https://github.com/Plieuw/hawk-chua | licenses/gpl-3.0-3972dc9744.txt | `bcd5b641b8269e89795246502d31cfa5249d191ba70c9c4833115974fc345d4a` |
| HERA | Ben Badio | GPL-3.0 | https://github.com/benbadio/hera-fm1 | licenses/gpl-3.0-3972dc9744.txt | `dc0153ecba3daecfe289cb59124509117701311d15717db9a326d192928a9c45` |
| Hortator | DeadActive | GPL-3.0 | https://github.com/DeadActive/hortator | licenses/gpl-3.0-3972dc9744.txt | `ac81af292e035ee0c4b8b7ab3a78b942e4f03deee31ae213a2613c743cd9110f` |
| Hortator (Bluetooth) | DEADACTIVE | GPL-3.0 | https://github.com/deadactive/hortator | licenses/gpl-3.0-3972dc9744.txt | `3d5fc15367945576cc590dac20269b108658fd592200b9e4c3626f9b7c8aab61` |
| Hungry Travis | Trust This Mechanism | GPL-3.0 | https://github.com/adamcharleswilsonmusic-code/Hungry-Travis | licenses/gpl-3.0-3972dc9744.txt | `de460db393835644f013540ba5620396eb23c72e4373cdcbac889466bd7ef32c` |
| HYP-1 | RedtailWorks | GPL-3.0 | https://github.com/RustyPawz/fm1-HYP1 | licenses/gpl-3.0-3972dc9744.txt | `e141c1f6264033c73e99999e257269d844aa62b90b26bea2023edd8bde461b4b` |
| J6 | JackieAlacrity2373 | MPL-2.0 | https://github.com/JackieAlacrity2373/fm1-j6 | licenses/mpl-2.0-fab3dd6bda.txt | `0bf0a53e4213e070917650294acf92c8bf83f12b2539f78aee29de9330f3de8f` |
| Jam Playground | Bob Perry | GPL-3.0 | https://github.com/BunnyOrchard/jam-playground | licenses/gpl-3.0-3972dc9744.txt | `be3f972864fcc7a38b813991b18eac17bef3213441bac4db19dabd7a6fdb7214` |
| JAMTRACK | PhilipsKnobs | MIT | https://github.com/Philip-Bos/jamtrack-fm1 | licenses/mit-e2eda891db.txt | `4111f8e9b2019ba4bbc1d3137c490ffcd4261574ad7265992dc15ef0806e1902` |
| Jangada | zednaked | GPL-3.0 | https://github.com/zednaked/jangada | licenses/gpl-3.0-3972dc9744.txt | `c382e334057bd107294940e456e5c1140754917ba152a1958af3aa1696333588` |
| JIANT FM | juanjiant-bit | GPL-3.0 | https://github.com/juanjiant-bit/JIANT | licenses/gpl-3.0-3972dc9744.txt | `a806547e2f735a336faa1e8bd318e75629f6c19a287c48c3d5d794b75feb98f0` |
| KARMA | Ariel Muchnik | GPL-3.0 | https://github.com/eatyourgreensstudio-dotcom/karma-fm1 | licenses/gpl-3.0-3972dc9744.txt | `e9620b28b2d29f816036dbf40f824b9339da6b68ab0a0cead8c65135152c41e1` |
| KAWA | Omnipotard | GPL-3.0 | https://github.com/Guizmoh/Kawa-Tracker-Fm1 | licenses/gpl-3.0-3972dc9744.txt | `05bd45948f591159780c025d637aa04629501ceb93b4d00e86a56ad3cc6dc1b4` |
| keySTEP ONE | dzwerg | MPL-2.0 | https://github.com/dzwerg/keySTEP-ONE | licenses/mpl-2.0-fab3dd6bda.txt | `9de60f29818022dd72cd2c098b91c9d27427bd8898682cf0c30863fc5754569b` |
| Kitten Synths | Black Kitten Devices | GPL-3.0 | https://github.com/BlackKittenDevices/Kitten-Synths | licenses/gpl-3.0-3972dc9744.txt | `7a9c4c3416e763b4d845259afd1dd5de4bb59daae8a435f337e3ea22c37e252d` |
| Kitten Rack | Black Kitten Devices | GPL-3.0 | https://github.com/BlackKittenDevices/kitten-rack | licenses/gpl-3.0-3972dc9744.txt | `3ef77c39ec5d720d17b021fb936e73bef33dcb65560ae3e0e78e05eb5c1c261d` |
| KRIECHSTROM | Grigorii Bezborodov | GPL-3.0 | https://github.com/Xforsa/kriechstrom | licenses/gpl-3.0-3972dc9744.txt | `3f7e6e28951f50579e68293225b9151f2ce6e4c56562d5228a64d176b5a2f3e4` |
| Kris Jangle | w33tSnx | MPL-2.0 | https://github.com/doohinkus/kris-jangle | licenses/mpl-2.0-fab3dd6bda.txt | `8f67370a58b435781011ab7b2a6d114d99a479f7c83b5bdd43f98e54ec2f4fb1` |
| K-WASUB | Omnipotard (Guizmoh) | GPL-3.0 | https://github.com/Guizmoh/K-WASUB_Firmware_for_FM1 | licenses/gpl-3.0-3972dc9744.txt | `958e593287dc4d9bf12ebb3496907cf0e1502633097977e12826fe58367e1bd9` |
| LOAF BREAKER | FLEXOR | MPL-2.0 | https://github.com/FLEXOR-R/loaf-breaker | licenses/mpl-2.0-fab3dd6bda.txt | `f74e0b1f41ad7547166545f4c48e77c6b0791c9ecdccfd120ee1f5f9e42f76be` |
| LOOM-8 | Charles Vestal | MPL-2.0 | https://github.com/charlesvestal/fm1-loom | licenses/mpl-2.0-fab3dd6bda.txt | `9346904e6116036b425b5393c85fa2d70d1ec99706af7e246b1fea0574cf3497` |
| Loom FM-1 | Co-oscillator | GPL-3.0 | https://github.com/Co-oscillator/Loom-FM-1 | licenses/gpl-3.0-3972dc9744.txt | `bbb5ba438d62e947158c614b18ac37264a64a472a077d57eb271acb60f6f47af` |
| LUXR | HOLODECK AUDIOTOOLS | GPL-3.0 | https://github.com/orbitator/LUXR | licenses/gpl-3.0-3972dc9744.txt | `46e6c949c483db5f2ea5f5040975004e954d7f8e22e29996f63e1b50c7f2a365` |
| Makohai | delirioux | GPL-3.0 | https://github.com/delirioux/makohai | licenses/gpl-3.0-3972dc9744.txt | `ab5005203d68798175cf0ef6e798ac93656d4d90164bf13106a0794b0b81f4c9` |
| MAKU | okumurari | GPL-3.0 | https://github.com/okumurari2/maku | licenses/gpl-3.0-3972dc9744.txt | `b55d471fd179008511dfea032530750f0692d5be8eab263970f5c3c2162b53ea` |
| Manifold | stets43 | MPL-2.0 | https://github.com/stets43/Manifold | licenses/mpl-2.0-3f3d9e0024.txt | `213cd3db5faafba8e1c5d039019660b0a898c0d7e0587872a3046ef96e15f582` |
| Matryoshka | glvno | GPL-3.0 | https://github.com/glvno/matryoshka | licenses/gpl-3.0-3972dc9744.txt | `4ecf7a807f695a8b6a585c8a364fed6821226785c5babda2cbc6e398c1581fe5` |
| MC-1 | dspaudio | GPL-3.0 | https://github.com/dspaudio/mc-1 | licenses/gpl-3.0-3972dc9744.txt | `cb0b5454d3e459da11489f73818d4537093907aa13adee0230f3404227a701e4` |
| MIDIMON | ignis32 | MPL-2.0 | https://github.com/ignis32/midimonitor_fm1 | licenses/mpl-2.0-fab3dd6bda.txt | `8d13651e14a84a68107832de5d5fa569fa1b645a051745d8f6aed9356c254159` |
| Mighty Arp | Moby Pixel | MPL-2.0 | https://github.com/NickCulbertson/FM1-Mighty-Arp | licenses/mpl-2.0-fab3dd6bda.txt | `7f15b86d7412f1b76e27405a6bd7b368055322e94efea914f8dc52c22e85b54f` |
| Miku-FM | Michael Perry | GPL-3.0 | https://github.com/MichaelAPerry/MIKU-FM1 | licenses/gpl-3.0-3972dc9744.txt | `4b864381b127d7d2d904aefb511819c2763404625fc9be7845f1d3bed43e633a` |
| MIN-1 | Reytian | GPL-3.0 | https://github.com/Reytian/fm1-min1 | licenses/gpl-3.0-3972dc9744.txt | `82715d6ee18c8b12c287d614c131a4fb37f8606d811ae23301f1cd42bd4548c3` |
| Mini-Tone | Stéphane Schmitz | GPL-3.0 | https://github.com/eldontyrellcorp/Mini-Tone | licenses/gpl-3.0-3972dc9744.txt | `6e188e18052c67d3b2684781a35af3b0cf8a54ed7645e8c55e313fa143f0b9ca` |
| MNM-1 | Veff | GPL-3.0 | https://github.com/galfaroth/mnm1 | licenses/gpl-3.0-3972dc9744.txt | `d44011bf035314c037e16ab36a8e7895d9274732329e1d60e0bd94bd512eabf9` |
| MODELAR | Hirakos | MPL-2.0 | https://github.com/hirakos999/MODELAR | licenses/mpl-2.0-fab3dd6bda.txt | `14de4b6efdc5550149fe745158b22929d13fcfa6268bc751ace7eb27f21ffeac` |
| MONK-1 | Charles Vestal | GPL-3.0 | https://github.com/charlesvestal/fm1-monk | licenses/gpl-3.0-3972dc9744.txt | `60b4f16be48fc3c088b626b8a5403620de2377941cc96c570c5d886eaa1165c5` |
| MONO2K | Iñigo Hernandez | GPL-3.0 | https://github.com/InigoHernandez/mono2k | licenses/gpl-3.0-3972dc9744.txt | `d04b5b1d9e00a5173ee92e30c41c10d309a8409feb895713a888e326139bdf4d` |
| Monohull | Mark White | GPL-3.0 | https://github.com/markterm/monohull | licenses/gpl-3.0-3972dc9744.txt | `6ed6e01d76066f1e7cefae7b528822de89d62b77ca2e7470d7ce81ee0570a83c` |
| MOPE-1 | slothpallas | GPL-3.0-only | https://github.com/slothpallas/mope-1 | licenses/gpl-3.0-3972dc9744.txt | `25a3ec001464746062006f0e2bf85b1760cbba4dd627cad1094e16628a59d5ac` |
| MORPHEUS | Ben Badio | GPL-3.0 | https://github.com/benbadio/morpheus-fm1 | licenses/gpl-3.0-3972dc9744.txt | `42c3c084c4effa457cb2839bd9196d39e943e4379e0b4bc69c4c2c76ef64a712` |
| M-PYRE | History Of Sky | GPL-3.0 | https://github.com/HistoryOfSky/m-pyre | licenses/gpl-3.0-3972dc9744.txt | `aa6ed19b0cc13b703cfefb5fb972cb8e4f881a93894eba2d72944447e7430728` |
| Mutable Dreams | Kid Bunka | GPL-3.0 | https://github.com/kidbee85-beep/mutable-dreams | licenses/gpl-3.0-3972dc9744.txt | `0923a0e1bb05f8b0fc6111e4274be38436e37a2a66790a58d12bf60bb7a2e004` |
| M-Vance | Kris (bk40-home) | GPL-3.0 | https://github.com/bk40-home/M-vance | licenses/gpl-3.0-3972dc9744.txt | `22e4301d0322aa9399215fc8d57819316eba51208304bba3f48b5258c2077d6e` |
| MYCELIUM | Mandalars | GPL-3.0 | https://github.com/megagott/mycelium-fm1 | licenses/gpl-3.0-230184f60b.txt | `9aa2802a0ac07f412e36c079c8034820b7405e3477468d0b3cfc7fd3f93e0da8` |
| NACHTFAHRT | Cranky Man | GPL-3.0 | https://github.com/FartyPants/fm1-nachtfahrt | licenses/gpl-3.0-3972dc9744.txt | `0815ac61d3bcc639caefda7a25b7162201c4e3d10baa72ce929ca4930d5b460d` |
| Nauclerus | Mr. Roboto | GPL-3.0 | https://github.com/Mr-Roboto/nauclerus | licenses/gpl-3.0-3972dc9744.txt | `72e923840964a892a25dadb3db6b91576734fca1e1e73b86ec1a2aa007f478e0` |
| Niagara Drift | evanyerburgh | GPL-3.0 | https://github.com/evanyerburgh/niagara-drift | licenses/gpl-3.0-3972dc9744.txt | `fbaf107ae64d5b74c185985ce4d8a05fa620c67ab1d913cedd21b7c223670a80` |
| No Man Sky FM | Hericdk | GPL-3.0 | https://github.com/hericdk/nomanskyFM | licenses/gpl-3.0-3972dc9744.txt | `3633c4ff4955ab107df2bec30919017ab40c02469d8e922f64f8b9963db623f0` |
| NOIZ DEMONS | SPIKE the Percussionist | GPL-3.0 | https://github.com/SPIKE-the-Percussionist/noiz_demons | licenses/gpl-3.0-3972dc9744.txt | `b1c14859d45bd8ea1d5ea6ca630083e2a647178f1a45b33865e92da7a01e9b8a` |
| OberVave | zvenson | GPL-3.0 | https://github.com/zvenson/obervave | licenses/gpl-3.0-3972dc9744.txt | `3e13b127c8cb1094e6c0266e4bbd31eea4e762db561dc21ae0a81b685c58251d` |
| Ombak | Lunar Eclipse Forge | GPL-3.0 | https://github.com/MadMooneyham/Ombak | licenses/gpl-3.0-3972dc9744.txt | `98be2b69266ae097e4aeefe5b9e29813b9c9c02b16eaf0fc4e585a5eb0ec5182` |
| OPN-1 | putchdev | GPL-3.0 | https://github.com/putchdev/opn-1 | licenses/gpl-3.0-3972dc9744.txt | `629394e97c3878eb9a7ffec2338a7191c452e6c2337d04669902e6f863f75739` |
| ORBIT | dspaudio | GPL-3.0 | https://github.com/dspaudio/orbit | licenses/gpl-3.0-e57f1c320b.txt | `7309faae591d43cc21490c5a465dc4143ac4e3939c4482c8a1214bc16d61e164` |
| PaperLagoon | hacha | GPL-3.0 | https://github.com/hacha/paperlagoon | licenses/gpl-3.0-3972dc9744.txt | `4fbfe16779357872d8d83be06e564331dd1b651d50d70ba80c43dcf0864e222f` |
| Patchwerk | Matt Kuebrich | GPL-3.0 | https://github.com/MattKuebrich/patchwerk | licenses/gpl-3.0-3972dc9744.txt | `c8d0f861dc7104f59106a3bd80c32b7b7e3e859790d5cbe1a360cb9845d575d1` |
| Penumbra | Lunar Eclipse Forge | GPL-3.0 | https://github.com/MadMooneyham/Penumbra | licenses/gpl-3.0-3972dc9744.txt | `9d78d9bd031e2c36330746627c691647aa8db29c92f3feabc7f4976b1bf2b163` |
| PERF-1 | deamonSLINKY | GPL-3.0 | https://github.com/deamonSLINKY/PERF-1 | licenses/gpl-3.0-3972dc9744.txt | `3e15407ffdbc12b323cb9a81d77672aa57e0622f4f88157c795231e63c38ba47` |
| PIGEON | The Shrimp Blimp | GPL-3.0 | https://github.com/TheShrimpBlimp/pigeon | licenses/gpl-3.0-3972dc9744.txt | `a6cbb4fbd80baa38eb99400bb4bef5ddd5d4167024a8342189a07bc6b8861bed` |
| Piterfly | Piotr Woźniak | GPL-3.0 | https://github.com/piotrwozniak/piterfly | licenses/gpl-3.0-3972dc9744.txt | `41b70d363b51bf2b6599eef34323cfd3aec3635f90851e4324395370da6ea363` |
| PLAYA | JFS | GPL-3.0 | https://github.com/juan-ms2lab/playa | licenses/gpl-3.0-3972dc9744.txt | `20bdbee984dde0e97dea8d6ff764b6144a0eaf7c111a339e02a67a8a302a5cce` |
| Pocket Band | elpabl0 | GPL-3.0 | https://github.com/elpabl0/pocketband | licenses/gpl-3.0-3972dc9744.txt | `9d81e724daac58cf5885c9d43305b49593461798137092bf69ad90771a41176d` |
| Polly | charlesvestal | GPL-3.0 | https://github.com/charlesvestal/fm1-polly | licenses/gpl-3.0-3972dc9744.txt | `e3f6a5ab9d049161d631937694dd43ba38a7e8a9ab15c0ebed72c2b913368f36` |
| PT/FM | hitosu | GPL-3.0 | https://github.com/hitosu/ptfm | licenses/gpl-3.0-3972dc9744.txt | `91deae9e804c737e2e78ae88726dbd9e52ca40fc552ea87e3924d98a83681b2a` |
| PULHRA | 646timur-cell | GPL-3.0 | https://github.com/646timur-cell/pulhra_main | licenses/gpl-3.0-3972dc9744.txt | `f2c1d0c5aa531f135cc8f27e33918e7efe0b464ec06dbe6d4122945104562497` |
| PurpleMonkey | Quixotic7 | GPL-3.0 | https://github.com/Quixotic7/PurpleMonkeyFM1 | licenses/gpl-3.0-3972dc9744.txt | `322701e7dd9d9a5226aa0dd3793411807a395b3b46f3f951e24ffaf76f6aecbc` |
| Quartet | MammothCheese | GPL-3.0 | https://github.com/MammothCheese/quartet | licenses/gpl-3.0-3972dc9744.txt | `95dc6ee4920861428ce533447531865aded85826c98598953cfa300d4f9b2b8c` |
| FM1 Quest | hericdk | GPL-3.0 | https://github.com/hericdk/fm1-quest | licenses/gpl-3.0-3972dc9744.txt | `08a9d725bdb3f00aef7703e0a00f27a9f3e2e63794d47bfc1f152507a3c0f483` |
| Rainbow Mode | joshbartlettband-web | GPL-3.0 | https://github.com/joshbartlettband-web/felucca-rainbow | licenses/gpl-3.0-3972dc9744.txt | `9de082a027448eb1e733640362b108245d93fae5cb2ab007714f751bf74bfc85` |
| RAMBEAVER | Trust This Mechanism | GPL-3.0 | https://github.com/adamcharleswilsonmusic-code/RAMBEAVER | licenses/gpl-3.0-3972dc9744.txt | `045f7386e5a33efbb1b544d5a3e34aafa4d3a4b33a133312080cbaec4126c79f` |
| Ravel | De-Pattern | GPL-3.0 | https://github.com/De-Pattern/Ravel_FM1 | licenses/gpl-3.0-3972dc9744.txt | `5bde5995649f0d0fd4eade6f88d2c880c99284fcbbcb0bc6360e2502a9fead90` |
| RemoteFM1 | Quixotic7 | MPL-2.0 | https://github.com/Quixotic7/RemoteFM1 | licenses/gpl-3.0-3972dc9744.txt | `5c712b1402a31a33b2c3227f771a5603a0facf8162933e699c5d29f1c762017e` |
| Rhythmer | Jazzy Rhythmer | GPL-3.0 | https://github.com/JazzyRhythmer/Rhythmer | licenses/gpl-3.0-3972dc9744.txt | `8b9d4af568135e76465ca73d20c9e544753babc1dcac60f7a0f76ebd6fa2feb1` |
| RUPTURE | Joppe Sikken (SikkenWorks) | GPL-3.0 | https://github.com/SikkenWorks/RUPTURE | licenses/gpl-3.0-3972dc9744.txt | `7e6128aa0241060109d1f0f5b0f4a99cf5319e4bb987b716c2ebffd741763f86` |
| S1Vave | Andrew GG | GPL-3.0 | https://github.com/AndrewGG88/S1Vave | licenses/gpl-3.0-3972dc9744.txt | `2139328149f91b877e87d8ba701899fa74e6548034f6156d94fc9098ef56c5e8` |
| Sardine | delirioux | GPL-3.0 | https://github.com/delirioux/sardine | licenses/gpl-3.0-3972dc9744.txt | `16c29ab754b1850e9c941262e103c5a1030da74a571507fbac59fefc8a27565b` |
| SATIE-1 | OCKM Studio | GPL-3.0 | https://github.com/OCKM-STUDIO/SATIE-1 | licenses/gpl-3.0-3972dc9744.txt | `1714f65080b5f3adef44afa84b3287b2a06f2e3299d8f709b0d5fff0f6cc1d46` |
| Shine On | zvenson | GPL-3.0 | https://github.com/zvenson/shineon | licenses/gpl-3.0-3972dc9744.txt | `bdde36f1191e76ddb17c9da4b820f177c0d7e1350061c86406d861e5896379b0` |
| SID-1 | putchdev | GPL-3.0 | https://github.com/putchdev/sid-1 | licenses/gpl-3.0-3972dc9744.txt | `22b9e3d7f517da612926534f322504c82dda61c8f7af571dfa91f099283d1629` |
| SiDJ | thomasj (tubesockor) | GPL-3.0 | https://github.com/thomasj/fm1-sidj | licenses/gpl-3.0-3972dc9744.txt | `4df5d3f1a7360b76974e13775ad15af376a1216e0c9318e8d5922dddf7b551a8` |
| SIDOU | Denis Sablić | GPL-3.0 | https://github.com/dsablic/sidou | licenses/gpl-3.0-3972dc9744.txt | `1869a3dc39e931d88e762e833f80914b9a72bceb100c84db2a79fcb0b87a8af5` |
| Sill | delirioux | GPL-3.0 | https://github.com/delirioux/sill | licenses/gpl-3.0-3972dc9744.txt | `e4ded606db54e7e0cdb0a45063e4f693444ad96d0e7923d02fec4aaef0d68cc3` |
| Skiff | illuminus5 | GPL-3.0 | https://github.com/illuminus5/skiff | licenses/gpl-3.0-3972dc9744.txt | `0702ba6708667e84fd7d28ce474c5315d18beb272490728f0d78f971241c6c6e` |
| SLOOP DX7 Banks | majnikool | GPL-3.0 | https://github.com/majnikool/sloop-fm1 | licenses/gpl-3.0-3972dc9744.txt | `a54e9d815db8502565023b11977f83da2fa9bcbdf824ee64ec67d81d601e4cd3` |
| SLOOP Floyd FM | renebohne | GPL-3.0 | https://github.com/renebohne/sloop-fm1 | licenses/gpl-3.0-3972dc9744.txt | `d70301ad3e1f67a71792a2644829658a8570eceb0681ba2ac6eb41d771cc7560` |
| sloop-DUB | altessproduction | GPL-3.0 | https://github.com/altessproduction/sloop-dub-fm1 | licenses/gpl-3.0-3972dc9744.txt | `16ce4bcd96ee47685f59748926dfeba21812de5943937e0dbf19c2fdf9944d4c` |
| sloopDX | zvenson | GPL-3.0 | https://github.com/zvenson/dxsloop | licenses/gpl-3.0-3972dc9744.txt | `cebc88c0f996f338d4741502ec7f99d05ecb9c6de3715ab674401a14d6a255d7` |
| Smileyface | pbarilla | GPL-3.0 | https://github.com/pbarilla/smileyface | licenses/gpl-3.0-3972dc9744.txt | `2e3bb9c289ac2a717e08f8ea17dd0f50e7d970adb5bbff1f9fcb7ec25c45f4e6` |
| SPAMPY | Spampy-Droid | GPL-3.0 | https://github.com/Spampy-Droid/SPAMPY-0.0-r949 | licenses/gpl-3.0-3972dc9744.txt | `040df1eda4d8598895eaf7510245b2c4a223e1fce1361470e5e7a0b0d946cf83` |
| SPELLBOX | Philippe Jaccoud | GPL-3.0 | https://github.com/pjac1810/spellbox | licenses/gpl-3.0-3972dc9744.txt | `b4b3f5ca96c4f7f5971586e9ada95cc343d789a8d4b3761b832c39f0920a4c05` |
| SPLITMILK | MammothCheese | GPL-3.0 | https://github.com/MammothCheese/SPLITMILK | licenses/gpl-3.0-3972dc9744.txt | `e8a02e0c174f466e8ad8f987a764d0caa2836f8a97c9ccb465e6c5054a68a22c` |
| Tack | oikoaudio | GPL-3.0 | https://github.com/oikoaudio/tack | licenses/gpl-3.0-3972dc9744.txt | `59a2ec8f4f6bdd68c4128db430fdef632e4818ff1d6196a2da284b8dba8042a0` |
| TastyWaves | marksweiss | GPL-3.0 | https://github.com/marksweiss/tastywaves | licenses/gpl-3.0-3972dc9744.txt | `b94d8e4b118ced2aa78c31a19119f5e538f58165aa8d9146a473c57e58d9dcad` |
| Tessera | Theo Dainis (Rastapopolix) | GPL-3.0 | https://github.com/Rastapopolix/tessera | licenses/gpl-3.0-3972dc9744.txt | `11ab8c35b1b1d93a52f612c6a83b1d726adb9e4d323a960120d3b27b39197e97` |
| Tonitor | Nuno Zimas | GPL-3.0 | https://github.com/nzimas/tonitor | licenses/gpl-3.0-3972dc9744.txt | `c5d8838dc39505be4948f5ce4583c734bbec5130912e59f3a83d91ad73d26f79` |
| TRIBE | apiel | GPL-3.0 | https://github.com/apiel/fm1-tribe | licenses/gpl-3.0-3972dc9744.txt | `daa953ea5c37a5612d6db6f508a86879a79214768acc79d6ae04f2e0b93b6f6b` |
| Trumpagotchi | Trust This Mechanism | GPL-3.0 | https://github.com/adamcharleswilsonmusic-code/Trumpagotchi | licenses/gpl-3.0-3972dc9744.txt | `bc4b2be1ec2646ca0f0de081642d0e6ad583c6ec5967cf3ad198dbdadab29cdc` |
| Tuna | delirioux | GPL-3.0 | https://github.com/delirioux/tuna | licenses/gpl-3.0-3972dc9744.txt | `1e3fdda10a00d50bb1df6dc181be7f0a9872f6caf3fa8aa75c4b85d0f3ac066d` |
| Unholy Union | actuallysparky | GPL-3.0 | https://github.com/actuallysparky/FM-1-Unholy-Union-generative-drone-firmware | licenses/gpl-3.0-3972dc9744.txt | `025bec05d71da1b106ecb05d52e165ea6592812e92209cfe2626278047f7abba` |
| Vector37 | genkigenki | GPL-3.0 | https://github.com/genkigenki/Vector37 | licenses/gpl-3.0-3972dc9744.txt | `4c9ff3c9ca0b874d98760497a4d80d7d4380aa3f187503f67e6fde6462a81a9a` |
| Veffbox | Veff | GPL-3.0 | https://github.com/galfaroth/veffbox | licenses/gpl-3.0-3972dc9744.txt | `ef6fab94b8988ee3ef7b14d78c2b3af289758d76b0ff1850bb56f3ca50d40cf9` |
| VESPER | Fat Cat Studios | GPL-3.0-only with the FM1 SDK exception | https://github.com/fatcatstudios-hub/vesper-fm1 | licenses/noassertion-fe7344af68.txt | `c6f40b9a832f069f43c7aa9cb6ef0211d8316c5f4ea870f7e18daa99946a45f3` |
| Wanderer | Nicholas James / Low Vision Music | GPL-3.0 | https://github.com/spinnicholas/lvm-wanderer-fm1 | licenses/gpl-3.0-3972dc9744.txt | `9135b62169409efb73a6492561673bb5465979563824605956ab3316c50d5b32` |
| WaveLoop FM-1 | ELI7VH | GPL-3.0 | https://github.com/ELI7VH/Felucca | licenses/gpl-3.0-3972dc9744.txt | `e9529deb7ff626ee64b08fe06a550e39cd2a99c3cc1697bfcb65828f030cf22d` |
| winampFM Synth | hericdk | GPL-3.0 | https://github.com/hericdk/winampFM | licenses/gpl-3.0-3972dc9744.txt | `32a78b18132be64b83557886f9fc1c8c4419adb8932a2b8bc83bb5fb7e681b0b` |
| X0X-RMX | Mr-Roboto (Oliver) | GPL-3.0 | https://github.com/Mr-Roboto/fm1-x0x-rmx | licenses/gpl-3.0-3972dc9744.txt | `b343c135779c1de933d655236b14628103816036e170d65faed706aba620dcaa` |
| XENOLITH | Unit_v743 | GPL-3.0 | https://github.com/CaptainChronosis/XENOLITH | licenses/gpl-3.0-8ceb4b9ee5.txt | `3cf3093b31f88696461dfd3bb4e366328ba0780212366715690785c9d58f2611` |
| XMOD | Kot Morderca | GPL-3.0 | https://github.com/KotMorderca/XMOD | licenses/gpl-3.0-3972dc9744.txt | `2593ee154634ce948cf86136895956f5d8bef01f2ea879b9ca29db8bc2c28434` |
| zp12 | zvenson | GPL-3.0 | https://github.com/zvenson/zp12 | licenses/gpl-3.0-3972dc9744.txt | `3e37b14b43566baf3e0bf18e31266a504b63ec3b1e4d127e1138c5ec9ed4a386` |
| VIBE FM Link | zvenson | GPL-3.0 | https://github.com/zvenson/vibe-link | licenses/gpl-3.0-3972dc9744.txt | `c5eb6fc07ec601650cc08f4c57c50374bf70844a38495f59b508864283f26733` |
| ZEN-1 | aceyprime | GPL-3.0 | https://github.com/aceyprime/zen-1 | licenses/gpl-3.0-3972dc9744.txt | `e3c51c045b1a763b6d16d2a7e783289ee874b25790e9010c0a5a084ddb65a125` |
| LSDJ Burrito | Dreamy_bacon | GPL-3.0 | https://github.com/dreamsofbacon/lsdj-burrito-src | licenses/gpl-3.0-3972dc9744.txt | `5cf2d3caac4addc30840d57dd508f25982cbd10075462dc87bcd46b270ac629b` |
| GIO-1 | Guinan | MPL-2.0 | https://github.com/GuinanNo1/fm1-gio | licenses/mpl-2.0-fab3dd6bda.txt | `c29512d8db308fa57bf8be159336403e866288679d16a4744948b65abcba91ce` |
| DUB-BOX | altessproduction | MPL-2.0 | https://github.com/altessproduction/DUB-BOX-FM1 | licenses/mpl-2.0-fab3dd6bda.txt | `8cc61f631178a86f842ed15990bdda7b697452a749bd0f22fe0b5c0f24aa9333` |
| FM1 Audio Router | MAX RAVE | MPL-2.0 | https://github.com/maxravedj/fm1-audio-router | licenses/mpl-2.0-fab3dd6bda.txt | `6ee44fec2a72b08bcb072597921b03c0bf4a682f70837e7d199f2313280d3907` |
| FM-1 Midi-Mania | Shan-Sherif | GPL-3.0 | https://github.com/shan-sherif/fm-1-midi-mania | licenses/gpl-3.0-3972dc9744.txt | `4f6b67925ece35a9bf0fb561b89c426935d02db06f47cbd9631c760d8cb83384` |
| FM1 YOGA | Michael Milz | MPL-2.0 | https://github.com/michamilz/fm1-yoga | licenses/mpl-2.0-fab3dd6bda.txt | `fd22c28c7d252fb1e599b93da8970687866952cfb85767323db1e768754f137d` |
| HADAL-1 | Polystellarflow | MPL-2.0 | https://github.com/sparky480v/hadal-1 | licenses/mpl-2.0-fab3dd6bda.txt | `579917ffb03b5b757e33daccb51300f1b9f122c9a56fae7e834e5cfc1d2751d4` |
| AGTDECK | Kevin Elliott | GPL-3.0 | https://github.com/kevinelliott/fm-1-agent-deck | licenses/gpl-3.0-3972dc9744.txt | `015036f7858ace3e294504faa06f6b49a5029db57a00991a02fc0765fee40ef4` |
| RHYTM-SEC-1 | James Hampshire | GPL-3.0 | https://github.com/hamperj/rhytm-sec-1 | licenses/gpl-3.0-3972dc9744.txt | `4e176eb726d8da5b0a943865ccc1dc991b198e255acfe88596a597b2157f6c50` |
| Clavioline | MammothCheese | GPL-3.0 | https://github.com/MammothCheese/clavioline | licenses/gpl-3.0-3972dc9744.txt | `836a0ffb39ca90a47ad58bf6b87951cdde623b29e085fa259966fc32f82012fb` |
| RAKT | Chase DeAnda | GPL-3.0 | https://github.com/chasedeanda/rakt-fm1 | licenses/gpl-3.0-3972dc9744.txt | `8a7bbb7133b6d3e2a2cc48aaa2bf250bcca9e40e899c39724a1183aa61ef4b57` |
| L/RRY | OSCILL/R | GPL-3.0 | https://github.com/oscillr/LRRY | licenses/gpl-3.0-3972dc9744.txt | `b6a4db70335a7c111dfdeb51fce44424ff1c598a609f5f9916d4abccc33b5571` |
| Adrift | Romain Guy | MPL-2.0 | https://github.com/romainguy/adrift | licenses/mpl-2.0-fab3dd6bda.txt | `6135ebfb1a2dd33ca5f4a142571378dc9c084b0e7bc67c5d81685566fe2a7360` |
| Manta | delirioux | GPL-3.0 | https://github.com/delirioux/manta | licenses/gpl-3.0-3972dc9744.txt | `4221c4bf8fa9b583ca15cde255a6c790ea3c23067f39f1448eaae5ebe376e581` |
| AISLING FX-1 | CU_STE | GPL-3.0 | https://github.com/stephencummins/fx1-aisling | licenses/gpl-3.0-3972dc9744.txt | `41ae37d3d478737c73df32b87de1661d3cb7efd8883319f5b26c2baa011e0d1c` |
| Drumtonic | Federico Ciapi | GPL-3.0 | https://github.com/fc79/drumtonic | licenses/gpl-3.0-3972dc9744.txt | `953cae9be77cf7b57185264bb02c48dc9477a36ad5cb4239b2867af2947b11cf` |
| ARP WAV 09 | Wav.09.02 | GPL-3.0 | https://github.com/wav0902/wav-fm1 | licenses/gpl-3.0-3972dc9744.txt | `aba004a34d909976fc4033725915fb02db4a322b6b51f8e9d02279773e1c2620` |
| Golf | BARNIR | MPL-2.0 | https://github.com/barnierg76/golf-fm1 | licenses/mpl-2.0-fab3dd6bda.txt | `adf966894bb1040f57a48d062e537feb5bace11f54b86087240cd0a0b3c0f99e` |
| Tekstuur | BARNIR | MPL-2.0 | https://github.com/barnierg76/tekstuur-fm1 | licenses/mpl-2.0-fab3dd6bda.txt | `36f5cf9076efd41598cae41a1a67f740e7f7635b9d937a74193161462e131d32` |
| Kurzhaar, der Basshund | JazzMasterT | GPL-3.0 | https://github.com/kurzhaar168/kurzhaar | licenses/gpl-3.0-3972dc9744.txt | `e348d6c73e7099f543deda0c77f911aa60fa349eb193f507a4e8b49138225c22` |
| Atl-Atl: The Atltuner | Jason Scheirer | GPL-3.0 | https://github.com/jasonbot/atl-atl | licenses/gpl-3.0-e57f1c320b.txt | `bdc5e981a4416736929df3601faac325fa9d75d2c1315150714daa7f5b82b633` |
| Mini-Ju08 | Stephane Schmitz | GPL-3.0 | https://github.com/eldontyrellcorp/Mini-Ju08 | licenses/gpl-3.0-3972dc9744.txt | `8a82c8e3c922bbee80b4bda6d9c8cd62c714a8ea97c68a3f0ac45b8b0a5bb33a` |
| Mini-Grain | eldontyrellcorp | GPL-3.0 | https://github.com/eldontyrellcorp/Mini-Grain | licenses/gpl-3.0-3972dc9744.txt | `ed2af43a5c6c75abed392c18adc949059c17bc5b6195169da443ebbff7e0e15d` |
| M-Vsynth2 | Kris (bk40-home) | GPL-3.0 | https://github.com/bk40-home/M-Vsynth2 | licenses/gpl-3.0-3972dc9744.txt | `2dea90ffb5d38fa5a11683fa728c958eb31a1ce950d8adc6376455e574b4c5a0` |
| Astra | Michael Perry | GPL-3.0 | https://github.com/MichaelAPerry/ASTRA-FM-1 | licenses/gpl-3.0-3972dc9744.txt | `13ac51b0051d66f30a17670511d5477eeff9dcfa80ef6ab9f97126cd10004613` |
| TRAPSTATION OS | Schlensog Audio Lab | GPL-3.0 | https://github.com/sog-maker/trapstation-os | licenses/gpl-3.0-3972dc9744.txt | `03806aa55c06f2fa973bbb181dd2837f4345dbe7e00aa2d99a213a8e0a4850d8` |
| QUARTZ | f0nski | GPL-3.0 | https://github.com/F0nski/quartz | licenses/gpl-3.0-3972dc9744.txt | `3ca02f5a95967c46b16e6c0f9d3d3539307f8e0f575969356bafe0e8c432ffd2` |
| glitch | saulofilho | GPL-3.0 | https://github.com/saulofilho/glitch | licenses/gpl-3.0-3972dc9744.txt | `fdf6afb861a2cb54d590bcbecd5a0e0de24f373df43befb606f1560c05c33938` |
| Juicy | Daniel Gilbert | GPL-3.0 | https://github.com/DanielGilbert/Juicy | licenses/gpl-3.0-3972dc9744.txt | `ca5e969dc06ee3c677a52a5b2b998974c9011921b0b36a884ec80d75b355286a` |
| FMav-1 | wootrop & gpix | GPL-3.0 | https://github.com/wootr0p/fmav1 | licenses/gpl-3.0-3972dc9744.txt | `9ab30bda5cdef9b8deef58214fac678805d20dd812a1d18c030813f4a050a929` |
| FMLarynx | Presethead | GPL-3.0 | https://github.com/ejtb76/FMLarynx | licenses/gpl-3.0-3972dc9744.txt | `845dbf1c6f6cbbf1406de49d304e9838f9e04390c953619ece1f94e70c0077bf` |
| Fernbedienung | Kabelmaier | GPL-3.0 | https://github.com/DPangerl/fernbedienung | licenses/gpl-3.0-e57f1c320b.txt | `56a4998e4ed6491fad729c19db30878573ae5f4bc357916d8102d16d1dfa2051` |
| Beiwagen | Kabelmaier | GPL-3.0 | https://github.com/DPangerl/beiwagen | licenses/gpl-3.0-e57f1c320b.txt | `38b23c864ce29936af0c679317f22d3d83c10bd7e42e10479899e14867245e1a` |
| OrGigs | Bobo | GPL-3.0 | https://github.com/orgelbobo/orgigs | licenses/gpl-3.0-3972dc9744.txt | `8d8086aafea39446fbf9368121cf016013c51ff992123c322b56ba8756a0eb7a` |
| DABKE | STUDIOMORPHIK | MPL-2.0 | https://github.com/wissamsader/dabke | licenses/mpl-2.0-fab3dd6bda.txt | `36a075240b15fbbf76714fcae20a45732f2dcd47d24d62ada7658fe95817afe4` |
| ObsSynth FM-1 | Orian Beltrame | GPL-3.0 | https://github.com/orianbsilva/obssynth-fm1 | licenses/gpl-3.0-3972dc9744.txt | `8af5e97d10e766172601bae9e12f0fcc014db200ccd36ef1cc696fb75cf0b4da` |
| EVIL GENIUS | Quixotic7 | MPL-2.0 | https://github.com/Quixotic7/evilgenius | licenses/mpl-2.0-fab3dd6bda.txt | `58399e80af1860ff142b1c45e578f910f195e84da1e0886fb8e8eff35d704a59` |
| NCC – Novation Circuit Companion | Fenderberg | GPL-3.0 | https://github.com/fenderberg/fm1-nc-companion | licenses/gpl-3.0-3972dc9744.txt | `d71b14e9dc066033b0646a2e8fff3722d98e1185cc40cf4a262183ffab04c3ca` |
| Blues Box | Brian Provost | GPL-3.0 | https://github.com/provostprovost/blues | licenses/gpl-3.0-3972dc9744.txt | `dec1f2bdc52da537a607029c653b8ca8d81b2aa4075c7c0f2c59bbe2b91ee1cf` |
| CONDUCTOR | MammothCheese | GPL-3.0 | https://github.com/MammothCheese/conductor | licenses/gpl-3.0-3972dc9744.txt | `d59b3f9dd05bcd18b10dc2a0196204216468b54d1a31c8fa99770c6a4bc3089d` |
| Quantum GammaWave | Guille Lauría | GPL-3.0 | https://github.com/Guillel51/Quantum-GammaWave | licenses/gpl-3.0-3972dc9744.txt | `33327699d79685001d12ac2cef4edcccbfd0d165de3465ebd95ec4e3593608ff` |
| Yehnah | Mello-D | GPL-3.0 | https://github.com/Mello-D/yehnah | licenses/gpl-3.0-3972dc9744.txt | `75cc1017137ca62dcccdac25011f11df049cbc8dca27a3b676639875ae38425a` |
| cursed os | cursedsound | GPL-3.0 | https://github.com/cursedsound-music/CS_FM1 | licenses/gpl-3.0-3972dc9744.txt | `38e713f21689e498fd834129d845e2faf6b06a091c0a5041e3d3a8f27d9b792e` |
| Stallion | Eberon Limited (John Gorman) | GPL-3.0 | https://github.com/EberonLtd/stallion-fm1 | licenses/gpl-3.0-3972dc9744.txt | `47cd2625587a2fdadd66b59572593d91858fbcc91000e62ff73439a768408258` |
| VNL-1 | pianomansam | GPL-3.0 | https://github.com/pianomansam/fm1-vnl | licenses/gpl-3.0-3972dc9744.txt | `1f065557fe696da781606e3428d535b7dcd37fdf02ce5577713534c3360f0232` |
| MOSS-1 | Theo Wecker | MPL-2.0 | https://github.com/theowecker/fm1-moss | licenses/mpl-2.0-fab3dd6bda.txt | `326209ce609fb4ed0a98768a30fdfa61a2bdaeefaff729a08c88cd1335aeff2d` |
| Ruido | Miguel Hernández Domenech | GPL-3.0 | https://github.com/miguelhd/ruido | licenses/gpl-3.0-3972dc9744.txt | `6a339b8aacb718a47fc42fbdc9b548fcd8707ccaf9048022954dc37c34d6abe3` |
| FM-KICK | David Amo | MPL-2.0 | https://github.com/davidamomusic/fm-kick | licenses/mpl-2.0-fab3dd6bda.txt | `bae8ab53fe6c4b94a083a2ecd8f81c34df473695566d64401206f9d5f9f6ebf4` |
| amb-pond | superxor | MPL-2.0 | https://github.com/superxor/amb-pond | licenses/mpl-2.0-fab3dd6bda.txt | `fb994f2903b7a26d0fff27fb7261c71654f3cc7a1812b7e040f155bd99bbffdc` |
| MORSE | Da-Wei Lee | GPL-3.0 | https://github.com/daviddwlee84/fm1-morse | licenses/gpl-3.0-3972dc9744.txt | `76b0c2a02927fb88cec2f51a557a4e392b23210e4bbd93e5ba29c48a26bd92d5` |
| Dark Funk Durcal Synt | Polaris Sound Lab | GPL-3.0 | https://github.com/drophlex/dark-funk-durcal-synt-fm1 | licenses/gpl-3.0-3972dc9744.txt | `f4b009c2d80557e639c1bb11eec5256897f06c007a263f42052549881bef74d3` |
| ANDROMEDA | Polaris Sound Lab | GPL-3.0 | https://github.com/drophlex/ANDROMEDAFM1 | licenses/gpl-3.0-3972dc9744.txt | `f78308e7ba28a43fba0f68788c59abb4bfb20a09904a65dd4ab2ba62d595c698` |
| SAMSARA | Tomorrow's Man | MPL-2.0 | https://github.com/tomorrowsman/fm1-samsara | licenses/mpl-2.0-fab3dd6bda.txt | `c9e35c552c3c89d07c1a7f7f2255be914afab55a41cdc1f7fd9887837f67b60a` |
| FM1 TONIC | Luigi Rossi | GPL-3.0 | https://github.com/luigirossi-music/fm1-tonic | licenses/gpl-3.0-3972dc9744.txt | `ae54d561f0ae83c2bbaf6530a924ec0b8de85d924d61af554ee03b758512fa01` |
| DP3OYB | DP3OYB | GPL-3.0 | https://github.com/DP3OYB/DP3OYB | licenses/gpl-3.0-3972dc9744.txt | `e393ca18bf837a4835a0897e9e149dc6bb56025e571b3e353c5628771f81c244` |
| Plissken | OscarDad | MPL-2.0 | https://github.com/dustekin/plissken | licenses/mpl-2.0-fab3dd6bda.txt | `b8440ee6ac99fdef855e70b9ad238bc74853f6fe52930390a297d4138cac6137` |
| SY1 | Fenderberg | MIT | https://github.com/fenderberg/fm1-sy1 | licenses/mit-daa76e5a20.txt | `8a067ea3fb728775ec1e18c12132962fe4629c8f195e2243992852ff3c791a1f` |
| DAYV-X | Repoman | GPL-3.0 | https://github.com/halfman73/dayv-x | licenses/gpl-3.0-3972dc9744.txt | `f58ad342162d812c9846dce3cd6cb8df7ec9ac7f52cf848488bac5fa6d913df0` |
| ZENITH-1 | Polystellarflow | MPL-2.0 | https://github.com/sparky480v/zenith-1 | licenses/mpl-2.0-fab3dd6bda.txt | `1b2c43d6f5d9959ec7e7092261fb60c01bbb5fb3e837ed7629dc7e903212fce9` |
| U0U | @Y_oulisse | GPL-3.0 | https://github.com/youlisse/U0U | licenses/gpl-3.0-3972dc9744.txt | `be27b471ac6bfdce005e012886b546fca1c6554d8a72fbbe181fc66e8e848d30` |
| h1 | Jake Handy | MIT | https://github.com/jakehandy/h1 | licenses/mit-73e2a53875.txt | `e4c76478e8093d89a108d0f11e8ad3cae299a239ae950eb1cd2a1abafa8045a1` |
| FM-1 ZX | Orest Kulik | GPL-3.0 | https://github.com/okulik/fm1-zx | licenses/gpl-3.0-3972dc9744.txt | `513fe53dccb09766160fad4ee6b2c561d2298c644189a0cde8ffdd00897cdc4a` |
| ORBITA | Polaris Sound Lab | GPL-3.0 | https://github.com/drophlex/ORBITA | licenses/gpl-3.0-3972dc9744.txt | `fe1d6df131f876708087e731922854316a62fb4aa172ab787b3acd73a49a6364` |
| Textura | Leonardo Mirabal | GPL-3.0 | https://github.com/leonardoMirabal/textura | licenses/gpl-3.0-3972dc9744.txt | `4494138017928b19767c977c955e0e8e9f5903d6ac54ba601f18fe1256e3cb10` |
| Vallée | tammygucci | GPL-3.0 | https://github.com/tammygucci/valee | licenses/gpl-3.0-3972dc9744.txt | `ac6a0f8230cac957ad5752e06377077af560a1a6666ed960f5e9bf4631963409` |
| DFD ACID ENGINE | Polaris Sound Lab | GPL-3.0 | https://github.com/drophlex/DFD-ACID-ENGINE | licenses/gpl-3.0-3972dc9744.txt | `2bcc2cc7b5ba6a73c25f26c39fbcb4134af5d6dd58a6a7322763438add4f093f` |
| SQ-80 | Leonardo Lopez Chavira | MIT | https://github.com/leonardolopezchavira/sq80-fm1 | licenses/gpl-3.0-3972dc9744.txt | `fdb5880e611eb7107b03e800865a95b6e22d5b1e7bae5f05c62096517c188b28` |
| NEON | Neon Summers | GPL-3.0 | https://github.com/LotionOnTheSkin/NEON | licenses/gpl-3.0-3972dc9744.txt | `a30381a604742f4404e492cdd657dc0e84b5ab70911e1fbe209e2869280b40f1` |
| LOOPHEADS | Jaak St-Jaaques | GPL-3.0 | https://github.com/jaak-stjaaques/LOOPHEADS-public | licenses/gpl-3.0-3972dc9744.txt | `10749ba604b4b616909859b2a4260dab8c7ccbfcfad03dd4d9cc867faf3262ee` |
| PING OS-1 | PING AUDIO | MPL-2.0 | https://github.com/PINGAUDIO/PING-OS-1 | licenses/mpl-2.0-fab3dd6bda.txt | `01b2b698aca38e2f135930ce78e87d751c6c16fd2678292f2af790cc52600beb` |
| METRONOME | Da-Wei Lee | GPL-3.0 | https://github.com/daviddwlee84/fm1-metronome | licenses/gpl-3.0-3972dc9744.txt | `81a09bef0852ea0322edb6f4a71fb94e2bb19dee112da7753e08d4bdc1c3a19e` |
| Castletunia | Brian Provost | GPL-3.0 | https://github.com/provostprovost/castletunia | licenses/gpl-3.0-3972dc9744.txt | `4d535e83c04dd0a1b135d3e46e14191482dea5157621250249b75833fecbfc5d` |
| Tether | utopick | MIT | https://github.com/utopick/fm1-pocket | licenses/mit-3bd44cd68f.txt | `98e6deff2277889d4880cf655c407d72addcd589b4164bf59fef3dbbdd1a6d35` |
| Clair Piano | Simon Tokumine | MPL-2.0 | https://github.com/tokumine/fm1-claire-piano | licenses/mpl-2.0-fab3dd6bda.txt | `c430c194a0d6116c05721a47a770fdad8f8ee19b25cf6b09ae0791d619ddb88e` |
| Burger Studio FM-1 | Maker Hip (Hippie Maker) | GPL-3.0 | https://github.com/perawoga2-coder/Fm1sampa | licenses/gpl-3.0-3972dc9744.txt | `7b9e3ba31896f1f01aa2d309dc07acbbf387ff405709ae67d55acfdd788a6460` |
| FM1-800 | morbious22 | GPL-3.0 | https://github.com/morbious22/FM1-800 | licenses/gpl-3.0-3972dc9744.txt | `6a16968706aa9b74c16afce5a5ccdeb6a9e9cf1354e4c677885dbe22121803bb` |
| Viber | Anto | GPL-3.0 | https://github.com/ant25fr/viber | licenses/gpl-3.0-3972dc9744.txt | `0060a196002bb7533429b8d5616adbb54ba8ad5d173317e5b7e5b525af443838` |
| Sillage | T-TAURI | GPL-3.0 | https://github.com/lelacnoir-lab/Sillage | licenses/gpl-3.0-3972dc9744.txt | `1b3e0fcaa41fcad3d459ccfc977c20df3f492a0e941e7407c7f2ebe40878b9ed` |
| Bass Something 2 | John Brown | MPL-2.0 | https://github.com/imijes/bass-something-2 | licenses/mpl-2.0-fab3dd6bda.txt | `9fd268b0fd3d70c82dc294ba6b12a008ea9d07b1dedc997d11ae4d83a1969b9f` |
| Volna | M_Bougrimoff | GPL-3.0 | https://github.com/MaxMaximoff/volna | licenses/gpl-3.0-3972dc9744.txt | `39c342dae27d3fcefcf1f2bff3035d1ae1b22a04d6ae980b9bf9506fe5ebfc04` |
| CHORD RUN | swtdr34mz (based on Blop by Obsimo) | GPL-3.0 | https://github.com/swtdr34mz-afk/CHORD_RUN | licenses/gpl-3.0-3972dc9744.txt | `5588f944894e77127e1eb18d1a36522a5faf45f74e2e4f9ad9d86db95aa52fa4` |
| INSERT COIN | swtdr34mz (based on Blop by Obsimo) | GPL-3.0 | https://github.com/swtdr34mz-afk/INSERT_COIN | licenses/gpl-3.0-3972dc9744.txt | `b88dfbb3d7e4a65b5b8b08049b4a28d37953ee39d25b2114c19c6fc816097254` |
| ALTER | Forban5929 | GPL-3.0 | https://github.com/Forban5929/Alter-FM1 | licenses/gpl-3.0-3972dc9744.txt | `169d2aed1febc63294d8db6c25595ff277307d5ae407cadefa42ab81d63b1de3` |
| GRAIN PIANO | swtdr34mz | GPL-3.0 | https://github.com/swtdr34mz-afk/GRAIN_PIANO | licenses/gpl-3.0-3972dc9744.txt | `4bb81636eeecdd86cb33d04bd77bbc966c91d9a521d549af3bbe67e21b666b9e` |
| shifl | Char Baba | GPL-3.0 | https://github.com/schwartzworld/shifl | licenses/gpl-3.0-3972dc9744.txt | `44b02850e54ec2b0279a257f6a1af432b7fe6071a4af33418cdb60be1190ac07` |
| Araminta | Wulgaren | GPL-3.0 | https://github.com/Wulgaren/Araminta | licenses/gpl-3.0-3972dc9744.txt | `6dd187ab76d0f8032a65410c06e281c302d055985593ee34d3286bad70ffeb5f` |
| OP dream | James | GPL-3.0 | https://github.com/bertrandhustle2/skiff | licenses/gpl-3.0-3972dc9744.txt | `f151cc93d99b318a55265a878ea389f5e05e78b5fb88581cbf63cbd1cf33b128` |
| SIX MACHINES | swtdr34mz | MPL-2.0 | https://github.com/swtdr34mz-afk/SIX_MACHINES | licenses/mpl-2.0-fab3dd6bda.txt | `46fc22ce708993f4717bd6e470493f19f61d4d4fcc338cedd45d5c45ec371ca3` |
| OFFWORLD | swtdr34mz | MPL-2.0 | https://github.com/swtdr34mz-afk/OFFWORLD | licenses/mpl-2.0-fab3dd6bda.txt | `b77cd47f7e9be77c610630c94e1890b1bd38956c5a013684111182b3d8034bde` |
| RhinoTiger | hacha | GPL-3.0 | https://github.com/hacha/rhinotiger | licenses/gpl-3.0-3972dc9744.txt | `d6eaa239deb361c73c7b58a2555d17d347c4f56558181ba2cb83f7750b0e7f07` |
| ABYSS | Tentacle | GPL-3.0 | https://github.com/Tentacletunes/abyss | licenses/gpl-3.0-3972dc9744.txt | `855e3adc1b3b609eb0887c373f8496cbfb63f49f040c36a27c05f92419faea8d` |
| STRANGER SYNTH | swtdr34mz | MPL-2.0 | https://github.com/swtdr34mz-afk/STRANGER_SYNTH | licenses/mpl-2.0-fab3dd6bda.txt | `168c3de88e66c1e32d6427edcfec73ec65deadcae3ab0696c9eecf498d72e831` |
| FLAT-20 | Brandon Matthews | GPL-3.0 | https://github.com/thenewwazoo/FLAT-20 | licenses/gpl-3.0-3972dc9744.txt | `358d3731663c8a549f16b8df36a99ee699490c06a32ff19e9e539d9bd833c570` |
| MB-1 | Leonardo Lopez Chavira | MIT | https://github.com/leonardolopezchavira/minibrute-fm1 | licenses/mit-fece39114a.txt | `a79deb172ccae31dfc9cd0ccd6d05635dc25134d6dd9ff422d23ce9a0f068690` |
| BOURDON | Kevin Sint | GPL-3.0 | https://github.com/kevinsint/bourdon | licenses/gpl-3.0-3972dc9744.txt | `be9a0549b5453315f973ecb2f2666341f11e18f20f5ca29036924102e9eab1c7` |
| COLLAPSE | swtdr34mz | MPL-2.0 | https://github.com/swtdr34mz-afk/COLLAPSE | licenses/mpl-2.0-fab3dd6bda.txt | `25fb42a131fe2dbc82c66f21fda8b032512c07d237078a9ab626735d1e68a00c` |
| Mumble | Kiryl Dziamura | GPL-3.0 | https://github.com/kdziamura/fm1-mumble | licenses/gpl-3.0-3972dc9744.txt | `38c29f20241ca4030f2e88062780c05fbf54c944d696e10de3a891571e5154a1` |
| mvane yard | Enkerli | GPL-3.0 | https://github.com/Enkerli/mvane-yard | licenses/gpl-3.0-3972dc9744.txt | `ff297bd4d685727f31c9287780ba7ee588403bbe48e21dc88df4aeafbb93fa64` |
| Mighty Arcade | Moby Pixel | MPL-2.0 | https://github.com/NickCulbertson/FM1-Mighty-Arcade | licenses/mpl-2.0-fab3dd6bda.txt | `c279e33b6aeaae21258d26ed95774d97f98766e499a14532a1b7421ead13a7a4` |
| A22 | A22 | MIT | https://github.com/abektes/a22 | licenses/mit-73e2a53875.txt | `163ed8bd3f1ac83982df208b523646b2343f57a0f1aae1a98eb96234368a400c` |
| PROBLEM 6 | swtdr34mz | MPL-2.0 | https://github.com/swtdr34mz-afk/PROBLEM-6 | licenses/mpl-2.0-fab3dd6bda.txt | `9c03b434ca9714c3b3e9a1676d68e719879d738956c66995a2512ff587421398` |
| RDPNO | R-Jeb | GPL-3.0 | https://github.com/R-Jeb/rdpno-fm1 | licenses/gpl-3.0-3972dc9744.txt | `027b012336afd35d65aeb1dc6f8acaf4e8aba17e08f66d6cb9d0e8aea1e576a4` |
| bgirl-fm1 | Doug Smith (dougbtv) | GPL-3.0 | https://github.com/track-forge/bgirl-fm1 | licenses/gpl-3.0-3972dc9744.txt | `358dbfb8d71bd7055bf30773863fdb5dc9dad6e21a9440bd3d7270d29b2b0739` |
| FM1 Pocket Tutor | Wellington Saam | GPL-3.0 | https://github.com/wellingtonsaam/fm1-pocket-tutor | licenses/gpl-3.0-3972dc9744.txt | `628e596a6f06d1059f8eff875f64bca0275d49cbdb7f96b25610755b389893a1` |
| BRUSSELS | Piknik Elektronik | GPL-3.0 | https://github.com/fadyOne/brussels-fm1 | licenses/gpl-3.0-3972dc9744.txt | `b39af5847ddeb097e4fcbe46ab9f7e6335dc6c49da00a599b32f90fb31c70c03` |
| DØG-5 | ZIGGY (DØGS) | GPL-3.0 | https://github.com/vincentzsk-prod/dog5 | licenses/gpl-3.0-3972dc9744.txt | `6ffb7d421f4032d3c397564dfaf115c9003ca46c37aaf5bc7091637d50bf9aa6` |
| GWAAN-1 | FEDLIC TOKYO | MIT | https://github.com/fedlic/fm1-gwaan1 | licenses/mit-4d5aff29a9.txt | `d8f138555d8d9e316ea6b757dedb357acd214970955c68cc7a7a8cf380c8c9b9` |
| Nano Freak | Virus Installer | GPL-3.0 | https://github.com/Virusiinstaller/nano-freak-fm1 | licenses/gpl-3.0-f891e12d75.txt | `11d63b2697043927e82445ce681bdd8b6f466015c7bdbf70c214c26bbe80c1ec` |
| KickSide SideKick | Kyle (kjs4discovery) | GPL-3.0 | https://github.com/kjs4discovery/kicksidesidekick | licenses/gpl-3.0-3972dc9744.txt | `ba70e1c02e276ecc1673330899200a38b5d688d0cffabaec88be9c374151dfad` |
| P-Vox | Hans Volt | GPL-3.0 | https://github.com/HanzVolt/P-Vox | licenses/gpl-3.0-3972dc9744.txt | `88eaac0e97bbe1f7c91cc1f32d3a2ff74bc82a4a915bc2ee9d7797b2d8759e25` |
| BoopBox | Josh McFarlin | GPL-3.0 | https://github.com/Josh-McFarlin/boopbox | licenses/gpl-3.0-3972dc9744.txt | `f59455dfe8b9199cbfe2e0a6438e149a865d3b45d1b7ec385818f3534adff271` |
| BAILE | saulofilho | GPL-3.0 | https://github.com/saulofilho/baile-fm1 | licenses/gpl-3.0-3972dc9744.txt | `fd0c26fcc2f00934b119f06daa2863526fde5e0f1b02907cded67973173eb966` |
| OpenVALive | Tom-Rfid | MIT | https://github.com/Tom-Rfid/OpenVALive_FM-1 | licenses/mit-57bcf2c3cd.txt | `a09380fcaf0d0b87a4098b5de56ab0de9bf04c7b26b0ad4529d80cdab8b6ddd3` |
| RAVE FM 2 | Maxime | GPL-3.0 | https://github.com/MorrisKraken/ravefm2 | licenses/gpl-3.0-3972dc9744.txt | `b43f7b4bdcae43d4eb9fc51f3870c2d7b32f3db642012384bcffb796020e38e8` |
| GABBERKIX | Presethead | GPL-3.0 | https://github.com/ejtb76/gabberkix | licenses/gpl-3.0-3972dc9744.txt | `6e923c24f49999cf6f7ac6c4b73eafa38b5c3545979d9b66e8fcef1d13352b34` |
| Obscura Line | MammothCheese | GPL-3.0 | https://github.com/MammothCheese/obscuraline | licenses/gpl-3.0-3972dc9744.txt | `3f965273d8e7684b71b4c475f7ce2ab246e6a0c4eb99501e5d0c33600f7bdfe4` |
| Zodiac | CU_STE | GPL-3.0 | https://github.com/stephencummins/fm1-zodiac | licenses/gpl-3.0-3972dc9744.txt | `3d511c5a6263d2695e9f1e1dd20e67b64ad43427ecd0ec86f52a849d99919eca` |
| FMY262 | Mr. Tracy Evans | GPL-2.0 | https://github.com/jpark-spec/fmy262 | licenses/gpl-2.0-189b1af95d.txt | `c79c4e72745f51b8c9db0ae867814b485ad905e6aa3a188c1ba6d5fb1a71089b` |
| RAND | swtdr34mz | MPL-2.0 | https://github.com/swtdr34mz-afk/RAND | licenses/mpl-2.0-fab3dd6bda.txt | `aabb4f08ab07ceb1cdf09f8e340dab871a9917f63473d5e8752fc48a0c5eff56` |
| FM-1 Again | PolarPatch | GPL-3.0 | https://github.com/PolarPatch/FM-1-Again | licenses/gpl-3.0-3972dc9744.txt | `7032d7187ed5bf1b4691aed1bc9529d1223d013e07f8b7f43a64c4364aeb1d6a` |
| STACK | Maker Hip (Hippie Maker) | MPL-2.0 | https://github.com/perawoga2-coder/stack | licenses/mpl-2.0-fab3dd6bda.txt | `0f2f1516a2bbcb6c60f9f7f9846dca4206f48cc697f4df88e99ace2355027920` |
| After Images | TheGrizard | MPL-2.0 | https://github.com/TheGrizard/After-Images | licenses/mpl-2.0-fab3dd6bda.txt | `af829814a7ff06533ee9c69a998273257f9470652abeb5fefdee57d45baf8332` |
| Telegram 101 | Big Beat Studio | GPL-3.0 | https://github.com/TexasRADIO/telegram-101-fm1-firmware | licenses/gpl-3.0-3972dc9744.txt | `e159f733921070f0539aefbcd716266503ca359c6ec8cb131b068f6764a5fa09` |
| FREITAKT | StripedBear | GPL-3.0 | https://github.com/StripedBear/freitakt | licenses/gpl-3.0-3972dc9744.txt | `07cd01779d8db735c09171fe8be1ef091e6f3b643a138e430db795e0eefbee6c` |
| MONSUN | swtdr34mz | MPL-2.0 | https://github.com/swtdr34mz-afk/MONSUN | licenses/mpl-2.0-fab3dd6bda.txt | `7b86cea868f35c344c2805fa5e01d296dc0cdba6830a0c0b6c8c773331d9ab64` |
| FM1-Hero | mlwilki | GPL-3.0 | https://github.com/mlwilki/FM1-Hero | licenses/gpl-3.0-3972dc9744.txt | `a84fec3537d2711c8e381d6e8e238e51dabb7e19c648fc4e78330f636150061e` |
| BA-55 | swtdr34mz | MPL-2.0 | https://github.com/swtdr34mz-afk/BA-55 | licenses/mpl-2.0-fab3dd6bda.txt | `d9bba970879aaf5e4145366c25cf6b6f22ce1bed5834ef4f5f81d8d0124b7c90` |
| Modular One | Alexis Arakis (Bungle Society) | GPL-3.0 | https://github.com/bunglesociety/modular-one | licenses/gpl-3.0-3972dc9744.txt | `927b5f02086695c66eae2e5150bc01df92b20dc920f601b11be46b84b9644eb8` |
| Modular Koi | Alexis Arakis (Bungle Society) | GPL-3.0 | https://github.com/bunglesociety/modular-koi | licenses/gpl-3.0-3972dc9744.txt | `078d8d01ed31bf012b019415fd56d75457c8e3d9d58c83ded68c2e017017ecd5` |
| Modular Compagnon FM-1 | Alexis Arakis (Bungle Society) | GPL-3.0 | https://github.com/bunglesociety/modular-compagnon-fm1 | licenses/gpl-3.0-3972dc9744.txt | `3226b0808e7ea61c5675177cec42f9b6b1a7f568e75ec45c78fdbb0735dca472` |
| Modular Landscape | Alexis Arakis (Bungle Society) | GPL-3.0 | https://github.com/bunglesociety/modular-landscape | licenses/gpl-3.0-3972dc9744.txt | `84c0f973c13df839cf834d34e4a063229bfcbb57dc9a6cbc34bf6af00301316a` |
| Aurora | Andrew D'Amelio | GPL-3.0 | https://github.com/andrewdamelio/aurora-fm1 | licenses/gpl-3.0-3972dc9744.txt | `48be8611ad200577314f2a705bb99f1184ff7d22e0f22fe9bdab331f2f7a90a4` |
| FIKH-S | swtdr34mz | MPL-2.0 | https://github.com/swtdr34mz-afk/FIKH-S | licenses/mpl-2.0-fab3dd6bda.txt | `70ad0a1af07a6f2387417df2dc731b4dd908dc71fd1f8508264770bc0b324614` |
| cozy-fm1-games | Gas (gaskb) | GPL-3.0 | https://github.com/gaskb/cozy-fm1-games | licenses/gpl-3.0-3972dc9744.txt | `c2b394fc3ef0e1835572acd2cc7bb4ee4280fc205f7473362e4dca44cabda74f` |
| FM1_GTA | mlwilki | GPL-3.0 | https://github.com/mlwilki/FM1_GTA | licenses/gpl-3.0-3972dc9744.txt | `87aa1bf9bd6e9c19e5949d24b38b6c612d37ae240353bfedba20e6b00a150307` |
| GARGOYLE | swtdr34mz | MPL-2.0 | https://github.com/swtdr34mz-afk/GARGOYLE | licenses/mpl-2.0-fab3dd6bda.txt | `e3c97dad28e8b5889d5203d847a7acc4e231105a7f3143873b93cc1d548a15ea` |
| FM1-GTA Multiplayer | mlwilki | GPL-3.0 | https://github.com/mlwilki/FM1_GTA_multiplayer | licenses/gpl-3.0-3972dc9744.txt | `1c876c8fdb7ab0ac5eea6151795692b9223ec1dea92c29157a04bbef16dcf4b5` |
| BBL JAM BOX | Blairy (blairysbeatlab) | GPL-3.0 | https://github.com/UnkleBlairy/BBL-JAM-BOX | licenses/gpl-3.0-3972dc9744.txt | `aa4182a2494d30491932caa55326718383e884f7675f6411500f77cc9afe709f` |
| Noeulim | Uendeligh | GPL-3.0 | https://github.com/Uendeligh/noeulim-fm1-source | licenses/gpl-3.0-3972dc9744.txt | `1b5c381806bf31a144d8840462815157999b9e9b965c649774ea81fbfb712cc5` |
| M-WORM | RAWJUNGLE | GPL-3.0 | https://github.com/RAWJUNGLE/M-WORM | licenses/gpl-3.0-3972dc9744.txt | `0629630fdb0df77ef4ab8dd86ce7d0c5644f13041e53050037bee435aa41d80a` |
| NYMA | Tentacle | GPL-3.0 | https://github.com/Tentacletunes/nyma | licenses/gpl-3.0-3972dc9744.txt | `9f87a29716e679b36d32fbc97d8dfe6a3127a345b64658139c003cbf8c5f0496` |
| VizardFM | Hadrien Jouet | MPL-2.0 | https://github.com/grownseed/vizardfm | licenses/mpl-2.0-fab3dd6bda.txt | `1fa1b5a0c4df21634c3c6eb54bc8a9854a6d25210b614d7dac0885b222abce2b` |
| REEL-1 | Ruben Bass | MPL-2.0 | https://github.com/rubenbass/fm1-reel1 | licenses/mpl-2.0-fab3dd6bda.txt | `95916f82fc265ba729333f5552b3fd47fee07156def991349563bae4715e0881` |
| fm1 firmware downloader | 1andesc | MIT | https://github.com/1andesc/fm1-firmware-downloader | licenses/mit-2be64aa5bb.txt | `770df321f994951bb0a4849ef41f64693f2162d821a2a8b6aa47b3819fd92f21` |
| kist | 78Hz | MPL-2.0 | https://github.com/78Hz/kist | licenses/mpl-2.0-fab3dd6bda.txt | `6aa095ba393e6c8dfff5926d4d9b2ac9f72de3a6d484af64f128334716e338ec` |
| JamesOS | aarongrando | GPL-3.0 | https://github.com/aarongrando/JamesOS | licenses/gpl-3.0-3972dc9744.txt | `59e23d91de1d961ecfbfbff57d2597b10bad234b2e8662a11175daf3567ca081` |
| Wild | abcdaniel | GPL-3.0 | https://github.com/abcdaniel/Wild | licenses/gpl-3.0-3972dc9744.txt | `8527498de8cf421d26983c5a520506b3497b46e18596c55ba5736600719159bf` |
| mono2k_nubo.mod | abajeau | GPL-3.0 | https://github.com/abajeau/mono2k_nubo.mod | licenses/gpl-3.0-3972dc9744.txt | `96d3bcb20c5dcdfcbfade628303cc6d746949cca3d3f6fbe5fc8fc1f47ecb57a` |
| fm1 sloop ui | admali777 | GPL-3.0 | https://github.com/admali777/fm1-sloop-ui | licenses/gpl-3.0-3972dc9744.txt | `fb69b4311790eb7ec09498be16ae2b71bd681840e221c0d8cfdb26fb5f9a2928` |
| dino synth | adriandomc | GPL-3.0 | https://github.com/adriandomc/dino-synth | licenses/gpl-3.0-3972dc9744.txt | `2a5624585c169c3f3d16f7b2c5c79e410a3fb9663ccc3407f4a883a71e2c1ccf` |
| music ReplicantFM1 | aivandelindt | GPL-3.0 | https://github.com/aivandelindt/music-ReplicantFM1 | licenses/gpl-3.0-3972dc9744.txt | `09287ef325f7180a6e8e3dd94913388ce875c9127613b3660bfb16fccbee613a` |
| fm1 emu_win | AlexanderSeel | MIT | https://github.com/AlexanderSeel/fm1-emu_win | licenses/mit-de303af17a.txt | `f4a07dce2d5fa9d01502e9476de363138490fe394c7939db343ebb423a2a6670` |
| cardbox | alex32125 | GPL-3.0 | https://github.com/alex32125/cardbox | licenses/gpl-3.0-3972dc9744.txt | `77f84c68592b58afe4ded57f35dbd92ccee53c6d65b5a9b04e59808b9944cbfd` |
| Felucca m vave fm1 firmware  | AlexPavAi | GPL-3.0 | https://github.com/AlexPavAi/Felucca-m-vave-fm1-firmware- | licenses/gpl-3.0-3972dc9744.txt | `6d6036aa660000e6c15fd01481926cccfe854362a9f25d9428e246b095c6f987` |
| dxsloop  | Alfredoclick | GPL-3.0 | https://github.com/Alfredoclick/dxsloop- | licenses/gpl-3.0-3972dc9744.txt | `acebbcc5f1f21bf1be9bc0c02612414656dc5a573110d685880a038578469d1b` |
| badgear os | alibros | GPL-3.0 | https://github.com/alibros/badgear-os | licenses/gpl-3.0-3972dc9744.txt | `b972d2b40c665e7fac5b6179d90918e8b5d2b4abe382d96e5fd6a83e70fbbaf9` |
| MT 4OX | altessproduction | GPL-3.0 | https://github.com/altessproduction/MT-4OX | licenses/gpl-3.0-3972dc9744.txt | `70daf196d1057145ee855715cc91bd45c384895d9a425ef0d51d7ae707b362a7` |
| stack fm1 | alwaro777 | GPL-3.0 | https://github.com/alwaro777/stack-fm1 | licenses/gpl-3.0-3972dc9744.txt | `2c971ad0f4c0d3330fb62b2c12f567c30305ab2ff7d6ceb6efd70c5fce5b0eee` |
| fm1 cartridge | andrerezemini | GPL-3.0 | https://github.com/andrerezemini/fm1-cartridge | licenses/gpl-3.0-3972dc9744.txt | `5a6a0843c868650dba6718cf85e43e719aec18c3dc5cc803c57c38b382158d4e` |
| sloop lab | andrerezemini | GPL-3.0 | https://github.com/andrerezemini/sloop-lab | licenses/gpl-3.0-3972dc9744.txt | `199829bb5b892feae9058158dfed7a137c83ec4d8dfc1223761be1f5614ad6a2` |
| frown of misery 1 | andiogenes | GPL-3.0 | https://github.com/andiogenes/frown-of-misery-1 | licenses/gpl-3.0-3972dc9744.txt | `4f49bcd582215b84d33a40574437610287ef4a573232be03b7073b53c3b06c2f` |
| OPQuencer | andrixb | GPL-3.0 | https://github.com/andrixb/OPQuencer | licenses/gpl-3.0-3972dc9744.txt | `11be0badbbf03c9006c4b3bbe4973133237fdcf796052546be4efe740f40cf41` |
| Felucca_test | angelannihilated | GPL-3.0 | https://github.com/angelannihilated/Felucca_test | licenses/gpl-3.0-3972dc9744.txt | `ec4624234a4daae89baed13da93f825b4ed03baf446816da3779e4697cc050d0` |
| FM 1 GrooveDeck | anonymousacademe | GPL-3.0 | https://github.com/anonymousacademe/FM-1-GrooveDeck | licenses/gpl-3.0-3972dc9744.txt | `2dbd156b5a813cfd48d80a7dfe46491ef47a2690b0a6447a3f826da5667dfda6` |
| skiff mem fix | ankitpaul9 | GPL-3.0 | https://github.com/ankitpaul9/skiff-mem-fix | licenses/gpl-3.0-3972dc9744.txt | `3626868db27fc4c12258b1f25bdfb4b72e5c58e5a15edf28e100d430f2a56f4a` |
| fm1 lila | apiel | GPL-3.0 | https://github.com/apiel/fm1-lila | licenses/gpl-3.0-3972dc9744.txt | `ae9c5cb320336fd74fbe5617b8c114c6603b0af8f15797c887ccfb5776c0c2f6` |
| FM 1 TripDeck | anonymousacademe | GPL-3.0 | https://github.com/anonymousacademe/FM-1-TripDeck | licenses/gpl-3.0-3972dc9744.txt | `a15f9a02e4781d3505512b2b094171de74deb35d8b4782abf794ccbcaee82dc8` |
| fm1 trax D PADKEY | AudrenThibault | GPL-3.0 | https://github.com/AudrenThibault/fm1-trax-D-PADKEY | licenses/gpl-3.0-3972dc9744.txt | `ae14c3594542808f1367927b8b382e4b7930a8ff68e540d2bb037513b07736e1` |
| fm1 firmware | ashtonwallen | MPL-2.0 | https://github.com/ashtonwallen/fm1-firmware | licenses/mpl-2.0-fab3dd6bda.txt | `ed79f691411f05ebcf66f6124c109b7b0b8aca5511323c2adb73953a76b94d0e` |
| FM1 Field | AveyCole | MPL-2.0 | https://github.com/AveyCole/FM1-Field | licenses/mpl-2.0-fab3dd6bda.txt | `1374fbd92c1851b5ef0895b424ef03833c882ffe546f55052627aff482af46dd` |
| sloop fm1 improvedSEQ | babage | GPL-3.0 | https://github.com/babage/sloop-fm1-improvedSEQ | licenses/gpl-3.0-3972dc9744.txt | `64c9dfa7e75312debeae01a7c96e4ad3801eaffff9c81cb76ece9c48daf0501d` |
| fm 1 | aviron3 | GPL-3.0 | https://github.com/aviron3/fm-1 | licenses/gpl-3.0-3972dc9744.txt | `fa9336e564c429777b651f90829fb31ebcb80f3449c804b9111f79aa03107cea` |
| entropy helios | behn1220 | MPL-2.0 | https://github.com/behn1220/entropy-helios | licenses/mpl-2.0-fab3dd6bda.txt | `fd366adb9113694c9b140c418bc76632597e62ed3dc4768d679086e0a39e9215` |
| hookology | bendawsonjr | GPL-3.0 | https://github.com/bendawsonjr/hookology | licenses/gpl-3.0-3972dc9744.txt | `afe0d841d0046d990551ca711835a7a624d7a177639330919e95547e1bf97313` |
| harmony director fm1 | benjaminglosser | GPL-3.0 | https://github.com/benjaminglosser/harmony-director-fm1 | licenses/gpl-3.0-3972dc9744.txt | `6298275f8ff48ea1fa8c81b57eb7ff10e28d1cb8e52006d8a6715c98b1987872` |
| UMBRA LIVE | benjamuels | GPL-3.0 | https://github.com/benjamuels/UMBRA-LIVE | licenses/gpl-3.0-3972dc9744.txt | `75a54cf113e8dc0e690f2cd6a4caa3b220700c3beb5425f11875030b00ef9047` |
| badboy | benna1985 | GPL-3.0 | https://github.com/benna1985/badboy | licenses/gpl-3.0-3972dc9744.txt | `049b62b6fa7a586af9da88603a21cc7a76630b44aa5b847b954db64fce3395d1` |
| Feluccampc | bigmarkelldavis-art | GPL-3.0 | https://github.com/bigmarkelldavis-art/Feluccampc | licenses/gpl-3.0-3972dc9744.txt | `5eb0cdb788bea421825f7dd479e0cb952cc2103cb4700d6a183a384de26edb9d` |
| dinghy bk40 | bk40-home | GPL-3.0 | https://github.com/bk40-home/dinghy-bk40 | licenses/gpl-3.0-3972dc9744.txt | `c1c959f38daaa6815859cb9390d08e6e5e78809bd75bbc00a4bfe903a6d52a79` |
| fm1 dock | bk40-home | GPL-3.0 | https://github.com/bk40-home/fm1-dock | licenses/gpl-3.0-3972dc9744.txt | `c36a7088cfbd98be55cf355f2da83754d6e94d6557570ac71754223a74409537` |
| Felucca | briwil | GPL-3.0 | https://github.com/briwil/Felucca | licenses/gpl-3.0-3972dc9744.txt | `61b1e97a9cf5f4a58c7bb3f4f99568bf96b80a8c95863107fd7116b91fba4756` |
| orbit | bryanf2311 | GPL-3.0 | https://github.com/bryanf2311/orbit | licenses/gpl-3.0-e57f1c320b.txt | `d289df7ea2f2f80774591040a7b5abf1dd0b8dcb05655fcd73541be89b5e4685` |
| Felucca Sog | burn-again | GPL-3.0 | https://github.com/burn-again/Felucca-Sog | licenses/gpl-3.0-3972dc9744.txt | `5fbd9fc232ac9decec54d138b3983296c847c0b148195226d698eb36ac4e561c` |
| fm1 mutant | bwatanabe | GPL-3.0 | https://github.com/bwatanabe/fm1-mutant | licenses/gpl-3.0-e57f1c320b.txt | `adc6b4fd918d2e91f493e508b36cd89ad446443fef533faba8e0dcc00fafdb20` |
| fm1 cowbell | C0DED00D | GPL-3.0 | https://github.com/C0DED00D/fm1-cowbell | licenses/gpl-3.0-3972dc9744.txt | `0587241a883ef864adc324583c8aaad3e0636e7b4e47e8fc641f2ba507307502` |
| fm1 chord | cagliostro1991 | GPL-3.0 | https://github.com/cagliostro1991/fm1-chord | licenses/gpl-3.0-3972dc9744.txt | `d09b84108914ed595e7e5b606fada05613b3291ed9112b49ed168fe23f463e9c` |
| setBfree drum fm1 | casionova | GPL-3.0 | https://github.com/casionova/setBfree-drum-fm1 | licenses/gpl-3.0-3972dc9744.txt | `7d6eb48e8dd8b2bbe2e4b36cabeaa97856af3d174601e1fb6430672ba7f9ed91` |
| Emerald YM | CaspiusLabs | GPL-3.0 | https://github.com/CaspiusLabs/Emerald-YM | licenses/gpl-3.0-3972dc9744.txt | `0ebf70db09e5cf5536bd9ea2924eb1ddbe244732de22ac8c469efb5439440e86` |
| NoteSorcery | catacombius | GPL-3.0 | https://github.com/catacombius/NoteSorcery | licenses/gpl-3.0-3972dc9744.txt | `2a47080c14038709f396447dfaf55b32686d818b0d0f348f212c2a7312431e57` |
| TILT FM | CDMGaming | GPL-3.0 | https://github.com/CDMGaming/TILT-FM | licenses/gpl-3.0-3972dc9744.txt | `c12a6c52ecab8ccd41c927ed0a126e677940cdb02a6287d15d92ddf66fc4827e` |
| outrigger | chadthornton | GPL-3.0 | https://github.com/chadthornton/outrigger | licenses/gpl-3.0-e57f1c320b.txt | `0622a752e8304777c042ccea0732ba023e1413baa6dbc8724576e2ec76de02e0` |
| sloop_salt | ChanceTheMaker | GPL-3.0 | https://github.com/ChanceTheMaker/sloop_salt | licenses/gpl-3.0-3972dc9744.txt | `f4866903ca3304a2c2c788ef6929d3bb0dcf8468c90b61495e038e97ffb1fa00` |
| fm1 boardwalk | charlesvestal | MPL-2.0 | https://github.com/charlesvestal/fm1-boardwalk | licenses/mpl-2.0-fab3dd6bda.txt | `3dcc8f772602f69a552576cd90f5464eb9ddba87654bdfa0bc2eb60aeb096e3d` |
| fm1 mocky | charlesvestal | GPL-3.0 | https://github.com/charlesvestal/fm1-mocky | licenses/gpl-3.0-3972dc9744.txt | `355af27379546d40cbe20a864fab658ccdcb3b4370f4ba9e6a226a2c40c5773d` |
| fm1 radio | charlesvestal | MPL-2.0 | https://github.com/charlesvestal/fm1-radio | licenses/mpl-2.0-fab3dd6bda.txt | `edac18cbb889dfd31729afba47b879e34d2e31c093edf6a422c783e6e6742247` |
| fm1 velocity | charlesvestal | GPL-3.0 | https://github.com/charlesvestal/fm1-velocity | licenses/gpl-3.0-3972dc9744.txt | `5227239c25dbb8a43fd16f3026afc2b7d6b7b6d0383cb319e40071a726f0284a` |
| orbit | claudehenchoz | GPL-3.0 | https://github.com/claudehenchoz/orbit | licenses/gpl-3.0-e57f1c320b.txt | `3e7e60bfb1103396b0647e431ccbf3f839c441183ed9e0331b84102ed38c99d4` |
| siren fm1.2 | cmkerns03-sudo | GPL-3.0 | https://github.com/cmkerns03-sudo/siren-fm1.2 | licenses/gpl-3.0-3972dc9744.txt | `adb5af9225ebf95a33f21203a75d6d65c8cb7bc71971b49bc3987b6097f56c90` |
| fm1 rocket os | cmlarsen | GPL-3.0 | https://github.com/cmlarsen/fm1-rocket-os | licenses/gpl-3.0-3972dc9744.txt | `b6ab7996efa3bbccb862d51fc7b6a21a6b3ec27b8391e4b5791e85ae8ef8d12a` |
| FM1 Atmosphere OS | codemtm | GPL-3.0 | https://github.com/codemtm/FM1-Atmosphere-OS | licenses/gpl-3.0-3972dc9744.txt | `6ba15645d00205efa3312191d003e42d5d9741d4378cc112447936e3bbd77227` |
| fm1 zed | cmlarsen | GPL-3.0 | https://github.com/cmlarsen/fm1-zed | licenses/gpl-3.0-3972dc9744.txt | `8554171636e79f1f3154a218401b2c2cc37e359833cfe61933e6061a21959234` |
| fm evergreen | Comradevergreen | GPL-3.0 | https://github.com/Comradevergreen/fm-evergreen | licenses/gpl-3.0-3972dc9744.txt | `bae71d8a0c47bf9f75c2c8113376db84c0c457b8d654c86c15e90b5c96c81cec` |
| lowtide fm1 | Cosmo-K-444 | GPL-3.0 | https://github.com/Cosmo-K-444/lowtide-fm1 | licenses/gpl-3.0-3972dc9744.txt | `d3e848daf101fcf2d59dba8ab35e8207b2e28cfacbd7e98dc9b14fe937824597` |
| fm1 betis mode | cotrino | GPL-3.0-with-FM1-SDK-exception | https://github.com/cotrino/fm1-betis-mode | licenses/noassertion-fe7344af68.txt | `e1ed23a7cdda6ead21a413723de3390cf4875dfc6e5f1a05285a3bc928dbca02` |
| or b 1 | considrew | GPL-3.0 | https://github.com/considrew/or-b-1 | licenses/gpl-3.0-e57f1c320b.txt | `39943b86141ba8521a3db6b113618ecff6dd20fb26be1fe07bda8cb84af19e13` |
| fm1 clk320 probe | curist | GPL-3.0 | https://github.com/curist/fm1-clk320-probe | licenses/gpl-3.0-3972dc9744.txt | `b57259c7eb6277000f0e3cdd272d2fcaaea98451c7f28bfa60dc121a5b63820f` |
| fm1 qchord | Cyder465 | GPL-3.0 | https://github.com/Cyder465/fm1-qchord | licenses/gpl-3.0-3972dc9744.txt | `ed37e857284a6aaed0907046edd7706e52a9a4485281e071ce1376a52e28bef1` |
| md one | d0pe1 | GPL-3.0 | https://github.com/d0pe1/md-one | licenses/gpl-3.0-3972dc9744.txt | `c5128b2e40a634d72543972f063bb7bb5e34fd85a202f042a409f11d50921976` |
| grind machine | DaFum | GPL-3.0 | https://github.com/DaFum/grind-machine | licenses/gpl-3.0-3972dc9744.txt | `b9b68bab3c7b92a3648395425e2bd81c53f96997a423b6e86f3cbd0a502574e6` |
| fm1 loom kids | DaGlitchBoy | MPL-2.0 | https://github.com/DaGlitchBoy/fm1-loom-kids | licenses/mpl-2.0-fab3dd6bda.txt | `0420b09c57de12689a7dc58a9d67b22de8edc1c9ca7f9afae40b0a01825c05dc` |
| phreak fm1 | dagnazty | GPL-3.0 | https://github.com/dagnazty/phreak-fm1 | licenses/gpl-3.0-3972dc9744.txt | `0a8e9205b2c52071a0adb9884d99d4ffea8dede5eb1bc0b013e52e5e40c68674` |
| MTvave 32 | dani-the-alien | MIT | https://github.com/dani-the-alien/MTvave-32 | licenses/mit-5e35c3238e.txt | `1038025aec6949d2e0e78e3f718cd02c9e48124ac511e46aa8ce03f81739056f` |
| fm1 insert coin | DarkHelmet67 | GPL-3.0 | https://github.com/DarkHelmet67/fm1-insert-coin | licenses/gpl-3.0-3972dc9744.txt | `a5149d3daca2e0791fb48b3ef39527447b7c8d2fef8916dc2aa70c3227517132` |
| fm 1 impressionism | darrenjaworski | GPL-3.0 | https://github.com/darrenjaworski/fm-1-impressionism | licenses/gpl-3.0-3972dc9744.txt | `61377df1b57049aa0741b06a2f8b7f3f578e2e0230d7c602d7deeb12317c60a7` |
| haunted fm1 | davidpryan | MIT | https://github.com/davidpryan/haunted-fm1 | licenses/mit-82df9e8c01.txt | `4bbcd30c73a0f721bf53dcf4339892b78a9c2e14d876743642313daf4dc7bd9f` |
| witchbox | davidpryan | GPL-3.0 | https://github.com/davidpryan/witchbox | licenses/gpl-3.0-3972dc9744.txt | `35d72fba307ef578b19c56077e88020a1c694402dc8b0060e221be03d04afd83` |
| FeluccaVolca | daviroque | GPL-3.0 | https://github.com/daviroque/FeluccaVolca | licenses/gpl-3.0-3972dc9744.txt | `6195fef4a00bd53bf1970f32ed410254ab8ee9f8020851c25e1ca416dceeeda8` |
| Selva1 | deabrewcontato-code | GPL-3.0 | https://github.com/deabrewcontato-code/Selva1 | licenses/gpl-3.0-3972dc9744.txt | `cd4b8f82764beb3c71d065805c43cbba6c4217ab7b2607cceaf88cf0d0cf2461` |
| Jean Michel | debmasta | GPL-3.0 | https://github.com/debmasta/Jean-Michel | licenses/gpl-3.0-3972dc9744.txt | `eaba9821f26a1d4a2d2b6de781fc0281e0cebf4a03dae3d892ef3949e213ed05` |
| clipper_for_EWI | deepblue0369 | GPL-3.0 | https://github.com/deepblue0369/clipper_for_EWI | licenses/gpl-3.0-3972dc9744.txt | `d1382571b90bc4fc06bb33f290f6998c874debc11eb227ea86e06cc11d0dd038` |
| X0X HARDER | deluded | GPL-3.0 | https://github.com/deluded/X0X-HARDER | licenses/gpl-3.0-3972dc9744.txt | `66a01a32764e2b73e84bd6ec1956e167f0d38107fdb4ce93e8508a747cc502d7` |
| cyberdeck fm1 | devan78 | GPL-3.0 | https://github.com/devan78/cyberdeck-fm1 | licenses/gpl-3.0-3972dc9744.txt | `8d74002cb4246221045fa65fe75f6969ec75e2ecf594c708ff0da5e9af609b05` |
| BOP 1 | devrvega | GPL-3.0 | https://github.com/devrvega/BOP-1 | licenses/gpl-3.0-3972dc9744.txt | `e53987be60abe2b54c536f1d14b7993bde4641b437fcb4f66af960c38749bc98` |
| CRT 4 | devrvega | GPL-3.0 | https://github.com/devrvega/CRT-4 | licenses/gpl-3.0-3972dc9744.txt | `f9e7ab5575fdf212f03a9c147909754c736fd6515589fef44d8e2317d2056ba8` |
| LCD 4 | devrvega | GPL-3.0 | https://github.com/devrvega/LCD-4 | licenses/gpl-3.0-3972dc9744.txt | `a6b075028ed6241f97ee2ba83d981d5444bad76e88f7819fbbba5b467be44915` |
| SEQ 4 | devrvega | GPL-3.0 | https://github.com/devrvega/SEQ-4 | licenses/gpl-3.0-3972dc9744.txt | `c6b9d7c485aca697527dc6dfac508397a191ab76af178f76b668b37b64d42107` |
| fm1 agent console | domjancik | MIT | https://github.com/domjancik/fm1-agent-console | licenses/mit-e815ead0f9.txt | `c696aec1341f09e608fe36557bd38bbb9dc67edfce20f3d6cfeaf081ab6fe15e` |
| furybox | doug-parks | GPL-3.0 | https://github.com/doug-parks/furybox | licenses/gpl-3.0-3972dc9744.txt | `6f833dbee346f0cfee72109a24424fbae17548df07a7fc2364192165f4100aab` |
| abrams | drbscl | GPL-3.0 | https://github.com/drbscl/abrams | licenses/gpl-3.0-3972dc9744.txt | `538adea507d4f876b8af220aae6ecf80d3457a78e330fb6813c8c3af3573e019` |
| fmini 1 | duncanwadsworth | GPL-3.0 | https://github.com/duncanwadsworth/fmini-1 | licenses/gpl-3.0-3972dc9744.txt | `8fc86493d95aa2f749581fc7e816a3d94b0617800035e68541a090ad182fd4f2` |
| fm1 loom | durutti320 | GPL-3.0 | https://github.com/durutti320/fm1-loom | licenses/gpl-3.0-3972dc9744.txt | `15c823c9b0033a088e13737d50d3520f0b812ae352bc9f8d829926760135cea9` |
| function acid fw | Electro-Dig | GPL-3.0 | https://github.com/Electro-Dig/function-acid-fw | licenses/gpl-3.0-3972dc9744.txt | `b976bfa367b7e4625489ada0503008610314846d296a89f7baa2f3350d1a88bd` |
| Felucca RDX | easyhard007 | GPL-3.0 | https://github.com/easyhard007/Felucca-RDX | licenses/gpl-3.0-3972dc9744.txt | `60bf078d1f98c452807e6f9ad5822bd7b367efbd257b1c80171fa735cd34e42f` |
| TeenTaal FM1 | ELENICK97 | Apache-2.0 | https://github.com/ELENICK97/TeenTaal-FM1 | licenses/apache-2.0-c71d239df9.txt | `16270b822461deb8820602d3b18410e3408e521cae5b24a3ece44da7d8f36068` |
| BLOPY | EmEmArBee | GPL-3.0 | https://github.com/EmEmArBee/BLOPY | licenses/gpl-3.0-3972dc9744.txt | `3b87aab75780356c9d81134de2963005cb016fde900be5be9f5508c912f8c6a1` |
| fiendbox | emilystgeist | GPL-3.0 | https://github.com/emilystgeist/fiendbox | licenses/gpl-3.0-3972dc9744.txt | `391d09d4aace285b8e9a8cfcdee188f6ff75abc665c9318b25b75eb54d125fee` |
| beat it | epidex | GPL-3.0 | https://github.com/epidex/beat-it | licenses/gpl-3.0-3972dc9744.txt | `865bcd2b71ed578fd01b990cc2f039eef8a9bd574fccbe4e7a2ed51925761929` |
| bump it | epidex | GPL-3.0 | https://github.com/epidex/bump-it | licenses/gpl-3.0-3972dc9744.txt | `456f0249bff8f6efe49918a282ea451404c96a5fe8d855706f0a2b03ef4f0150` |
| Fm1dnbchatgpt | EremanSim | GPL-3.0 | https://github.com/EremanSim/Fm1dnbchatgpt | licenses/gpl-3.0-3972dc9744.txt | `7c927c06961a3b8be078ac2af931f971357d35952b51e7ac8d5e04ed1f21c11d` |
| ChoralRootj 6 | EremanSim | GPL-3.0 | https://github.com/EremanSim/ChoralRootj-6 | licenses/gpl-3.0-3972dc9744.txt | `ec84b99aac5b00e6a4d43bdaaf48ec804fe8930050a1581217683feb10bddb2b` |
| glitchbox | erikdevos | GPL-3.0 | https://github.com/erikdevos/glitchbox | licenses/gpl-3.0-3972dc9744.txt | `31c941b9773d6f3eb4c101b3a9e248aea3e55ed91a44093d7ba8e39928bf8221` |
| elias fm1 | Erkosan | GPL-3.0 | https://github.com/Erkosan/elias-fm1 | licenses/gpl-3.0-3972dc9744.txt | `ab960f25e76be12409d37fc1e51bb59a0b07c0e89052b6f3f7a20b823f834f92` |
| echofield fm1 granular | etyrnal | MIT | https://github.com/etyrnal/echofield-fm1-granular | licenses/mit-e2eda891db.txt | `98c615181952e3736e1d949edf9b5ee66b6b5c6464c040fb0292d568ad332e96` |
| alarusse | etopotemkin | GPL-3.0 | https://github.com/etopotemkin/alarusse | licenses/gpl-3.0-3972dc9744.txt | `7403eb4c3fb3bad00a9e56c5ea7dc3a13ab09cc16c88ccfc21a33d06fc6a72e7` |
| h1_etyrnal | etyrnal | MIT | https://github.com/etyrnal/h1_etyrnal | licenses/mit-73e2a53875.txt | `87419ab7c54beea79f5b6bda23adff3e95ce91852ea92c0459068536c7c1fe99` |
| dinghy | fabiomassimopasquazzi | GPL-3.0 | https://github.com/fabiomassimopasquazzi/dinghy | licenses/gpl-3.0-3972dc9744.txt | `645c812dccdbe7c687aae4a27095878b81fa6f1b3da31082ef95cc89329e7d3e` |
| fntsmg 1 | fantasmogenesis | GPL-3.0 | https://github.com/fantasmogenesis/fntsmg-1 | licenses/gpl-3.0-3972dc9744.txt | `528908f9a3d2849c55e5a117558c3569e401bed200d68561c902bcb97b4e2f13` |
| fmini 1 | fantasmoslam | GPL-3.0 | https://github.com/fantasmoslam/fmini-1 | licenses/gpl-3.0-f891e12d75.txt | `bb6073766c5b1116ffb13bebf8d73aecb74ae4b3f5caaf871eca9c91e32e69fd` |
| Felucca_custom | fbrenomoura | GPL-3.0 | https://github.com/fbrenomoura/Felucca_custom | licenses/gpl-3.0-3972dc9744.txt | `409e68f25de4ac7c2b9617b1b668ba2b5c0e5f55de881eecefae4c1f5899bbca` |
| juniper fm1 | fergroan-sketch | MPL-2.0 | https://github.com/fergroan-sketch/juniper-fm1 | licenses/mpl-2.0-fab3dd6bda.txt | `2e8e709fd93fa2425b4537a9c1d9410ad48af288419925c3e7df1981cc11bc2c` |
| tri6 fm1 | fergroan-sketch | MPL-2.0 | https://github.com/fergroan-sketch/tri6-fm1 | licenses/mpl-2.0-fab3dd6bda.txt | `a47c682f2a21aa5084d5f4ab4746e5e7482c1191cdc7e8b796dafb3935065987` |
| Felucca PR | fgunited | GPL-3.0 | https://github.com/fgunited/Felucca-PR | licenses/gpl-3.0-3972dc9744.txt | `dc433a2e9cae4e3f17931e898b0686668afe536b7d275afa8fa9c74c83e920ab` |
| universynth fm1 | futumixxx | GPL-3.0 | https://github.com/futumixxx/universynth-fm1 | licenses/gpl-3.0-3972dc9744.txt | `a2d3d131bc19979c0e6b923e07826f158ac8a64a4445707073d2303ff8b6ce34` |
| DekBass FM1 | g0rst | GPL-3.0 | https://github.com/g0rst/DekBass-FM1 | licenses/gpl-3.0-3972dc9744.txt | `5a030234746c8cb552014b249085ccfb4254af8e99c7fb38cc374c8064fa233d` |
| memetek fm1 | g0rst | GPL-3.0 | https://github.com/g0rst/memetek-fm1 | licenses/gpl-3.0-3972dc9744.txt | `5b50cf4e547505d35712061f97b2d382eea46bdde4dd9a9ccf579e1cea5ee2af` |
| VostockFM 1 | g0rst | GPL-3.0 | https://github.com/g0rst/VostockFM-1 | licenses/gpl-3.0-3972dc9744.txt | `be2ed6bd4562bb5553353043a9af130f7c9d1162834ea2a8fec292058d1120cf` |
| Fantasma | Gadlele | GPL-3.0 | https://github.com/Gadlele/Fantasma | licenses/gpl-3.0-3972dc9744.txt | `4bbd4416e25d9717ff166cfc7093a3ee716c5f41350be8543bc6aa37786ddffe` |
| patricktronics | gaumondp | GPL-3.0 | https://github.com/gaumondp/patricktronics | licenses/gpl-3.0-3972dc9744.txt | `86b5348a2c753169e83ee1536cf568f68053a2585894b861f36c481a5763b5bf` |
| fm1 dub | genkigenki | GPL-3.0 | https://github.com/genkigenki/fm1-dub | licenses/gpl-3.0-3972dc9744.txt | `37efb87ac91a332a64520aedded0db95209938c7866a68184162094c77f84cf0` |
| ReVo | gggguto | GPL-3.0 | https://github.com/gggguto/ReVo | licenses/gpl-3.0-3972dc9744.txt | `73308ff8f1bab7c6d9c36a0eb6a74e16c2b69a757ddcca559bf12411daab5736` |
| fm1 fomni for Astra | gglchrm | GPL-3.0 | https://github.com/gglchrm/fm1-fomni-for-Astra | licenses/gpl-3.0-3972dc9744.txt | `7cc55f23641491806c088766808b9c1f51dba09bca42a4a45b455d2dc022913e` |
| nature fm1 | Gorgonzola777 | GPL-3.0 | https://github.com/Gorgonzola777/nature-fm1 | licenses/gpl-3.0-3972dc9744.txt | `f09e0a7c9ae3828ecb561445a13f7c4d9d9c9c43db253dfaf349436864e59ff1` |
| Fruti | Gorwast | GPL-3.0 | https://github.com/Gorwast/Fruti | licenses/gpl-3.0-3972dc9744.txt | `d22b7f978ba6024096ed0157bb4a4e6f4ac9d0c4666fa633a548ad542263f2c2` |
| dabbl8 | grant-vine | GPL-3.0 | https://github.com/grant-vine/dabbl8 | licenses/gpl-3.0-3972dc9744.txt | `555af86f070bfa46575dea54635b9bd7b13b8da6205d7c2930c7b8680942c9a9` |
| FeluccaSEQ | GraphicHealer | GPL-3.0 | https://github.com/GraphicHealer/FeluccaSEQ | licenses/gpl-3.0-3972dc9744.txt | `882acab5f653a000ff0d35452fd74e53bd5b9e0961ff00df60abc9bbe44ca9bd` |
| fm1 minitrax | GuinanNo1 | MPL-2.0 | https://github.com/GuinanNo1/fm1-minitrax | licenses/mpl-2.0-fab3dd6bda.txt | `331a89483fbc5ac27d28bea8d6a6f89f82e1a715b9b3c1c27b9c5fbb209fe645` |
| Felucca COPY | haelmichdabro-alt | GPL-3.0 | https://github.com/haelmichdabro-alt/Felucca-COPY | licenses/gpl-3.0-3972dc9744.txt | `d50841e7aac757484eb0516b84379093f126c7b773e4ffe0e8dc82975b12189b` |
| GabberBuddy | gybe808-dotcom | GPL-3.0 | https://github.com/gybe808-dotcom/GabberBuddy | licenses/gpl-3.0-3972dc9744.txt | `7a0808ffbdc4fc0805f099d59d92f9b253bb6c3e5b49e0828c9ce1e17a9ed175` |
| form | HanzVolt | GPL-3.0 | https://github.com/HanzVolt/form | licenses/gpl-3.0-3972dc9744.txt | `5310ea91004bef2547e1cf5ed78972bab4d7a98d84ed4730f383a9788ad1a6fb` |
| fm1 emulator | HEATWAVS | MIT | https://github.com/HEATWAVS/fm1-emulator | licenses/mit-33fcf9730a.txt | `61755b43e6dad1080b0db84aad36972116be703fdf4ff910c5b2c8c1b4546e5b` |
| pro fm 78 | hamperj | GPL-3.0 | https://github.com/hamperj/pro-fm-78 | licenses/gpl-3.0-3972dc9744.txt | `2a54400dcb3c80925375ba64ff6be92c71bdf869b206f20fd93653bef96cd7f6` |
| sqrl 1 | hed0rah | GPL-3.0 | https://github.com/hed0rah/sqrl-1 | licenses/gpl-3.0-3972dc9744.txt | `0c18849602605061598f554e527b2f705bcc81f2052cd2404f6674b4393c9f0d` |
| bonbloop | henribon | GPL-3.0 | https://github.com/henribon/bonbloop | licenses/gpl-3.0-3972dc9744.txt | `f4ebc3637aecce1f6db01635ffc1b27167ede1cca23bec6e5c634af5dc885222` |
| obervave multi | HeyMoustache | GPL-3.0 | https://github.com/HeyMoustache/obervave-multi | licenses/gpl-3.0-3972dc9744.txt | `8fa7d12f7323f8630c71389c57aceb79f41d57649a4d06705881a077812869ce` |
| brutal fm | hiroikezawa | GPL-3.0 | https://github.com/hiroikezawa/brutal-fm | licenses/gpl-3.0-3972dc9744.txt | `6fcf5c16f3221a87581641935c4b373053cc746760d9d911e4ec94f3510c9661` |
| signal garden | hvemnd | GPL-3.0 | https://github.com/hvemnd/signal-garden | licenses/gpl-3.0-3972dc9744.txt | `5bb3ac1d9b2175e8f8422782f27551aebd23c8881bc7bb8e81807e7f963bae3c` |
| drift fm1 | I-am-MaxPower | GPL-3.0 | https://github.com/I-am-MaxPower/drift-fm1 | licenses/gpl-3.0-3972dc9744.txt | `cd71120f4cd0319afb0533aa80b5c1b886445fde60bb63cfc2ba9753b2341714` |
| spooky stable v2 | hvemnd | MPL-2.0 | https://github.com/hvemnd/spooky-stable-v2 | licenses/mpl-2.0-fab3dd6bda.txt | `d08e63f908181b4c4cf106113c4c79fbc1de73cd5eab6a3e44d6d32cb7c6bc84` |
| CoralFlowerRemix | iamweswebb | GPL-3.0 | https://github.com/iamweswebb/CoralFlowerRemix | licenses/gpl-3.0-3972dc9744.txt | `293257dc9b790c25b29a5e12492b407d29f1ac9ab4de8ef97b3489879d3f45c1` |
| FM1 Firmware1 | iamweswebb | GPL-3.0 | https://github.com/iamweswebb/FM1-Firmware1 | licenses/gpl-3.0-3972dc9744.txt | `ae244bf3048b5d5f1d457b56c4adb59ecb8e700dd3de05a32025adfb967893ba` |
| trireme_fm1 | ignis32 | GPL-3.0 | https://github.com/ignis32/trireme_fm1 | licenses/gpl-3.0-3972dc9744.txt | `9e7028d1d65398aa6d7f2c883a95b6dbe7ded4f0cbaaf88197c81684d347fded` |
| typhoon_fm1 | ignis32 | MPL-2.0 | https://github.com/ignis32/typhoon_fm1 | licenses/mpl-2.0-fab3dd6bda.txt | `403876d786471ccfba75ddb81050c038fa8bb8df04b563c81b363a4321d4823b` |
| fm dub | imijes | GPL-3.0 | https://github.com/imijes/fm-dub | licenses/gpl-3.0-3972dc9744.txt | `b23f95c40ab9ba9e3f3a1dbfc30f7f693d7ebe323b613c0f87d7b433048c741f` |
| bongo cat studio | ImpossibleKnot | GPL-3.0 | https://github.com/ImpossibleKnot/bongo-cat-studio | licenses/gpl-3.0-3972dc9744.txt | `6796ac71b56b2bffbd35a18ee6df5a0e8010ee9a16714c9c64a716b10c6c3a39` |
| siren fm1 | isod89 | GPL-3.0 | https://github.com/isod89/siren-fm1 | licenses/gpl-3.0-3972dc9744.txt | `63ad5438c71448333c8397abc88316e65fc53af4f7f7fff0d523db9ac80d1e7b` |
| yanfei | izumoe | GPL-3.0 | https://github.com/izumoe/yanfei | licenses/gpl-3.0-3972dc9744.txt | `c8f57ec046df8e00bd523dd9ebbdce59f92224ad1862aea1b6fa1f0d36122b8e` |
| InfeKt FM1 | j0kerpack | GPL-3.0 | https://github.com/j0kerpack/InfeKt-FM1 | licenses/gpl-3.0-3972dc9744.txt | `73daeea70702490f637a3278dfeeab881a9c8304ed5aaa69be443bda8d58db02` |
| Anthem | jaak-stjaaques | GPL-3.0 | https://github.com/jaak-stjaaques/Anthem | licenses/gpl-3.0-3972dc9744.txt | `ce18d35eb1e3b6fc731c5bbd7a68a40061c9b2d2058bf27a7e17e516b4038217` |
| Beachcomber | jaak-stjaaques | GPL-3.0 | https://github.com/jaak-stjaaques/Beachcomber | licenses/gpl-3.0-3972dc9744.txt | `34ed1b5ee50cc1d385b82cecd9442616421922051f64b860cc038fc452291553` |
| Endless Memory | jaak-stjaaques | GPL-3.0 | https://github.com/jaak-stjaaques/Endless-Memory | licenses/gpl-3.0-3972dc9744.txt | `6d7e08ecb611b14786224fe48f457b6ba2866f29d6d5d60ecf2b1a3e9d8720fa` |
| Knots | jaak-stjaaques | GPL-3.0 | https://github.com/jaak-stjaaques/Knots | licenses/gpl-3.0-3972dc9744.txt | `689498ac9ba2a3a3425ac33f2b85f46ee2d972ecea7a634685e26a261e40c3b6` |
| Plumb | jaak-stjaaques | GPL-3.0 | https://github.com/jaak-stjaaques/Plumb | licenses/gpl-3.0-3972dc9744.txt | `46a2372367952fc44626c78681555272be8add84cd00d7e646b6b72ac201b108` |
| moondaw fm1 | jaeggerr | GPL-3.0 | https://github.com/jaeggerr/moondaw-fm1 | licenses/gpl-3.0-3972dc9744.txt | `47b9e58ac3a6b3b4796c9aa3fffecd1b3375cb5c53ceebc119ffc1d34c55cc13` |
| fm1 studio tess | jamesusmusic | GPL-3.0 | https://github.com/jamesusmusic/fm1-studio-tess | licenses/gpl-3.0-3972dc9744.txt | `df365bfcf5d7736a1c2fc12b7e8aa05db31e3ea8806b46388874e97a61a029b8` |
| Felucca Meow | JB-Interactive | GPL-3.0 | https://github.com/JB-Interactive/Felucca-Meow | licenses/gpl-3.0-3972dc9744.txt | `a4ebc4b2cddbd2bead422e9d7f5b8dcffd92d3cd73fb8987de75b1c522b1d2c8` |
| jazzy | jazzyrhythmer | GPL-3.0 | https://github.com/jazzyrhythmer/jazzy | licenses/gpl-3.0-3972dc9744.txt | `bc2a97219635380ac8e4fd28bc471dd7a8cf088fe8cab26d84ee6a9902f652fd` |
| Felucca test | jbpaudio-rgb | GPL-3.0 | https://github.com/jbpaudio-rgb/Felucca-test | licenses/gpl-3.0-3972dc9744.txt | `9bfdc53ad8a9c9fe05dfe590ffa61859878f0197fe1744683a514b89ab8f7106` |
| skiff for MIDI drumpads | jc3k | GPL-3.0 | https://github.com/jc3k/skiff-for-MIDI-drumpads | licenses/gpl-3.0-3972dc9744.txt | `2f91e6f3bbcfb9a1979d8164c61210f595346c9701985248b58bfdc5035c106b` |
| nerd pocket | jconde007 | MPL-2.0 | https://github.com/jconde007/nerd-pocket | licenses/mpl-2.0-fab3dd6bda.txt | `6c024cbad395364f0a351ae18ca6545e6bbf9eab9c9619e1cb0451dc3f228083` |
| AETHER FM1 | jeanlucmouton30-jpg | GPL-3.0 | https://github.com/jeanlucmouton30-jpg/AETHER-FM1 | licenses/gpl-3.0-3972dc9744.txt | `cd5ff09d8ae5bfcd50e83537d8da8a62f4c4d91e22712a55c695d5777bf15d6a` |
| dwnlo | jeffwebb-to | GPL-3.0 | https://github.com/jeffwebb-to/dwnlo | licenses/gpl-3.0-3972dc9744.txt | `3c19e94a32a0bff2050667ffa3dc51fb79e2972baf2931ce6dd0bd7f077f3126` |
| dub fm1 | jmfk | GPL-3.0 | https://github.com/jmfk/dub-fm1 | licenses/gpl-3.0-3972dc9744.txt | `81c8777e19b301a44b007fabeb471dd46bda5c7894d99bcceabe365d5a5cedc9` |
| fm1 solina | jmaccs | GPL-3.0 | https://github.com/jmaccs/fm1-solina | licenses/gpl-3.0-3972dc9744.txt | `39e3be746a727cc0f7833066469ec7b47f76293df0949bd28f841149d0a7ae66` |
| USB | jmfk | GPL-3.0 | https://github.com/jmfk/USB | licenses/gpl-3.0-3972dc9744.txt | `9a2a0e7b441aba846f762f02e0fa471312f7746fa98dd82889c2cebaf0691f6c` |
| FM1 NTT | joashchee | MIT | https://github.com/joashchee/FM1-NTT | licenses/mit-6ad7d6ab63.txt | `8edf914f63306b12cdcddd0d82a5c06f8d2fcbdac6ecb0fdc692ab665f9b8d58` |
| melisma fm1 | joelio | GPL-3.0 | https://github.com/joelio/melisma-fm1 | licenses/gpl-3.0-3972dc9744.txt | `90beab995802d26149c21ada5fb154d5cee7c1010adbf1af9f8c6ea3b663bf05` |
| tinsel fm1 | joelio | GPL-3.0 | https://github.com/joelio/tinsel-fm1 | licenses/gpl-3.0-3972dc9744.txt | `4713dc831b8d6d7843ed767a489994ae0f7dcac3175d62a8654adf787a28f0fd` |
| zombie fm1 web | Joolo09 | MIT | https://github.com/Joolo09/zombie-fm1-web | licenses/mit-9a6b7188d6.txt | `89bde89379392d21cb23f700c31832f61bc99cf84ca3510604bb69565b509194` |
| noct fm | Joolo09 | MPL-2.0 | https://github.com/Joolo09/noct-fm | licenses/mpl-2.0-fab3dd6bda.txt | `cddcd72f144a68e4cd31d3439d3ff99f3cbdacbb5fb2d7330e474a95e8d024e4` |
| MODFM1 | JoshCowley | GPL-3.0 | https://github.com/JoshCowley/MODFM1 | licenses/gpl-3.0-3972dc9744.txt | `153a8747d621d29d05262be0cb01b6b16336c67a8dd2af42915e3c8be73e02c1` |
| Double Rainbow | joshbartlettband-web | GPL-3.0 | https://github.com/joshbartlettband-web/Double-Rainbow | licenses/gpl-3.0-3972dc9744.txt | `d1b8b5b8b0dde92c2f6865c390e75307089ce7e9dab37fd13c48b9077052eead` |
| sardab | jrdntnnr | GPL-3.0 | https://github.com/jrdntnnr/sardab | licenses/gpl-3.0-3972dc9744.txt | `f8eaf0b27c35ecc9ded8e319d7a977a3f8615275ec2c3cb4d44b9ed1e939620d` |
| fm_lab | jsmith13 | GPL-3.0 | https://github.com/jsmith13/fm_lab | licenses/gpl-3.0-3972dc9744.txt | `450c2e05440af4843af9b51cd1defc49eacce05bc5bd78b8b0367141effebd5d` |
| wt_lab | jsmith13 | GPL-3.0 | https://github.com/jsmith13/wt_lab | licenses/gpl-3.0-3972dc9744.txt | `0826d014dc2c29dd4435143a884855da8234a54de9247aa85fcc232ca96fb837` |
| fm1 harmonica | jsopdebeeck | MPL-2.0 | https://github.com/jsopdebeeck/fm1-harmonica | licenses/mpl-2.0-fab3dd6bda.txt | `1e3c53809696caeb934261764ea0abfc72f7946a83bcc0ee7ecb22abdb596600` |
| mrc synth | JulesMarecaille | GPL-3.0 | https://github.com/JulesMarecaille/mrc-synth | licenses/gpl-3.0-3972dc9744.txt | `8928224f692cdd1cd975c6d8073f137485581d332b3ed6b13b2b1ffc292a54d1` |
| fm1 finton | justynroberts | GPL-3.0 | https://github.com/justynroberts/fm1-finton | licenses/gpl-3.0-3972dc9744.txt | `1f52ec1ddb8d303072445476ea236e8c7b2aa14d778983694148b543f7512bb7` |
| FM2000 | jukejutsu | GPL-3.0 | https://github.com/jukejutsu/FM2000 | licenses/gpl-3.0-3972dc9744.txt | `6c34e604517386be6c822d8194723fab8ff02270b07c7fb2f4200e4166034c8a` |
| Felucca | kazazaraza | GPL-3.0 | https://github.com/kazazaraza/Felucca | licenses/gpl-3.0-3972dc9744.txt | `24c09fee605a84699b18557ab4718f7a87c33a200893da66c25f5d4e2bcc9197` |
| reggae os | KemstheSage | GPL-3.0 | https://github.com/KemstheSage/reggae-os | licenses/gpl-3.0-3972dc9744.txt | `f3d2141e47c680a0c1454083759791bf722412d0239c3f9dc9581529bf3a12b7` |
| Ravel FM1 | Kenneth-Rakentine | GPL-3.0 | https://github.com/Kenneth-Rakentine/Ravel-FM1 | licenses/gpl-3.0-3972dc9744.txt | `856dedf9ccfb121f72a2a61fee793c0f1d048be45428b2e6239a8b30379d37c1` |
| crawl | keuller-clone | GPL-3.0 | https://github.com/keuller-clone/crawl | licenses/gpl-3.0-3972dc9744.txt | `69b7d278466c2a1fa23a4a585eb05ff336c4cfb9b3ff3368d822387ef7c49272` |
| saadet | keremimo | MPL-2.0 | https://github.com/keremimo/saadet | licenses/mpl-2.0-1f256ecad1.txt | `593632e0699163fef3df6d498b65a1f869c7daa726f149f6c503d383e73f5052` |
| fm1 x0x poly | kevlar42 | GPL-3.0 | https://github.com/kevlar42/fm1-x0x-poly | licenses/gpl-3.0-3972dc9744.txt | `29da42f0dcbeeff6429f4bfc56f114ac819519a96198377cb3a89ab4f775e0fb` |
| fm1 x0x acultur8 | keyboy250 | GPL-3.0 | https://github.com/keyboy250/fm1-x0x-acultur8 | licenses/gpl-3.0-3972dc9744.txt | `1d166b2db82f5013e621dd2e08c5833d7ddf30ec28bd32420da7405ed39bec9e` |
| nova fm | keyranova | GPL-3.0 | https://github.com/keyranova/nova-fm | licenses/gpl-3.0-3972dc9744.txt | `f968d0af5ba9557c1f8d50b7abd73995cc9d39d53914f67cc114057844d2e0b7` |
| SynthMaven | KingXeryus | GPL-3.0 | https://github.com/KingXeryus/SynthMaven | licenses/gpl-3.0-3972dc9744.txt | `e52a2c132c78c93ec5c635447cbd22a6cfc402eb9d51531cd5a74f447b202be8` |
| fm1 deal or no deal | Kiwi3p | GPL-3.0 | https://github.com/Kiwi3p/fm1-deal-or-no-deal | licenses/gpl-3.0-3972dc9744.txt | `de91ffc5b3c147db8cac702cfa46c6d6b9f64e5b2257569cfcae0fcd9f9a2982` |
| Bluetooth control multi firmware m vave fm1 fm1 emu | Koolkatze | MIT | https://github.com/Koolkatze/Bluetooth-control-multi-firmware-m-vave-fm1-fm1-emu | licenses/mit-de303af17a.txt | `747c3a9537cf782ab19619a1b7d97072a6838080a7c068abe9c5e111153c8e9f` |
| ko bass | kosmar | GPL-3.0 | https://github.com/kosmar/ko-bass | licenses/gpl-3.0-3972dc9744.txt | `ccb0213c4b7adc079fcf7620e77bd6eb5d9391438a6f65fc647d4cf4101cbd24` |
| ko dub | kosmar | GPL-3.0 | https://github.com/kosmar/ko-dub | licenses/gpl-3.0-3972dc9744.txt | `9f5f613fa18cabc40f8c28750dc04222db8d59711904b52fb73852ef70d762d8` |
| ko funk | kosmar | GPL-3.0 | https://github.com/kosmar/ko-funk | licenses/gpl-3.0-3972dc9744.txt | `efb7730e9f3c62cc5f77e8c7c0a7ca7a15c0ecd8dd5e1487d7fcdc88bd4e462f` |
| ko hiphop | kosmar | GPL-3.0 | https://github.com/kosmar/ko-hiphop | licenses/gpl-3.0-3972dc9744.txt | `7f149a4e762e055455507a4446f79140eb9a2f782376fa829171e3fc52ba72e5` |
| ko house | kosmar | GPL-3.0 | https://github.com/kosmar/ko-house | licenses/gpl-3.0-3972dc9744.txt | `2d8920099e5387e2fbeff75b096983dcb18a9fd4d731d13a6e58f9e97e041201` |
| ko hvypsy | kosmar | GPL-3.0 | https://github.com/kosmar/ko-hvypsy | licenses/gpl-3.0-3972dc9744.txt | `efc3b799d501f42aa93211a271c5cb808efb9a3b0bd9ea4293d496c798d14f3d` |
| ko idm | kosmar | GPL-3.0 | https://github.com/kosmar/ko-idm | licenses/gpl-3.0-3972dc9744.txt | `4d695798ce68bf52ce56fd5cec54f610ba859b23346bf8edf8fc5d2d7e39d631` |
| dumbmidi | konsumer | GPL-3.0 | https://github.com/konsumer/dumbmidi | licenses/gpl-3.0-3972dc9744.txt | `f4a416260d8437c7662e2743dc6bfbd5abf4bf5d6a73199b66a4d3781f178af4` |
| ko jazz | kosmar | GPL-3.0 | https://github.com/kosmar/ko-jazz | licenses/gpl-3.0-3972dc9744.txt | `502f1e692c8a2452dc5590568fa72fefc7176a721520ec65e8f765c1695b54b5` |
| ko jet | kosmar | GPL-3.0 | https://github.com/kosmar/ko-jet | licenses/gpl-3.0-3972dc9744.txt | `4884576208aef588754283e09585f945e8e218331fdedd83bf25626847fa8145` |
| ko kit | kosmar | GPL-3.0 | https://github.com/kosmar/ko-kit | licenses/gpl-3.0-3972dc9744.txt | `cac9511086f28c9b7dbdc6c4253b080d0978df04d316bc8ae0c57c6e25e63597` |
| ko pop | kosmar | GPL-3.0 | https://github.com/kosmar/ko-pop | licenses/gpl-3.0-3972dc9744.txt | `adf8b2f60d5782087bbf1d77895bcf23cf166517bf8c47c5d8a266e3aa6f77c8` |
| ko soul | kosmar | GPL-3.0 | https://github.com/kosmar/ko-soul | licenses/gpl-3.0-3972dc9744.txt | `648c6429efb9d9e72b2386336e88afaa9014ba9f7cb5a6bed8380b17061f90af` |
| ko techno | kosmar | GPL-3.0 | https://github.com/kosmar/ko-techno | licenses/gpl-3.0-3972dc9744.txt | `54afe83ed93978ab21a8135a49224dc789a0cab21c519baf03e1b9a582c594a9` |
| ko triphop | kosmar | GPL-3.0 | https://github.com/kosmar/ko-triphop | licenses/gpl-3.0-3972dc9744.txt | `373271a923fdb7bf2a2e9595094bbbfce83d03bb5a44310aaefcf593dc64a410` |
| ko xcrash | kosmar | GPL-3.0 | https://github.com/kosmar/ko-xcrash | licenses/gpl-3.0-3972dc9744.txt | `38c828689d827a3fb69df03fee37a38b491b1598351a979555cc55f7685a138c` |
| gnomad firmware | kpalaniuk | GPL-3.0 | https://github.com/kpalaniuk/gnomad-firmware | licenses/gpl-3.0-3972dc9744.txt | `8bab81bb3cf3a197a7f9c7a4b07ae962a45a2ae90b85bd88ae267fc2a707d052` |
| inop_fm1 | kvmet | GPL-3.0 | https://github.com/kvmet/inop_fm1 | licenses/gpl-3.0-3972dc9744.txt | `f2514a12ca9c0aab2147ded763ed15a6ffbf9ec950b8555ea3b5253197bf6360` |
| fm1 switcher | larkindom | GPL-3.0 | https://github.com/larkindom/fm1-switcher | licenses/gpl-3.0-e57f1c320b.txt | `723c2c162cc3f8950ff109d8833f9c84361aa361e05e97d03aff68725b79d7a0` |
| SHARD | LCFInd | GPL-3.0 | https://github.com/LCFInd/SHARD | licenses/gpl-3.0-3972dc9744.txt | `326b5542bfcbd8fb0c916a48b0351737c4c8ccdd8131958c8ceba7e7dd97862c` |
| fm1 synthdef | little-scale | GPL-3.0 | https://github.com/little-scale/fm1-synthdef | licenses/gpl-3.0-8ceb4b9ee5.txt | `639ed1dc90993c862fe63ac7b6ca33cfcd4db3a2de1776553c253b77ee57763c` |
| mvave  fm11 genmus | majica99 | GPL-3.0 | https://github.com/majica99/mvave--fm11-genmus | licenses/gpl-3.0-3972dc9744.txt | `eb3538d7456833aca0fa148b16442b7ea046f281fdf8b2ae74df498e7ddb729e` |
| oergelfm1 | manuelerdoes | GPL-3.0 | https://github.com/manuelerdoes/oergelfm1 | licenses/gpl-3.0-3972dc9744.txt | `bd5a18f0658efb20859f51ab641f90db24009812485563e93688be870d5b7dd0` |
| JIANT tekno rework | MarcoCasanova00 | GPL-3.0 | https://github.com/MarcoCasanova00/JIANT-tekno-rework | licenses/gpl-3.0-3972dc9744.txt | `654d120cc67a42d087b4d556a254c0020e90fb41a499be8bc00a54345d64a812` |
| anvilxox | marcusnewmantraining | GPL-3.0 | https://github.com/marcusnewmantraining/anvilxox | licenses/gpl-3.0-3972dc9744.txt | `1fe42c77be438315dbf0af9c50c9c1bd5316434cbec415ef32495f26565a041a` |
| orbit | marekbujko | GPL-3.0 | https://github.com/marekbujko/orbit | licenses/gpl-3.0-e57f1c320b.txt | `bcf2e9be6ee24b223f23361a51f324dd15d93120db8d9ea8b1bd7ec61a0a7b9f` |
| dinghy agentic | marksweiss | GPL-3.0 | https://github.com/marksweiss/dinghy-agentic | licenses/gpl-3.0-3972dc9744.txt | `a9ca833b73ccda41f8e4eb9c290a9e4b868364dcd2f53442f164772a62c70623` |
| dubengine | marwanfarha | GPL-3.0 | https://github.com/marwanfarha/dubengine | licenses/gpl-3.0-3972dc9744.txt | `94bf9c5b911482a976f6ab953dcc1528b7d6afd74a8d2ce3cf321f6ef9ccbd77` |
| fm1 multiverse | matiasg-rgb | GPL-3.0 | https://github.com/matiasg-rgb/fm1-multiverse | licenses/gpl-3.0-3972dc9744.txt | `1533c320d449016bbc22759b4931c1c53928dfe11337809b6513db8c493a1148` |
| quadro fm1 | matttallison | GPL-3.0 | https://github.com/matttallison/quadro-fm1 | licenses/gpl-3.0-3972dc9744.txt | `b728b64dfca66baf4a00f64b1fb92f9e406e0432a34a0f4bba8ecfa8ce86258e` |
| launchparty fm1 | megagott | GPL-3.0 | https://github.com/megagott/launchparty-fm1 | licenses/gpl-3.0-230184f60b.txt | `83b4a2ee4aa539c8946e8b9660a51b0bc6eff5abd1677fab0f3b55712429873e` |
| ambwave | mentalcells | GPL-3.0 | https://github.com/mentalcells/ambwave | licenses/gpl-3.0-3972dc9744.txt | `4605411cfa91ba5143c79523837db7b09a19abf2bf4bf3f2a40e95c1b81a2933` |
| sloop fm1 | merthsoft | GPL-3.0 | https://github.com/merthsoft/sloop-fm1 | licenses/gpl-3.0-3972dc9744.txt | `6a978f44941e4205a110e05c5fde3db3c423b3926d23b9a2661385bdd19f3470` |
| numetal skratchmaster pro fm1 | mhellar | GPL-3.0 | https://github.com/mhellar/numetal-skratchmaster-pro-fm1 | licenses/gpl-3.0-3972dc9744.txt | `ab42db973da1ddbfd23e14362a760ce79c1f4270e28dd16430c2b49dd2478b08` |
| MPFM1 | MichaelAPerry | MIT | https://github.com/MichaelAPerry/MPFM1 | licenses/mit-da19dbed56.txt | `91c0741c23618631f7b2d9ed69da320c838f94ddfe3508e242784d5f2323f632` |
| OG Synth source | mikejohnsonbeats | MPL-2.0 | https://github.com/mikejohnsonbeats/OG-Synth-source | licenses/mpl-2.0-fab3dd6bda.txt | `18f16052fdb3192ca0b47f939e9357d9b8e7e2e199ef7058dddd8c809f934eff` |
| felucca canvas | Mojotechnical | GPL-3.0 | https://github.com/Mojotechnical/felucca-canvas | licenses/gpl-3.0-3972dc9744.txt | `80268c9ed83c1689665803c86095b69173e1ffcfc02a0a755d28a2c447c8dc38` |
| mvave fm1 mpe | monch1962 | GPL-3.0 | https://github.com/monch1962/mvave-fm1-mpe | licenses/gpl-3.0-3972dc9744.txt | `89cee01d8f1237a5391af6704449424ace846814c123ef89b2a80cb19c17ee55` |
| grana fm1 | mongio | GPL-3.0 | https://github.com/mongio/grana-fm1 | licenses/gpl-3.0-3972dc9744.txt | `0c808b9c09d47b0e4d07badb338de82856ee52633b8388abc0d11237bc33541b` |
| Mariotronics FM1 | mongio | GPL-3.0 | https://github.com/mongio/Mariotronics-FM1 | licenses/gpl-3.0-3972dc9744.txt | `fef9d44ff8940974d57d1bce0d5f5fae1987204290e0882691d30c15908ffdda` |
| virgo fm1 | mongio | GPL-3.0 | https://github.com/mongio/virgo-fm1 | licenses/gpl-3.0-3972dc9744.txt | `8cd8c0dae7126015e03164511940b92be77b0bf8b03ec9f2e785a7a3220d63ba` |
| FM 1_Monodrone | monoeater | MPL-2.0 | https://github.com/monoeater/FM-1_Monodrone | licenses/mpl-2.0-fab3dd6bda.txt | `96e2d8808030494aa81ba533bb2a61c72898b1b817580331bd4e05953240b99c` |
| mainmenu house fm1 | mood92 | GPL-3.0 | https://github.com/mood92/mainmenu-house-fm1 | licenses/gpl-3.0-3972dc9744.txt | `216469921b9d9ea3e87b613fd400c3d51488b7a7e79c8eb9e7333f0857cc7c64` |
| ond | mortenlein | GPL-3.0 | https://github.com/mortenlein/ond | licenses/gpl-3.0-3972dc9744.txt | `926401e10dafd568b027b6661d9feaa6125ff0798f829c716f48083cadc34764` |
| TheCove | Motheraudio | GPL-3.0 | https://github.com/Motheraudio/TheCove | licenses/gpl-3.0-3972dc9744.txt | `9fbaecc75da8ecf07348b2db5324e493eb92f7afceb972c10e7eaaca548ea2da` |
| fmfm | mpancia | GPL-3.0 | https://github.com/mpancia/fmfm | licenses/gpl-3.0-3972dc9744.txt | `7f85649d346c54aaa1a91b22abf25a3af7cc7824e3cc94a4dcdcff2a3d7baf90` |
| FM Stud1o FM 1 Firmware | MPASTEAU | GPL-3.0 | https://github.com/MPASTEAU/FM-Stud1o-FM-1-Firmware | licenses/gpl-3.0-3972dc9744.txt | `f12408e3697457986ee9df8501bbb934cb676dfc7ff3085942f9b2fcfbbc4619` |
| CINCO | mrjoshida | GPL-3.0 | https://github.com/mrjoshida/CINCO | licenses/gpl-3.0-3972dc9744.txt | `98604093b9048b869fe5e670eaf5f3ec87395005a73738a5688368a282972a50` |
| CoralTulip | MrTakfly | GPL-3.0 | https://github.com/MrTakfly/CoralTulip | licenses/gpl-3.0-3972dc9744.txt | `f736a1601113d70065ab7bb51915edd466e82a6bdf5a2d8f8a54c07e76859b4d` |
| FM1 DUB200 | Mystereon | GPL-3.0 | https://github.com/Mystereon/FM1-DUB200 | licenses/gpl-3.0-3972dc9744.txt | `0294a8c01812895eefdc1474f4018eecd48fa343369142002f1c0bd83f77a59f` |
| FMER | Nacsez | GPL-3.0 | https://github.com/Nacsez/FMER | licenses/gpl-3.0-3972dc9744.txt | `fe4fbc63f3b93f7e349e55e2cc10e0782945a2d982da68c3448a8e8cf23cab79` |
| AutoJam FM1 | nasonliu | GPL-3.0 | https://github.com/nasonliu/AutoJam-FM1 | licenses/gpl-3.0-3972dc9744.txt | `46eabede7076e36d0432b96f154456a3b1271436ac9e5f904456fff61d3b21ba` |
| retrodash | nasonliu | GPL-3.0 | https://github.com/nasonliu/retrodash | licenses/gpl-3.0-3972dc9744.txt | `10cd1b341f8871a11546aca24ca2ddbce9852845163670d306dce1b5000951d3` |
| theory lab | nheisterkamp | GPL-3.0 | https://github.com/nheisterkamp/theory-lab | licenses/gpl-3.0-3972dc9744.txt | `3ed9b5ed1cb800bbc11831c7a6ff2b02836ea9c886f36fcbca21f5e6161d8de8` |
| Prysm | NicholasPratt | GPL-3.0 | https://github.com/NicholasPratt/Prysm | licenses/gpl-3.0-3972dc9744.txt | `465c575c540b777c2f3e323e800fef5e6aa18d9d4d29cb84ea0cb3664a6d959d` |
| FM1 MOVE | Nicodesy06 | GPL-3.0 | https://github.com/Nicodesy06/FM1-MOVE | licenses/gpl-3.0-3972dc9744.txt | `da7e27a1d808753790a4164f372d5c7120ce4f623d97c6d16d1cf7910f443399` |
| nja tack fm1 | NjamesZ | GPL-3.0 | https://github.com/NjamesZ/nja-tack-fm1 | licenses/gpl-3.0-3972dc9744.txt | `31067498546ad7ac619987b1499ba61fb95f51ac7a13386bf3a0e3eb8bf5adc3` |
| braindancer | NorfolkHacker | GPL-3.0 | https://github.com/NorfolkHacker/braindancer | licenses/gpl-3.0-3972dc9744.txt | `74621efcd3b808544627887883879cc2e52cea0ce1aca07856fd9d282c38fa00` |
| fm1 operator | npi3pak | GPL-3.0 | https://github.com/npi3pak/fm1-operator | licenses/gpl-3.0-e57f1c320b.txt | `0ad697a2014fa8ee6a06718bf291f1a8f0c10b5d0ef207a0b02824cfc33c48d7` |
| fm1 | nullwave-cc | MPL-2.0 | https://github.com/nullwave-cc/fm1 | licenses/mpl-2.0-fab3dd6bda.txt | `6449837c2e318abc54272b2b7bd1da244b47901f4bcd9a65bf5e968a17653f1d` |
| Garden FM | nvhhh | GPL-3.0 | https://github.com/nvhhh/Garden-FM | licenses/gpl-3.0-3972dc9744.txt | `c1e74409f5c0af91d5aec5289c6c19070f900eb2ced548d7c9c67e18607b812f` |
| norilsk | nzimas | GPL-3.0 | https://github.com/nzimas/norilsk | licenses/gpl-3.0-3972dc9744.txt | `a354ab1552fb28545feff52a4085d57d3d6c769137000402c8be86c6224b6797` |
| main_fm1 x0x | nzbrian | GPL-3.0 | https://github.com/nzbrian/main_fm1-x0x | licenses/gpl-3.0-3972dc9744.txt | `5e169c9d4fec66862c23c9224d380fb781d80f1457d9ff97768f4d19d723fe59` |
| quasar | nzimas | GPL-3.0 | https://github.com/nzimas/quasar | licenses/gpl-3.0-3972dc9744.txt | `5bbdf64f6b83c85ae412ed88b43434ffa5288b2d299effcd49b026570f418be2` |
| 3IS | obbymaul-mp3 | GPL-3.0 | https://github.com/obbymaul-mp3/3IS | licenses/gpl-3.0-3972dc9744.txt | `d435284741bf3d5f88b280703c96636109e1291e60ac7a16d7817c9ccb9249a5` |
| fm1wheel | ograndebe | GPL-3.0 | https://github.com/ograndebe/fm1wheel | licenses/gpl-3.0-3972dc9744.txt | `140ea116fc2622512ec9db5499a586d7462bb546e6d7f39c2790c631c568741c` |
| switchblade | OllieNicklinUK | GPL-3.0 | https://github.com/OllieNicklinUK/switchblade | licenses/gpl-3.0-3972dc9744.txt | `6825cdf72d48df7b8549a114d5bd55f7941ddf580b24c522f43302e7b8f0aa58` |
| 5 LAB | oMauNaProducer | GPL-3.0 | https://github.com/oMauNaProducer/5-LAB | licenses/gpl-3.0-3972dc9744.txt | `8c15d1ca73c1c4bdf46043e492771e8c2a1aead9854d56e23076950ba606b12b` |
| felucca drone | osaebo | GPL-3.0 | https://github.com/osaebo/felucca-drone | licenses/gpl-3.0-3972dc9744.txt | `703373c6261e82e2e335440fafd129c73c44616f1b6cb8777c9c49f6cad25106` |
| Windjammer | osleg | GPL-3.0 | https://github.com/osleg/Windjammer | licenses/gpl-3.0-3972dc9744.txt | `0ef69db3186f434302e911d19d9d0e8086d300ce9b5954c02ca9fa0667dc8eb5` |
| fmini 1 | ozymaniacsom | GPL-3.0 | https://github.com/ozymaniacsom/fmini-1 | licenses/gpl-3.0-f891e12d75.txt | `5314c0886bc2534c40e00b18c3f7a5dd9f768f3cda14e83d11ba39b7159de5ef` |
| Ecolucca | p-orlov | GPL-3.0 | https://github.com/p-orlov/Ecolucca | licenses/gpl-3.0-3972dc9744.txt | `e9c889fcf78298deeee4f5e7a1208659a19100aa9a02223b19ac2d585555a309` |
| ghoulbox fm1 dungeon synth | pbarilla | GPL-3.0 | https://github.com/pbarilla/ghoulbox-fm1-dungeon-synth | licenses/gpl-3.0-3972dc9744.txt | `32382d4be3aefeaad6ce4e51ea8c47d502942516466b93c9b9472295622ff26f` |
| orbit | pbarilla | GPL-3.0 | https://github.com/pbarilla/orbit | licenses/gpl-3.0-e57f1c320b.txt | `2800f1cfbabe507a4ded7994ad41fbdbe9540f33228e7a751f1799b0f1b4e646` |
| h1 | petersgiles | MIT | https://github.com/petersgiles/h1 | licenses/mit-73e2a53875.txt | `5fba2db6071d09b1d82d2376672e3f8310aac488dfa20cdb9582aecdd81302ba` |
| sloop fm1 | pfkellogg | GPL-3.0 | https://github.com/pfkellogg/sloop-fm1 | licenses/gpl-3.0-3972dc9744.txt | `66309518a56c3c2882271482d82f881d5f64465cb81985f5e0f752d9c6613a1d` |
| tono | pietrobolcato | GPL-3.0 | https://github.com/pietrobolcato/tono | licenses/gpl-3.0-3972dc9744.txt | `0661ab6e2ebf4553313a72055a06b12171983ac29966a6e20b3dec2b1172f3bd` |
| beatpen | pjac1810 | GPL-3.0 | https://github.com/pjac1810/beatpen | licenses/gpl-3.0-3972dc9744.txt | `29effb2f289a48ffe5e9e5ca8126d40801db7607ebda3ab5c98ba33c168d2d13` |
| duodrone | pjac1810 | GPL-3.0 | https://github.com/pjac1810/duodrone | licenses/gpl-3.0-3972dc9744.txt | `cbce017d5fcb5f922d5ef91adeb491c2320080ec3d9148b61782e5c9bfa2de6d` |
| gridlight | pjac1810 | GPL-3.0 | https://github.com/pjac1810/gridlight | licenses/gpl-3.0-3972dc9744.txt | `8f7f14a05b0057e751cdf185bc2e7db7cdfcf1118447ea6fd5fba5ae8475cd81` |
| grvbox | pjac1810 | GPL-3.0 | https://github.com/pjac1810/grvbox | licenses/gpl-3.0-3972dc9744.txt | `dbba7f7a168ecd7d46b707397aa98efc09b850ab4d3dec3797a5423c4dfb5402` |
| octodrone | pjac1810 | GPL-3.0 | https://github.com/pjac1810/octodrone | licenses/gpl-3.0-3972dc9744.txt | `0a75593dd0c7735888fd3dd6959923d40beb379ea5fc5399b329a36bec95ef27` |
| tidepool fm1 | pjh-133 | MPL-2.0 | https://github.com/pjh-133/tidepool-fm1 | licenses/mpl-2.0-fab3dd6bda.txt | `e43a42e61d4e81c49df9e67897cc987eb9ef14df64a5197a572bd9756e27b76d` |
| fm1 anatomix voxinator | profikid | MPL-2.0 | https://github.com/profikid/fm1-anatomix-voxinator | licenses/mpl-2.0-fab3dd6bda.txt | `7a3eea726dcbd6270acc6b737df1ff15d1bd09a045f92000dcbaa02779ee2047` |
| DUELL TIDE | pssdrnk-cmyk | GPL-3.0 | https://github.com/pssdrnk-cmyk/DUELL-TIDE | licenses/gpl-3.0-3972dc9744.txt | `f8af5ba32c1a8de94ed5238cae792bb7a7789c69f23a895ded262511bf474ce0` |
| jungle os fm1 | RahelPuest | MPL-2.0 | https://github.com/RahelPuest/jungle-os-fm1 | licenses/mpl-2.0-fab3dd6bda.txt | `0edd66686ff3e492fcbba1e3c292c3535b668072c4108b1b14a2fee8a4299266` |
| poly5 | questron5000 | GPL-3.0 | https://github.com/questron5000/poly5 | licenses/gpl-3.0-3972dc9744.txt | `2ed5bcd9cfbb88a6774206ed15703e1b43583d208bff9a5d5616f130f507761b` |
| tonic fm1 | RahelPuest | MPL-2.0 | https://github.com/RahelPuest/tonic-fm1 | licenses/mpl-2.0-fab3dd6bda.txt | `7480de7f5cdbd47bd6dbbcc039d06639ca87ab611795942b15ff88781c579034` |
| ClipperMPE_RAIN | RainViert | GPL-3.0 | https://github.com/RainViert/ClipperMPE_RAIN | licenses/gpl-3.0-3972dc9744.txt | `9c8cea2562f2a7dce037b0ee2faea8d4199201a1359b5f41cc6974ae23c96aad` |
| FeluccaMPE_RAIN | RainViert | GPL-3.0 | https://github.com/RainViert/FeluccaMPE_RAIN | licenses/gpl-3.0-3972dc9744.txt | `6de7d5b13021e31b7493aaec0009fdfc8c575586c35cd8d2efa73bd9164a3349` |
| fm1 dub remix | RayDNoper | GPL-3.0 | https://github.com/RayDNoper/fm1-dub-remix | licenses/gpl-3.0-3972dc9744.txt | `afac13c816fdaf3fddaa42a9a5c7550db4069c50737f5e837d39797bbbea7cfb` |
| fm1 jambox | RayDNoper | GPL-3.0 | https://github.com/RayDNoper/fm1-jambox | licenses/gpl-3.0-3972dc9744.txt | `2af944a257c982b58446eff4ebb42641d5c8b4c4073d91a75e72d19349aa0ef7` |
| OpenIFW fm1 | rcell233 | GPL-3.0 | https://github.com/rcell233/OpenIFW-fm1 | licenses/gpl-3.0-3972dc9744.txt | `db9b9493661b25e5d83148b3a852b130ee4eb7840fe1e4396dc2ecd613fa81fc` |
| bluevocoder | rev3rend | GPL-3.0 | https://github.com/rev3rend/bluevocoder | licenses/gpl-3.0-3972dc9744.txt | `aafff71e05eb24286186a6a3753430c47e194e0d86e8368aa26c6f157023e8ce` |
| fm1 divisor | ReplicantTech | GPL-3.0 | https://github.com/ReplicantTech/fm1-divisor | licenses/gpl-3.0-3972dc9744.txt | `ae17e188f62c030ef9bad7b3634821bcc7ffe7d6e7defc896d2a6019fe848412` |
| percolator | rev3rend | GPL-3.0 | https://github.com/rev3rend/percolator | licenses/gpl-3.0-3972dc9744.txt | `3e3f384147c74be3f4c1d4f13d3aeb405e95e766e5673a282c998802361c2f8a` |
| looching2026 | rev3rend | GPL-3.0 | https://github.com/rev3rend/looching2026 | licenses/gpl-3.0-3972dc9744.txt | `59a59033a651c9a19375c2055eea16eba2abde740a8a47387d4f8875fa231d14` |
| solinaesque | rev3rend | GPL-3.0 | https://github.com/rev3rend/solinaesque | licenses/gpl-3.0-3972dc9744.txt | `cb8bd828547f4456324ecf0b21344e373a8901e75ef870abc2459d83b2f940d1` |
| fm1 luogu | Reytian | MPL-2.0 | https://github.com/Reytian/fm1-luogu | licenses/mpl-2.0-fab3dd6bda.txt | `82edd0e38f5234bdb1b58fca3b03d27d3ab8efdfc45da530ca68b1914d9afa46` |
| isle of bears fm1 | richardvt | MPL-2.0 | https://github.com/richardvt/isle-of-bears-fm1 | licenses/mpl-2.0-fab3dd6bda.txt | `ac605cb28bc4ab678b83481c0ddbeee0a76bbad138c610b33bc94b4de295323b` |
| Feluccamicro | RIKIPIEL | GPL-3.0 | https://github.com/RIKIPIEL/Feluccamicro | licenses/gpl-3.0-3972dc9744.txt | `0c10c0715d3c50e0d2cea3ada637585b3d612cd54de4a0f5abb2d09cf827f0bf` |
| doom fm1 | robertknutzen | GPL-3.0 | https://github.com/robertknutzen/doom-fm1 | licenses/gpl-3.0-3972dc9744.txt | `80d41c63581ff050ffe5dabb58bd3a1214955ea79339bda02ef5d64723e3952a` |
| wndrfm1 | rodneff | GPL-3.0 | https://github.com/rodneff/wndrfm1 | licenses/gpl-3.0-3972dc9744.txt | `7dfc4a84b6463813362cfedf83ee0acb3e998029682fffb7d9d8f93628ee3cb1` |
| RudimentSeq FM1 | RudimentSeq | GPL-3.0 | https://github.com/RudimentSeq/RudimentSeq-FM1 | licenses/gpl-3.0-3972dc9744.txt | `005c472b5e196862a6d2a991ca13188a9d621387f665649f9c2587d129f4e72f` |
| Simorgh | runestone74 | GPL-3.0 | https://github.com/runestone74/Simorgh | licenses/gpl-3.0-3972dc9744.txt | `5d04510b4fb9b6d64257f788b73a54022e662467b77af2ca6a5d0ad3d70f10cc` |
| organvave | ruppert | GPL-3.0 | https://github.com/ruppert/organvave | licenses/gpl-3.0-3972dc9744.txt | `b1ee181db72cff94035535b427aa5a9d32a091a1cd06e9462382d3bbddac00f9` |
| felucca rainbow ru | s3xys4s | GPL-3.0 | https://github.com/s3xys4s/felucca-rainbow-ru | licenses/gpl-3.0-3972dc9744.txt | `0bd39cc9b80cd6af482b2be91a1ebeb12e7b55ba395eff33e1256c7a3a6db402` |
| n001se | Saintpid | GPL-3.0 | https://github.com/Saintpid/n001se | licenses/gpl-3.0-3972dc9744.txt | `c3c8f29aa94b3f4f86e37ab7c999663d4ecfef79874566be6ffc90433f22a7b4` |
| Wild | Saintpid | GPL-3.0 | https://github.com/Saintpid/Wild | licenses/gpl-3.0-3972dc9744.txt | `f37bc255d1575b78097e941a403de35493178e358e8a7e267c35c1556730db1b` |
| medieval monsters sounds | saulofilho | MPL-2.0 | https://github.com/saulofilho/medieval-monsters-sounds | licenses/mpl-2.0-fab3dd6bda.txt | `f232fd82134bff2d6fe93e97acbfe1269be92d1b7876f79dc80854456e6a79b7` |
| riddim fm1 | saulofilho | GPL-3.0 | https://github.com/saulofilho/riddim-fm1 | licenses/gpl-3.0-3972dc9744.txt | `8bca59eb530e231b6a7f1a915d873bb84baa8b073e98603c4c36c20ae41a1789` |
| fm1 doom | seanohollaren | GPL-3.0 | https://github.com/seanohollaren/fm1-doom | licenses/gpl-3.0-3972dc9744.txt | `39bba1ece560e6091f70879172bb11cd8e2e554cd5e9539c8e70b15cc7b7fd2a` |
| OrangeCat | SeattleUser0 | GPL-3.0 | https://github.com/SeattleUser0/OrangeCat | licenses/gpl-3.0-3972dc9744.txt | `e8ee957e71ad264f142cfe7a0bcfcf0adac3168e0b07e164b01a06a71f5447a6` |
| Felucca.seclorum | seclorum | GPL-3.0 | https://github.com/seclorum/Felucca.seclorum | licenses/gpl-3.0-3972dc9744.txt | `7f2351fbad6e0173e29799f71c4bd42875bda063ffee53b0a827ac85c4113505` |
| fm1 fomni.seclorum | seclorum | GPL-3.0 | https://github.com/seclorum/fm1-fomni.seclorum | licenses/gpl-3.0-3972dc9744.txt | `5c57e0d8f61a9b1c88bc17f7b1d66f9ce2bad12f111691e79d27a4fb8586047e` |
| fm1 x0x.seclorum | seclorum | GPL-3.0 | https://github.com/seclorum/fm1-x0x.seclorum | licenses/gpl-3.0-3972dc9744.txt | `0caa426a02423452a5105b10998422c47f3a748bf2749586326fd604d5949da1` |
| fm1 ipad | sgerstl | GPL-3.0 | https://github.com/sgerstl/fm1-ipad | licenses/gpl-3.0-3972dc9744.txt | `2cb940c71557049ba3c46f11d35311b1e69e81d1f9348d9e0b906ec82847383b` |
| attic roto | shoutmarco | GPL-3.0 | https://github.com/shoutmarco/attic-roto | licenses/gpl-3.0-3972dc9744.txt | `3d7c152595adc0d974a9ecfc3c986e70234aa9f56abd3c21fb9453ccfcb6ec9d` |
| ghettomachine | siddholdenried-del | GPL-3.0 | https://github.com/siddholdenried-del/ghettomachine | licenses/gpl-3.0-3972dc9744.txt | `8271697e8d33fce08cee80787bcf395c0e559d54cb6eee0160fc0139efa49a05` |
| fm 1 monomachine | sirpearson | GPL-3.0 | https://github.com/sirpearson/fm-1-monomachine | licenses/gpl-3.0-3972dc9744.txt | `661c2f9dfc0893597be348ffa2fdc46ac2ed1a5cf6e2c87563648abdc16d2725` |
| spiralfm1 | Spiralfractalplugins | GPL-3.0 | https://github.com/Spiralfractalplugins/spiralfm1 | licenses/gpl-3.0-230184f60b.txt | `a96c4cdec5e2d62f18ce9f6416b98aa59f45f599419b228f38182d30e2736b83` |
| fm1 airlove | squirmlabs | GPL-3.0 | https://github.com/squirmlabs/fm1-airlove | licenses/gpl-3.0-3972dc9744.txt | `2eff86a2b0b67b9a9ea4996dd7f55b741b9e7fa570911656b9d76373620eadc0` |
| kriechstrom alt | SpMakris | GPL-3.0 | https://github.com/SpMakris/kriechstrom-alt | licenses/gpl-3.0-3972dc9744.txt | `e06d431317e8140ca7026b016bfb1ff8537d9de668b3cc48b6bf30d40b43ce9c` |
| FeluccaMPE | stanleygurvich | GPL-3.0 | https://github.com/stanleygurvich/FeluccaMPE | licenses/gpl-3.0-3972dc9744.txt | `cb9ca992036fa6f190f78b09f83e5ab138e6e82091d2d347f2789a306fa18bfe` |
| pinktrombone fm1 | stefanolofsson | GPL-3.0 | https://github.com/stefanolofsson/pinktrombone-fm1 | licenses/gpl-3.0-3972dc9744.txt | `5b873c90e9ac1ff235164ad6beef51724936d35acfdc0dacfe542b54f564795b` |
| fmini 1 | stevecarden | GPL-3.0 | https://github.com/stevecarden/fmini-1 | licenses/gpl-3.0-3972dc9744.txt | `a69418964d9ce7194d153ccfc3d3161d6ef07af9d9f2f2c7c7e0d3a590295ce0` |
| fmini 1 | stevexfer | GPL-3.0 | https://github.com/stevexfer/fmini-1 | licenses/gpl-3.0-f891e12d75.txt | `09251d025ff7294c294cb93bef05b69acdd794551f7bd31e8f6560ccaf69dc22` |
| BLAZE | STMLYZ | GPL-3.0 | https://github.com/STMLYZ/BLAZE | licenses/gpl-3.0-3972dc9744.txt | `c434a8cc0e9bb034a3b9ad6d505b5b4372d1c750afc4aeb83f2470678d3dd689` |
| Felucca TTS | substatica | GPL-3.0 | https://github.com/substatica/Felucca-TTS | licenses/gpl-3.0-3972dc9744.txt | `11604b0860540c995483b8589a9855a3e8a64c8d9ecb2f2766822c62117caa7e` |
| 91 | superposition | GPL-3.0 | https://github.com/superposition/91 | licenses/gpl-3.0-3972dc9744.txt | `5ce5f0ec454b359236063a98ae0370a4f86c7def31308ac2c582da66521ac0f0` |
| mvave fm1 genmus | swe24-phon | GPL-3.0 | https://github.com/swe24-phon/mvave-fm1-genmus | licenses/gpl-3.0-3972dc9744.txt | `cc80c26e89dbbd6b02ae6e7c55b57a87e74d0a4a2c08dd09a5d29dfccd4ea0f1` |
| mvave fm1 giodis | swe24-phon | MPL-2.0 | https://github.com/swe24-phon/mvave-fm1-giodis | licenses/mpl-2.0-fab3dd6bda.txt | `b4b26eb659067fc5aed2f79526d4eab7f026a479ad7312014888d6f4d6274c1b` |
| nightfall fm1 | SylarPu-X | GPL-3.0 | https://github.com/SylarPu-X/nightfall-fm1 | licenses/gpl-3.0-3972dc9744.txt | `8e72edc5d894b99efc556d20e64dfe4ea2bb59877920c5314d9befbf3f612be8` |
| fm1 1971 | synthi | GPL-3.0 | https://github.com/synthi/fm1-1971 | licenses/gpl-3.0-3972dc9744.txt | `f228aa43359fee7eb3e2fae567509ffb8b2b268cd076c0ad8f04f29da436aeb3` |
| h1 | synthi | MIT | https://github.com/synthi/h1 | licenses/mit-73e2a53875.txt | `400c16f3848b6b48a58be74f96b5d2cc9ec451e2586f7fc8f976ffc41b73d442` |
| TamaMPE | tamabotmusic | GPL-3.0 | https://github.com/tamabotmusic/TamaMPE | licenses/gpl-3.0-3972dc9744.txt | `f1c46ed243a8dbbcf7632f8572e6a932ee447034b280a52691796b82e1bd659a` |
| PurpleMonkeyLiteFM1 | tashvit | GPL-3.0 | https://github.com/tashvit/PurpleMonkeyLiteFM1 | licenses/gpl-3.0-3972dc9744.txt | `369fb6463a7c3c707362a135487ad2e7ab8666b967152ee1069fea7750722c52` |
| cyma 1 | TEG-Lizard-Man | MPL-2.0 | https://github.com/TEG-Lizard-Man/cyma-1 | licenses/mpl-2.0-fab3dd6bda.txt | `1c61abd4d1754a5c181cd60ed8895cf98b6d7970b1e42f3c84ddc480f0f413d3` |
| Crepuscular_Homunculus | TerkWerX | GPL-3.0 | https://github.com/TerkWerX/Crepuscular_Homunculus | licenses/gpl-3.0-3972dc9744.txt | `e37db311dd44d9dc724e8dbf4b2123264d06209ace7e9137c950ffdd4c2875bc` |
| bb bob firmware | TexasRADIO | GPL-3.0 | https://github.com/TexasRADIO/bb-bob-firmware | licenses/gpl-3.0-3972dc9744.txt | `2fa6c17698db641bbc10a4cda94243ccb17197bbdcd5c355bbb20718da2a0931` |
| compas firmware | TexasRADIO | GPL-3.0 | https://github.com/TexasRADIO/compas-firmware | licenses/gpl-3.0-3972dc9744.txt | `338f313653664c7f2ae9b8bd2e791c4c3cda7d9566eff1146aebcda3f9486e1e` |
| CansuLeLe | tgorkems | GPL-3.0 | https://github.com/tgorkems/CansuLeLe | licenses/gpl-3.0-3972dc9744.txt | `72ffe9161bfdd32f352914300a58d9fd5269bbf8701b5e2e348e3ccf01f317fa` |
| fm1 haave | thebrodi | GPL-3.0 | https://github.com/thebrodi/fm1-haave | licenses/gpl-3.0-3972dc9744.txt | `311063989099eab665f9994a3364f52ef490c0e587f3c79e9405fd75279d9877` |
| masif fm1 | thecemeterygates | GPL-3.0 | https://github.com/thecemeterygates/masif-fm1 | licenses/gpl-3.0-3972dc9744.txt | `64c8d8dd1a48189ad370e8e149107f69c44311659bac6bf88116634b61bd46ab` |
| FM Cat1 | thefriendlyhedgehog | GPL-3.0 | https://github.com/thefriendlyhedgehog/FM-Cat1 | licenses/gpl-3.0-3972dc9744.txt | `5aaa08bd821341ba83ed0a89ac553f8c7139b18c759b55e5b20e2e24bbffed07` |
| snoop fm1 | theNoisery | GPL-3.0 | https://github.com/theNoisery/snoop-fm1 | licenses/gpl-3.0-3972dc9744.txt | `5444afd3c69c409352e1aed35a56205f13f11e60790de146593c4618a43f3528` |
| Felucca opx | thomasgregorymarsden-code | GPL-3.0 | https://github.com/thomasgregorymarsden-code/Felucca-opx | licenses/gpl-3.0-3972dc9744.txt | `20e91106c5db4e9c67017fe33c2550149252299e38ac22be0c7a4277b4b762d1` |
| stattic | Timqos | GPL-3.0 | https://github.com/Timqos/stattic | licenses/gpl-3.0-3972dc9744.txt | `2638c502a1aa0f523fb516da51e138d64784b5df67b29c6a28c914048b6f2e51` |
| moogi | TomPtherapy | GPL-3.0 | https://github.com/TomPtherapy/moogi | licenses/gpl-3.0-3972dc9744.txt | `c435cdb139c3572ec2d13518b514cfb2c2fd867318753a21c72559b2abbbe394` |
| coracle | unclewayback | GPL-3.0 | https://github.com/unclewayback/coracle | licenses/gpl-3.0-3972dc9744.txt | `e5f410d18dcbb6d167321edcaf9d63a0b6d6a94cdb10be82ea91d5deffddb762` |
| rift fw | Vaayaa | GPL-3.0 | https://github.com/Vaayaa/rift-fw | licenses/gpl-3.0-3972dc9744.txt | `442a680d36cd1cc5bf5407db17bf35a55a7a590cfe935d85249c22d58e6fa892` |
| optimist | w0ts | GPL-3.0 | https://github.com/w0ts/optimist | licenses/gpl-3.0-3972dc9744.txt | `27fbfa2ee51d2c7f9b93dd87d8c3d964661aee4cc020f04ba5b6b9cb1143388e` |
| dxsloop usbhost | wave00066 | GPL-3.0 | https://github.com/wave00066/dxsloop-usbhost | licenses/gpl-3.0-3972dc9744.txt | `4c49e369b4bbd331b1a52a751a6e95f4c962ed372176e43948ad1ce2fba28931` |
| theory1 | wave00066 | MPL-2.0 | https://github.com/wave00066/theory1 | licenses/mpl-2.0-fab3dd6bda.txt | `f2e10e0d17d0f3c86b59e17e1db5a35e1e44310ecb21b859d6316a33ea0bf64b` |
| mvave fm hw daw | Wesleyx88 | GPL-3.0 | https://github.com/Wesleyx88/mvave-fm-hw-daw | licenses/gpl-3.0-3972dc9744.txt | `6cafb012779ed6f41b02f5fc64e6a15aeb2e5096d6d8840f83e685342e881ab5` |
| mvave fm1 drone | Wesleyx88 | GPL-3.0 | https://github.com/Wesleyx88/mvave-fm1-drone | licenses/gpl-3.0-3972dc9744.txt | `ef2334272056c6a590da6859457f29f541b9b38dd57441815e7cee1b2db93b20` |
| mvave fm1 emu | Wesleyx88 | MIT | https://github.com/Wesleyx88/mvave-fm1-emu | licenses/mit-de303af17a.txt | `b1ae106e1f7a823961d38be85e2039e0c7980f4909243381522ceb9e4ddfd77d` |
| mvave fm1 gatorplait | Wesleyx88 | GPL-3.0 | https://github.com/Wesleyx88/mvave-fm1-gatorplait | licenses/gpl-3.0-e57f1c320b.txt | `1ab300488cc0f10cc6e8f96d12870817e6691ce1f67d6af2052a0b0f443295ff` |
| mvave fm1 gen | Wesleyx88 | GPL-3.0 | https://github.com/Wesleyx88/mvave-fm1-gen | licenses/gpl-3.0-3972dc9744.txt | `cce9a7cbf623c1e1d550d8f587096ec736a21f0ade7e414720733c71c8953995` |
| mvave fm1 harp | Wesleyx88 | GPL-3.0 | https://github.com/Wesleyx88/mvave-fm1-harp | licenses/gpl-3.0-3972dc9744.txt | `6ee1bfcd10c7057b8c308b1719063f27c135c6f5b0a4ba3f2ffb885058ca9f99` |
| mvave fm1 mooge | Wesleyx88 | GPL-3.0 | https://github.com/Wesleyx88/mvave-fm1-mooge | licenses/gpl-3.0-3972dc9744.txt | `8e58d5adeb4c1cd495d7aca44e3f5ef54b0175eef7045c14c4d9158084c89c7b` |
| mvave fm1 sngmakr | Wesleyx88 | GPL-3.0 | https://github.com/Wesleyx88/mvave-fm1-sngmakr | licenses/gpl-3.0-3972dc9744.txt | `f0a5183d4768e78191c9e4675d5f9ce96742bb3e5333fc25bc4c3834ab1863cd` |
| kidboy firmware | WillCMcC | GPL-3.0 | https://github.com/WillCMcC/kidboy-firmware | licenses/gpl-3.0-3972dc9744.txt | `d4c4fe43f2970b45a5be8a67c45a8206590da59b29ef6e96454cbdce836d959e` |
| fm1 loom | wouwou-dis | MPL-2.0 | https://github.com/wouwou-dis/fm1-loom | licenses/mpl-2.0-fab3dd6bda.txt | `71cf3870049801823b32f003de13d20aefc318ce9dc7f56645e13d8e032ed2ca` |
| XANOISE | Xanacognition | GPL-3.0 | https://github.com/Xanacognition/XANOISE | licenses/gpl-3.0-3972dc9744.txt | `4a76c3f0124a8e97e085cd9566fc7be63f97ebf66cb37937255100720a9ed027` |
