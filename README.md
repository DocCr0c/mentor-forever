# Mentor Forever

**An in-game levelling guide addon for World of Warcraft: Forever** (patch 1.60.1, interface 16001).

*Deutsche Fassung weiter unten.*

Mentor Forever knows your class and level and tells you what to do next: which talent point to spend, what to learn at the trainer, and which macros to set up. Anything you missed on earlier levels shows up in a catch-up list. Guides are plain text, so you can import your own or write one together with an AI.

> Version 1.10.7. Get it on [CurseForge](https://www.curseforge.com/wow/addons/mentor-forever-guide) or from the [releases](https://github.com/DocCr0c/mentor-forever/releases). Feedback and bug reports are very welcome; what changed is in the [changelog](addon/MentorForever/CHANGELOG.md).

## Screenshots

| Guide window, *Levels* tab | Talent window: the next point by the guide |
|---|---|
| ![Mentor Forever guide window with the Levels tab](docs/images/levels.jpg) | ![Talent window with the next talent marked and the guide's note in the tooltip](docs/images/talents.jpg) |
| **At the class trainer** | **Taming spots on the world map (hunters)** |
| ![Class trainer window with Mentor's frames and status words](docs/images/trainer.jpg) | ![World map with paw pins for tameable beasts](docs/images/taming-map.jpg) |

## Features

- **Guide window** that detects your class and level automatically. Tabs: *Now*, *Levels*, *Playstyle*, *Macros*, *Tips*, *Quests*. Movable and resizable.
- **Playstyle, rotation, stats and gear.** The *Playstyle* tab explains how the guide's class plays, the rotation for your level range, the stat priority and the recommended gear per level range, before the raid and, where guide sites list it, from the raids, with the guide sites it is based on. Each piece shows whether you wear it, wear an alternative, carry it or still miss it; small marks on the character frame and a line in item tooltips show the same, and Mentor tells you in chat when a recommended item lands in your bags (can be turned off).
- **Class quests by level.** The *Quests* tab lists the quest lines of your class step by step: what to do next, where, and a button for a waypoint. Progress comes from your quest log. Included for hunters (taming quests of every hunter race, Ogtinc's quests, the epic bow line), mages, warlocks, shamans (totem quests) and druids (form quests). Quest, NPC and item names come from your game.
- **Catch-up list.** Everything open up to your level, oldest first: talent points, trainer visits, macros. Tick off by hand what the game cannot check; the tick is saved per character and can be taken back.
- **Done tasks disappear on their own.** Mentor reads the game: talents you spent, spells you learned and macros you created drop off the list.
- **Macros with one click.** Creates or updates the macro for your character and lets you drag it to your action bar. Spell names come from the game in your language.
- **Mentor tools on your action bar.** In the Macros tab, under *Mentor tools*, you can drag the guide window, Find trainer and (hunters) Find pet trainer, the Taming tab and Find stable master onto your action bar as macros.
- **Import and export.** Guides are text starting with `!MENTOR1!`. The import checks everything and points to the exact line if something is wrong, including spells that don't exist in the game.
- **Write your own guide with an AI.** The settings contain step-by-step instructions and a ready-made prompt. Paste it into an AI chat, answer its questions, and import the result. Writing one by hand or checking one before you share it: see the [guide checklist](docs/writing-guides.md).
- **Class guides, level 1 to 60:** Hunter (Beast Mastery), Warrior (Arms), Paladin (Retribution), Priest (Shadow), Rogue (Combat), Mage (Frost), Warlock (Affliction), Shaman (Enhancement) and Druid (Feral). All guides also have an endgame part (raids, talents, stats, preparation). Each class is a separate module that only loads for that class. The standard guides cover every race of the class: race-specific notes and spells only show for your race.
- **Seven languages:** German, English, French, Spanish (EU and Latin America), Brazilian Portuguese and Russian. Game terms follow the official client wording.
- **Minimap button** with a counter of open tasks.
- **Find trainer.** One click marks the nearest class trainer (hunters: also pet trainer) for your faction, with a TomTom arrow if installed, otherwise a map pin. If the trainer is across the sea, the chat lists the boat, zeppelin, portal or tram to take, and the waypoint moves on after each ride. Trainers in zones far above your level are avoided. Trainers you visit are remembered.
- **Taming spots for hunters on the world map.** Paw pins show where tameable beasts live. The tooltip names the beast, its family, its level and the ability rank it teaches; a click sets a waypoint (TomTom arrow if installed, otherwise the game's map pin). Can be turned off in the settings.
- **Special beasts to tame (hunters).** A "Taming" tab in the guide window lists rare beasts, beasts with an unusual look or a special ability, and beasts new in Forever, split into "tameable now" and "at a higher level". Hover an entry to see the beast as a turning 3D model taken from the game; "Set waypoint" marks the nearest spot. Every entry names its sources; spots not yet confirmed in game are marked as such. A second view, "Learn abilities", shows for each pet ability the best rank for your level and the next one, each with a recommended beast to tame and a waypoint.
- **Talent advisor.** In the talent window, the talent your guide wants next gets a green frame and the word "Next", missed points an orange frame, finished talents a gold frame, and later talents show the level they are due. The tooltip says which rank comes next and shows the guide's note. Can be switched off in the settings.
- **Guide version and editions.** The window, the guide list and the import preview show the date and game version a guide is based on; the *Now* tab warns when your game is on a newer patch or the guide is more than 120 days old. A new edition of a guide never replaces the one you play: older editions stay selectable in the settings.
- **Preview before switching guides.** Before *Use*, Mentor shows how many talent points you would reset, which trainer spells are missing and roughly what they cost (prices remembered from your trainer visits), and which key items you lack. Trainer tasks show their cost, and talents spent differently from the guide get a red frame.
- **Trainer advisor.** At your class trainer (and the pet trainer for hunters), every spell gets a frame in the guide's colours: green learn now, orange catch up, silver optional, red skip, gold learned, grey not yet available, with the status as a word on each spell. The tooltip says what to do and why, with the guide's note, and one button learns everything recommended that you can afford. Can be switched off in the settings.
- **Pets tab for hunters.** The *Pets* tab shows your summoned pet's happiness and diet and the food in your bags it eats, and for every pet, also those in your stable, which pet abilities from your guide it knows and which are missing. Below: your ammo supply with the merchant ammo for your level, your quiver or ammo pouch, and the stable masters you know. Chat reminders when your pet is no longer happy or your ammo runs low (both can be turned off).
- **Stable masters on the world map (hunters).** Mentor knows the stable masters in the cities and towns from the start, also remembers every one you talk to, marks them on the world map and finds the nearest one (`/mentor stable` or a tool macro).
- **Pet abilities for hunters.** The hunter guide lists the pet trainer ranks (Growl, Great Stamina, Natural Armor, resistances) and Bite and Claw. The level book shows for every rank whether it comes from the pet trainer or from taming, which beasts teach it, the pet level and training points it needs, and which families can learn it.
- **Feedback from the game.** The letter button at the top right of the guide window, the *Feedback* button in the settings and `/mentor feedback` show a link to a short form (no account needed), a link to GitHub issues and an info block with version, class, level, race, language and guide, but no character names. Copy a link with Ctrl+C and open it in your browser; the form link already carries the info block.
- **Talent builds from talentsforever.com.** Paste a talent link into the import window: Mentor takes the talents and their order from it and keeps the trainer, macros and tips of your guide. Links without an order get one from top to bottom, which you can check on the *Levels* tab.

## Installation

Mentor Forever consists of several folders that belong together:

| Folder | Content |
|---|---|
| `MentorForever` | Core: window, import, settings, languages, graphics |
| `MentorForever_<Class>` | Guide for one class (e.g. `MentorForever_Hunter`, `MentorForever_Warrior`), loads only for that class |
| `MentorForever_Hunter` | Also the hunter features: "Taming" and "Pets" tabs, taming spots and stable masters on the world map |
| `MentorForever_Data` | Trainer and tame spot data, class quests and the talent trees of all classes, loads on demand |

1. Install it with the CurseForge app from [Mentor Forever Guide](https://www.curseforge.com/wow/addons/mentor-forever-guide), or download `MentorForever-<version>.zip` from the [latest release](https://github.com/DocCr0c/mentor-forever/releases/latest).
2. Unpack it into the `Interface/AddOns` folder of your WoW Forever client, so all `MentorForever…` folders sit directly inside `AddOns`.
3. Start the game and make sure *Mentor Forever* is enabled in the addon list.

To build the zip yourself from this repository: `python3 tools/package.py` (result in `dist/`). Releases are built by a GitHub Action from version tags; see [release/README.md](release/README.md).

## Commands

`/mentor` and `/mf` are the same.

| Command | What it does |
|---|---|
| `/mentor` | Open or close the guide window |
| `/mentor import` | Open the import window |
| `/mentor options` | Open the settings |
| `/mentor levels` | Open the window on the *Levels* tab |
| `/mentor playstyle` | Open the window on the *Playstyle* tab |
| `/mentor macros` | Open the window on the *Macros* tab |
| `/mentor quests` | Open the window on the *Quests* tab (class quests) |
| `/mentor trainer` | Mark the nearest class trainer |
| `/mentor pettrainer` | Mark the nearest pet trainer (hunters) |
| `/mentor pets` | Open the window on the *Pets* tab (hunters) |
| `/mentor stable` | Mark the nearest stable master you know (hunters) |
| `/mentor talents` | Show your talent tree as text (helps map guides to the game) |
| `/mentor feedback` | Links to the feedback form and GitHub, with an info block for bug reports |
| `/mentor debug` | Show diagnostic info to copy into a bug report |
| `/mentor reset` | Reset window position and size |

German aliases work too: `optionen`, `stufen`, `spielweise`, `makros`, `talente`, `lehrer`, `tierlehrer`, `begleiter`, `stall`.

## Languages

Mentor follows your game language. You can override it in the settings. Spell, talent, item, class and zone names are always read from the game by ID, so they match your client. If an interface text is missing, Mentor shows it in English (in German on a German client). Translators: all texts live in one file, see [tools/locales/README.md](tools/locales/README.md).

## Contributing

Ideas, bug reports and pull requests are welcome. Without a GitHub account, use the [feedback form](https://docs.google.com/forms/d/e/1FAIpQLSfcNUWUXN-MdAI8t14Nvf9e949K8x4NzOGU659ZVoz_pIS9Cg/viewform) (also linked in game via `/mentor feedback`, which adds an info block with version, class and language). Please read [CONTRIBUTING.md](CONTRIBUTING.md) and the [coding guidelines](docs/coding-guidelines.md) first. The interfaces between the parts are described in [docs/mentor/schnittstellen.md](docs/mentor/schnittstellen.md).

Tests run outside the game with Lua 5.1 through Python:

```
pip install -r tests/requirements.txt
python3 tests/run.py
```

## Repository layout

| Path | Content |
|---|---|
| `addon/` | The addon folders that get packaged |
| `tests/` | Format, import, task and smoke tests with a WoW mock, plus a check that no internal notes end up in the repository |
| `tools/` | Packaging, graphics and locale generators |
| `docs/` | Interfaces, guide checklist, data sources, logo |
| `release/` | CurseForge description and logo, release checklist ([release/README.md](release/README.md)) |
| `.github/workflows/` | The release workflow: dry build on `main`, upload on version tags |

## License

Mentor Forever is free software under the **GNU General Public License v3** ([LICENSE](LICENSE)). Contributions are accepted under the same license.

Third-party content:

- Talent trees, spell IDs and trainer levels, and spell IDs, training levels and families of pet abilities: [talentsforever.com](https://talentsforever.com), CC BY 4.0.
- The talent, spell, class and race names inside the class guides come from the WoW Forever client tables and belong to Blizzard Entertainment.
- Spawn points and patrol paths of rare beasts and the places of stable masters (Classic 1.12 world data): [CMaNGOS Classic-DB](https://github.com/cmangos/classic-db), GPL v3.
- Icons based on [game-icons.net](https://game-icons.net) by Lorc and Delapouite, CC BY 3.0.

World of Warcraft and Blizzard Entertainment are trademarks of Blizzard Entertainment, Inc. This is a fan project without any affiliation with Blizzard Entertainment. Names of spells, talents and items are read from the game at runtime and are not part of this repository's license.

---

# Mentor Forever (Deutsch)

**Ein Guide-Addon im Spiel für World of Warcraft: Forever** (Patch 1.60.1, Interface 16001).

Mentor Forever kennt deine Klasse und Stufe und sagt dir, was als Nächstes dran ist: welcher Talentpunkt, was beim Lehrer zu lernen ist und welche Makros du anlegen solltest. Was du auf früheren Stufen verpasst hast, steht in einer Nachhol-Liste. Guides sind reiner Text, du kannst eigene importieren oder dir mit einer KI einen schreiben lassen.

> Version 1.10.7. Erhältlich auf [CurseForge](https://www.curseforge.com/wow/addons/mentor-forever-guide) oder bei den [Releases](https://github.com/DocCr0c/mentor-forever/releases). Rückmeldungen und Fehlermeldungen sind sehr willkommen; was sich geändert hat, steht im [Changelog](addon/MentorForever/CHANGELOG.md).

Bilder: siehe [Screenshots](#screenshots) oben (englischer Client).

## Funktionen

**Schon da**

- **Guide-Fenster**, das Klasse und Stufe selbst erkennt. Reiter: *Jetzt*, *Stufen*, *Spielweise*, *Makros*, *Tipps*, *Quests*. Verschiebbar und in der Größe änderbar. Rahmen in den Guide-Farben (Grün jetzt, Orange nachholen, Grau noch nicht verfügbar, Gold erlernt), der nächste Schritt pulsiert.
- **Spielweise, Rotation, Werte und Ausrüstung.** Der Reiter *Spielweise* erklärt, wie die Klasse des Guides spielt, die Rotation für deinen Stufenabschnitt, die Werte-Priorität und die empfohlene Ausrüstung je Stufenabschnitt, vor dem Schlachtzug und, wo Guide-Seiten sie nennen, aus den Schlachtzügen, mit den Guide-Seiten, auf denen sie beruht. Jedes Teil zeigt, ob du es trägst, eine Alternative trägst, es dabeihast oder es noch fehlt; kleine Marken im Charakterfenster und eine Zeile im Gegenstands-Tooltip zeigen dasselbe, und Mentor meldet im Chat, wenn ein empfohlenes Teil in deiner Tasche landet (abschaltbar).
- **Klassenquests nach Stufe.** Der Reiter *Quests* zeigt die Questreihen deiner Klasse Schritt für Schritt: was als Nächstes zu tun ist, wo, und eine Schaltfläche für ein Ziel auf der Karte. Den Fortschritt liest Mentor aus deinem Questlog. Enthalten für Jäger (Zähm-Quests aller Jäger-Völker, Ogtincs Aufträge, die epische Bogen-Questreihe), Magier, Hexenmeister, Schamanen (Totem-Quests) und Druiden (Gestalt-Quests). Namen von Quests, NPCs und Gegenständen kommen aus deinem Spiel.
- **Nachhol-Liste.** Alles Offene bis zu deiner Stufe, das Älteste zuerst: Talentpunkte, Lehrerbesuche, Makros. Was das Spiel nicht prüfen kann, hakst du selbst ab; das Häkchen wird pro Charakter gespeichert und lässt sich zurücknehmen.
- **Erledigtes verschwindet von selbst.** Mentor liest aus dem Spiel, welche Talente verteilt, welche Zauber gelernt und welche Makros angelegt sind, und nimmt sie aus der Liste.
- **Makros mit einem Klick.** Legt das Makro für deinen Charakter an oder aktualisiert es, und du ziehst es auf die Aktionsleiste. Zaubernamen kommen in deiner Sprache aus dem Spiel.
- **Mentor-Werkzeuge in der Aktionsleiste.** Im Reiter Makros, Abschnitt *Mentor-Werkzeuge*, ziehst du das Guide-Fenster, Lehrer finden und (Jäger) Tierausbilder finden, den Reiter Zähmen und Stallmeister finden als Makro in deine Aktionsleiste.
- **Import und Export.** Guides sind Text, der mit `!MENTOR1!` beginnt. Der Import prüft alles und nennt bei Fehlern die genaue Zeile, auch wenn es einen Zauber im Spiel nicht gibt.
- **Eigenen Guide mit einer KI schreiben.** In den Einstellungen stehen eine Anleitung und ein fertiger Prompt. Einfach in einen KI-Chat einfügen, die Fragen beantworten und das Ergebnis importieren. Wer einen Guide von Hand schreibt oder vor dem Weitergeben prüfen will: [Checkliste für Guides](docs/writing-guides.md#deutsch).
- **Klassen-Guides, Stufe 1 bis 60:** Jäger (Tierherrschaft), Krieger (Waffen), Paladin (Vergeltung), Priester (Schatten), Schurke (Kampf), Magier (Frost), Hexenmeister (Gebrechen), Schamane (Verstärkung) und Druide (Wilder Kampf). Alle Guides haben zusätzlich einen Endgame-Teil (Schlachtzüge, Talente, Werte, Vorbereitung). Jede Klasse ist ein eigenes Modul, das nur für diese Klasse geladen wird. Die Standard-Guides decken alle Völker der Klasse ab: Hinweise und Zauber nur für ein Volk siehst du nur mit diesem Volk.
- **Sieben Sprachen:** Deutsch, Englisch, Französisch, Spanisch (EU und Lateinamerika), brasilianisches Portugiesisch und Russisch. Die Spielbegriffe folgen dem offiziellen Client.
- **Knopf an der Minikarte** mit Zähler für offene Aufgaben.
- **Lehrer finden.** Ein Klick markiert den nächsten Klassenlehrer deiner Fraktion (Jäger: auch den Tierausbilder), mit TomTom-Pfeil, falls installiert, sonst mit einer Kartenmarkierung. Liegt der Lehrer jenseits des Meeres, nennt der Chat Schiff, Zeppelin, Portal oder Tiefenbahn, und die Markierung rückt nach jeder Fahrt weiter. Lehrer in Zonen weit über deiner Stufe meidet Mentor. Besuchte Lehrer merkt sich Mentor.
- **Zähm-Orte für Jäger auf der Weltkarte.** Pfoten-Markierungen zeigen, wo zähmbare Tiere leben. Der Tooltip nennt Tier, Familie, Stufe und den Fähigkeitsrang, den es beibringt; ein Klick setzt das Ziel (TomTom-Pfeil, falls installiert, sonst die Kartenmarkierung des Spiels). In den Einstellungen abschaltbar.
- **Besondere Tiere zum Zähmen (Jäger).** Der Reiter „Zähmen“ im Guide-Fenster listet seltene Tiere, Tiere mit besonderem Aussehen oder besonderer Fähigkeit und in Forever neue Tiere, aufgeteilt in „Jetzt zähmbar“ und „Ab höherer Stufe“. Mit der Maus über einem Eintrag dreht sich das Tier als 3D-Modell aus dem Spiel; „Ziel setzen“ markiert den nächsten Ort. Jeder Eintrag hat Quellen; noch nicht im Spiel bestätigte Orte sind gekennzeichnet. Eine zweite Ansicht „Fähigkeiten lernen“ zeigt je Begleiter-Fähigkeit den besten Rang für deine Stufe und den nächsten, jeweils mit empfohlenem Tier zum Zähmen und Ziel.
- **Talent-Ratgeber.** Im Talentfenster bekommt das Talent, das dein Guide als Nächstes will, einen grünen Rahmen und das Wort „Jetzt“, verpasste Punkte einen orangen Rahmen, fertige Talente einen goldenen, und spätere Talente zeigen die Stufe, ab der sie dran sind. Der Tooltip nennt den nächsten Rang und zeigt den Hinweis aus dem Guide. Lässt sich in den Einstellungen abschalten.
- **Guide-Stand und Fassungen.** Fenster, Guide-Liste und Import-Vorschau zeigen Datum und Spielstand eines Guides; der Reiter *Jetzt* warnt, wenn dein Spiel auf einem neueren Patch ist oder der Guide älter als 120 Tage. Eine neue Fassung ersetzt nie die, die du spielst: Ältere Fassungen bleiben in den Einstellungen wählbar.
- **Vorschau vor dem Guide-Wechsel.** Vor *Verwenden* zeigt Mentor, wie viele Talentpunkte du zurücksetzen würdest, welche Lehrer-Zauber fehlen und was sie etwa kosten (Preise von deinen Lehrerbesuchen), und welche Schlüssel-Gegenstände dir fehlen. Lehrer-Aufgaben zeigen ihre Kosten, und Talente, die anders liegen als im Guide, bekommen einen roten Rahmen.
- **Lehrer-Ratgeber.** Beim Klassenlehrer (und beim Tierausbilder für Jäger) bekommt jeder Zauber einen Rahmen in den Farben des Guides: Grün jetzt erlernen, Orange nachholen, Silber optional, Rot überspringen, Gold erlernt, Grau noch nicht verfügbar, dazu der Status als Wort an jedem Zauber. Der Tooltip sagt, was zu tun ist und warum, mit dem Hinweis aus dem Guide, und ein Knopf erlernt alles Empfohlene, was dein Geld hergibt. Lässt sich in den Einstellungen abschalten.
- **Reiter „Begleiter“ für Jäger.** Der Reiter *Begleiter* zeigt Zufriedenheit und Ernährung deines gerufenen Begleiters und das Futter in deinen Taschen, das er frisst, und für jedes Tier, auch im Stall, welche Begleiter-Fähigkeiten aus deinem Guide es kann und welche fehlen. Darunter: dein Munitionsvorrat mit der Händler-Munition für deine Stufe, dein Köcher oder Munitionsbeutel und die Stallmeister, die du kennst. Erinnerungen im Chat, wenn dein Begleiter nicht mehr glücklich ist oder die Munition knapp wird (beides abschaltbar).
- **Stallmeister auf der Weltkarte (Jäger).** Mentor kennt die Stallmeister in Städten und Orten von Anfang an, merkt sich zusätzlich jeden, den du ansprichst, markiert sie auf der Weltkarte und findet den nächsten (`/mentor stall` oder ein Werkzeug-Makro).
- **Begleiter-Fähigkeiten für Jäger.** Der Jäger-Guide führt die Ränge vom Tierausbilder (Knurren, Große Ausdauer, Natürliche Rüstung, Widerstände) sowie Biss und Klaue. Das Stufenbuch zeigt zu jedem Rang, ob es ihn beim Tierausbilder oder durch Zähmen gibt, welche Tiere ihn lehren, welche Begleiterstufe und wie viele Ausbildungspunkte er braucht und welche Familien ihn lernen können.
- **Feedback aus dem Spiel.** Der Brief-Knopf oben rechts im Guide-Fenster, der Knopf *Feedback* in den Einstellungen und `/mentor feedback` zeigen einen Link zu einem kurzen Formular (ohne Konto), einen Link zu den GitHub-Issues und einen Infoblock mit Version, Klasse, Stufe, Volk, Sprache und Guide, aber ohne Charakternamen. Link mit Strg+C kopieren und im Browser öffnen; der Formular-Link bringt den Infoblock schon mit.
- **Talentverteilung von talentsforever.com.** Talent-Link ins Import-Fenster einfügen: Mentor übernimmt Talente und Reihenfolge daraus, Lehrer, Makros und Tipps deines Guides bleiben. Links ohne Reihenfolge bekommen eine von oben nach unten, die du im Reiter *Stufen* prüfen kannst.

## Installation

Mentor Forever besteht aus mehreren Ordnern, die zusammengehören:

| Ordner | Inhalt |
|---|---|
| `MentorForever` | Kern: Fenster, Import, Einstellungen, Sprachen, Grafiken |
| `MentorForever_<Klasse>` | Guide für eine Klasse (z. B. `MentorForever_Hunter`, `MentorForever_Warrior`), wird nur für diese Klasse geladen |
| `MentorForever_Hunter` | Zusätzlich die Jäger-Funktionen: Reiter „Zähmen“ und „Begleiter“, Zähm-Orte und Stallmeister auf der Weltkarte |
| `MentorForever_Data` | Daten zu Lehrern und Zähm-Orten, Klassenquests und die Talentbäume aller Klassen, wird bei Bedarf geladen |

1. Mit der CurseForge-App von [Mentor Forever Guide](https://www.curseforge.com/wow/addons/mentor-forever-guide) installieren, oder `MentorForever-<Version>.zip` aus der [neuesten Version](https://github.com/DocCr0c/mentor-forever/releases/latest) herunterladen.
2. In den Ordner `Interface/AddOns` deines WoW-Forever-Clients entpacken, sodass alle `MentorForever…`-Ordner direkt in `AddOns` liegen.
3. Spiel starten und in der Addon-Liste prüfen, dass *Mentor Forever* aktiv ist.

Die Zip-Datei selbst bauen: `python3 tools/package.py` (Ergebnis in `dist/`). Releases baut eine GitHub Action aus Versions-Tags; siehe [release/README.md](release/README.md).

## Befehle

`/mentor` und `/mf` sind gleich.

| Befehl | Was er macht |
|---|---|
| `/mentor` | Guide-Fenster öffnen oder schließen |
| `/mentor import` | Import-Fenster öffnen |
| `/mentor optionen` | Einstellungen öffnen |
| `/mentor stufen` | Fenster mit dem Reiter *Stufen* öffnen |
| `/mentor spielweise` | Fenster mit dem Reiter *Spielweise* öffnen |
| `/mentor makros` | Fenster mit dem Reiter *Makros* öffnen |
| `/mentor klassenquests` | Fenster mit dem Reiter *Quests* öffnen (Klassenquests) |
| `/mentor lehrer` | Nächsten Klassenlehrer markieren |
| `/mentor tierlehrer` | Nächsten Tierausbilder markieren (Jäger) |
| `/mentor begleiter` | Fenster auf dem Reiter *Begleiter* öffnen (Jäger) |
| `/mentor stall` | Nächsten bekannten Stallmeister markieren (Jäger) |
| `/mentor talente` | Talentbaum als Text ausgeben (hilft, Guides dem Spiel zuzuordnen) |
| `/mentor feedback` | Links zum Feedback-Formular und zu GitHub, mit Infoblock für Fehlermeldungen |
| `/mentor debug` | Infos zur Fehlersuche zum Kopieren in eine Fehlermeldung |
| `/mentor reset` | Position und Größe des Fensters zurücksetzen |

Die englischen Befehle (`options`, `levels`, `macros`, `talents`, `trainer`, `pettrainer`, `pets`, `stable`) gehen auch.

## Sprachen

Mentor richtet sich nach deiner Spielsprache, in den Einstellungen lässt sie sich ändern. Namen von Zaubern, Talenten, Gegenständen, Klassen und Zonen kommen immer per ID aus dem Spiel und passen so zu deinem Client. Fehlt ein Oberflächentext, zeigt Mentor ihn auf Englisch (im deutschen Client auf Deutsch). Für Übersetzungen: alle Texte stehen in einer Datei, siehe [tools/locales/README.md](tools/locales/README.md).

## Mitmachen

Ideen, Fehlermeldungen und Pull Requests sind willkommen. Ohne GitHub-Konto geht es über das [Feedback-Formular](https://docs.google.com/forms/d/e/1FAIpQLSfcNUWUXN-MdAI8t14Nvf9e949K8x4NzOGU659ZVoz_pIS9Cg/viewform) (auch im Spiel über `/mentor feedback`, dort mit Infoblock zu Version, Klasse und Sprache). Bitte vorher [CONTRIBUTING.md](CONTRIBUTING.md) und die [Code-Regeln](docs/coding-guidelines.md#deutsch) lesen. Die Schnittstellen zwischen den Teilen stehen in [docs/mentor/schnittstellen.md](docs/mentor/schnittstellen.md).

Die Tests laufen außerhalb des Spiels mit Lua 5.1 über Python:

```
pip install -r tests/requirements.txt
python3 tests/run.py
```

## Aufbau des Repositorys

| Pfad | Inhalt |
|---|---|
| `addon/` | Die Addon-Ordner, die gepackt werden |
| `tests/` | Tests für Format, Import, Aufgaben und Rauchtest mit WoW-Nachbildung, dazu eine Prüfung, dass keine internen Notizen ins Repository geraten |
| `tools/` | Packen, Grafiken und Sprachdateien erzeugen |
| `docs/` | Schnittstellen, Guide-Checkliste, Datenquellen, Logo |
| `release/` | CurseForge-Beschreibung und -Bild, Release-Checkliste ([release/README.md](release/README.md)) |
| `.github/workflows/` | Der Release-Workflow: Probe-Bau auf `main`, Upload bei Versions-Tags |

## Lizenz

Mentor Forever ist freie Software unter der **GNU General Public License v3** ([LICENSE](LICENSE)). Beiträge werden unter derselben Lizenz angenommen.

Fremde Inhalte:

- Talentbäume, Zauber-IDs und Lernstufen beim Lehrer sowie IDs, Lernstufen und Familien der Begleiter-Fähigkeiten: [talentsforever.com](https://talentsforever.com), CC BY 4.0.
- Die Namen von Talenten, Zaubern, Klassen und Völkern in den Klassen-Guides stammen aus den Client-Tabellen von WoW Forever und gehören Blizzard Entertainment.
- Fundorte und Laufwege seltener Tiere und die Orte der Stallmeister (Classic-Weltdaten 1.12): [CMaNGOS Classic-DB](https://github.com/cmangos/classic-db), GPL v3.
- Symbole auf Grundlage von [game-icons.net](https://game-icons.net) von Lorc und Delapouite, CC BY 3.0.

World of Warcraft und Blizzard Entertainment sind Marken von Blizzard Entertainment, Inc. Dies ist ein Fanprojekt ohne Verbindung zu Blizzard Entertainment. Namen von Zaubern, Talenten und Gegenständen werden zur Laufzeit aus dem Spiel gelesen und fallen nicht unter die Lizenz dieses Repositorys.
