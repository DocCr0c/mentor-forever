# Generating class guides

*Deutsche Fassung weiter unten: [Deutsch](#deutsch).*

The built-in standard guides of the classes (`addon/MentorForever_<Class>/Guide.lua`) are generated from a short source per class: `tools/guides/classes/<class>.py`. The generator takes position, ranks, spell IDs, training levels and the official names in all languages from the game data and checks everything that the import in the game cannot check. Since 1.10.4 this includes the hunter guide.

| File | Purpose |
|---|---|
| `fetch_gamedata.py` | Fetches the game data into `gamedata.json` (needs internet; run again after a Forever patch). |
| `gamedata.json` | Extract: talent trees (talentsforever.com, CC BY 4.0) with spell ID and names from the client, trainer spells per rank with ID and level, races and racial abilities. No tooltip texts. |
| `build_guides.py` | Generates Guide.lua, TOC and license for each class, plus `addon/MentorForever_Data/Talents.lua` for the talent link import. |
| `classes/<class>.py` | The actual work: talent path, trainer decisions, macros, tips, notes in six languages. |

Steps (same on Mac and Windows, Python 3.9+; on Windows use `python` instead of `python3` if needed):

```
python3 tools/guides/fetch_gamedata.py     # only after a patch
python3 tools/guides/build_guides.py       # all classes, or e.g. build_guides.py warrior
pip install lupa                           # once
python3 tests/run.py
```

`tests/test_guides.py` (runs as part of `run.py`) checks every class module against the import rules and the game data, and fails if a Guide.lua was changed by hand or not regenerated.

## Structure of a source

Use `classes/warrior.py` as the model. A source is a Python module with `GUIDE = {...}`:

- **Header:** `id`, `class` (WARRIOR, PALADIN, …), `updated`, `title`. `author` is "Mentor Forever" if not set. `edition` (default 1) counts the published editions; the generator writes `game` (the game version from `gamedata.json`) itself.
- **Texts:** `T(de=…, en=…, fr=…, es=…, pt=…, ru=…)`; de and en are required, a standard guide has all six. `es` covers esES and esMX, `pt` covers ptBR.
- **Never translate game names yourself:** `{Heroic Strike}` in a text is replaced per language by the official name from the client. This works for the class's spells and talents, racial abilities (`{Stoneform}`) and races (`{NIGHTELF}`). An unknown name stops the build. Write stat terms (Strength, Hit rating, …) as in the client's GlobalStrings.
- **talents:** `key: (English talent name, reason)`. The generator sets position, ranks, `spell` and names. Every talent needs at least one point.
- **order:** 51 points as `key:count`, first point at level 10. It is checked as in the game: 5 points per row in the same tree, prerequisite fully ranked, never above the maximum rank.
- **trainer.spells:** exceptions to the default "learn", per spell (`"Shield Bash": ("skip", T(...))`) or per rank (`("Frostbolt", 1): ...`). `skip` and `optional` need a reason. All other ranks the class trainer offers are in the guide as "learn" automatically. Ranks of talent spells only appear if the talent is in the path. Anything not sold by the class trainer (portal trainer, book, quest) automatically becomes a note with its name. If the game data does not know the source, the rule sets `"quest"`, `"tome"` or `"portal"` (`("Instant Poison", 1): ("quest", T(...))`, with the evidence in the reason).
- **trainer.info:** extra notes `(level, text)` or `(level, text, [races])`, e.g. class quests.
- **trainer.exclude** (1.10.4): English names of trainer spells that do not belong in the trainer list (hunter: pet abilities, which come from `petAbilities`). **trainer.ranks_after_talent:** `True` moves ranks of a talent spell to the level at which the talent path reaches it, if that is later than the training level.
- **petAbilities** (hunters, 1.10.4): `[{"level", "items": [{"do", "spells": [spell IDs], "note"}]}]`, levels ascending; every spell ID must be a rank in the class's game data.
- **macros:** `key`, `level`, `name`, `body`, `note`, optional `replaces`, `icon`, `races`. In the text use `{spell:Name}` instead of a spell ID. Checked: the level is high enough for all spells, name at most 16 bytes, text at most 255 bytes after inserting, in every language.
- **tips:** `(level, text)` or `(level, text, [races])`. **notes:** `(title, text)` or `(title, text, [races])`; `RACE_TITLE("TROLL")` gives "Race: Troll" in all languages.
- **Places and items:** `{place:Westfall}` inserts the official name of an instance or zone (English name as in `gamedata.json` under `places`), `{item:12345}` that of an item. Items are in `items.json`; after adding new `{item:ID}` or gear IDs run `python3 tools/guides/fetch_gamedata.py --items` once. Names come from the client table ItemSparse, which holds only part of the items; gear entries (`playstyle`) only need the ID to be in the table Item (stored as `known`), the game shows the name. `{item:ID}` in texts needs a name. NPC and quest names are not in the client: only with evidence for the language in question (e.g. a localized database page), otherwise the English name.
- **playstyle** (1.7.0): `about` (text), `phases` as `(level, title, text)` ascending (spell IDs come from the `{Name}` placeholders in the English text; an optional 4th element, a list of English spell names, sets them explicitly), `stats` as `(level, [keys], note or None, title or None)`, `gear` as groups `{"title", "level", "items": [{"slot", "item", "alt", "place" (English place name), "how", "note", "derived"}]}`, `sources` as plain names. Keys, slots and source kinds: `STAT_KEYS`, `GEAR_SLOTS`, `GEAR_HOW` in `build_guides.py` (same lists as `Core/Format.lua`); details in `docs/writing-guides.md`.
- **KEEP_TOC = True** in the source keeps the module's own TOC and extra files (hunter: taming and pet tabs, map pins); the generator then only writes Guide.lua.
- **Races:** HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE. The generator rejects a race that cannot play the class in Forever. Every race of the class should get a note on its racial abilities.

## New edition of a guide

Players keep the edition they chose until they switch, so an older edition must stay in the download:

```
python3 tools/guides/archive_guide.py warrior   # 1. copies the current Guide.lua to addon/MentorForever_Archive/
# 2. in classes/warrior.py: raise edition by one, set updated to today, change the content
python3 tools/guides/build_guides.py warrior    # 3. rebuild
python3 tests/run.py                            # 4. checks that every older edition is archived
```

## Evidence

Every statement in a guide needs evidence: game data, Blizzard (developer notes, class deep dives, hotfixes) or at least two Forever guides to compare; Classic sources only where Forever is shown to be the same. If sources disagree, game data comes before Blizzard, which comes before newer guides. Since 1.10.7 the built-in guides carry no "to verify" marks: a statement only one renowned guide makes is attributed to it in the text ("per Icy Veins …"), anything without evidence is left out (`tests/test_guides.py` fails on a mark). The author keeps the list of sources per class outside the repository.

The endgame part is in the same guide: notes titled "Endgame: …" (raids, raid talents, stats, rotation, preparation, role in the group) and tips at levels 58–60.

## Sources and rights

Talent trees, spell IDs and training levels: talentsforever.com (CC BY 4.0, credited in every LICENSE.txt). Names: client tables of WoW Forever via wago.tools (product `wowf`); they belong to Blizzard Entertainment. The guide texts are our own; do not copy texts from other guide sites.

`fetch_gamedata.py` reports known differences as "ABWEICHUNG" (difference). Up to 1.60.1.71139 three talents in the druid Balance tree only existed through a server hotfix; since 1.60.1.71427 they are in the client with a `spell` ID and all names.

---

<a id="deutsch"></a>

# Klassen-Guides erzeugen (Deutsch)

Die eingebauten Standard-Guides der Klassen (`addon/MentorForever_<Klasse>/Guide.lua`) werden aus einer kurzen Quelle je Klasse erzeugt: `tools/guides/classes/<klasse>.py`. Der Generator holt Lage, Ränge, Zauber-IDs, Lernstufen und die offiziellen Namen in allen Sprachen aus den Spieldaten und prüft alles, was der Import im Spiel nicht prüfen kann. Seit 1.10.4 gehört auch der Jäger-Guide dazu.

| Datei | Zweck |
|---|---|
| `fetch_gamedata.py` | Holt die Spieldaten nach `gamedata.json` (Internet nötig, nach einem Forever-Patch neu laufen lassen). |
| `gamedata.json` | Auszug: Talentbäume (talentsforever.com, CC BY 4.0) mit Zauber-ID und Namen aus dem Client, Lehrerzauber je Rang mit ID und Stufe, Völker und Volksfähigkeiten. Keine Tooltip-Texte. |
| `build_guides.py` | Erzeugt je Klasse Guide.lua, TOC und Lizenz und dazu `addon/MentorForever_Data/Talents.lua` für den Talent-Link-Import. |
| `classes/<klasse>.py` | Die eigentliche Arbeit: Talentpfad, Lehrer-Entscheidungen, Makros, Tipps, Notizen in sechs Sprachen. |

Ablauf (Mac und Windows gleich, Python 3.9+; unter Windows ggf. `python` statt `python3`):

```
python3 tools/guides/fetch_gamedata.py     # nur nach einem Patch
python3 tools/guides/build_guides.py       # alle Klassen, oder z. B. build_guides.py warrior
pip install lupa                           # einmalig
python3 tests/run.py
```

`tests/test_guides.py` (läuft in `run.py` mit) prüft jedes Klassenmodul gegen die Import-Regeln und die Spieldaten und schlägt fehl, wenn eine Guide.lua von Hand geändert wurde oder nicht neu erzeugt ist.

## Aufbau einer Quelle

Vorbild ist `classes/warrior.py`. Eine Quelle ist ein Python-Modul mit `GUIDE = {...}`:

- **Kopf:** `id`, `class` (WARRIOR, PALADIN, …), `updated`, `title`. `author` ist „Mentor Forever“, wenn nicht gesetzt. `edition` (ohne Angabe 1) zählt die veröffentlichten Fassungen; `game` (Spielstand aus `gamedata.json`) setzt der Generator selbst.
- **Texte:** `T(de=…, en=…, fr=…, es=…, pt=…, ru=…)`, de und en sind Pflicht, ein Standard-Guide hat alle sechs. `es` gilt für esES und esMX, `pt` für ptBR.
- **Spielnamen nie selbst übersetzen:** `{Heroic Strike}` im Text wird je Sprache durch den offiziellen Namen aus dem Client ersetzt. Das geht für Zauber und Talente der Klasse, Volksfähigkeiten (`{Stoneform}`) und Völker (`{NIGHTELF}`). Ein unbekannter Name bricht den Bau ab. Werte-Begriffe (Stärke, Trefferwert, …) nach den GlobalStrings des Clients schreiben.
- **talents:** `key: (englischer Talentname, Begründung)`. Lage, Ränge, `spell` und Namen setzt der Generator. Jedes Talent braucht mindestens einen Punkt.
- **order:** 51 Punkte als `key:Anzahl`, erster Punkt auf Stufe 10. Geprüft wird wie im Spiel: 5 Punkte je Reihe im selben Baum, Voraussetzung voll ausgebaut, nie über dem Höchstrang.
- **trainer.spells:** Ausnahmen vom Standard „learn“, je Zauber (`"Shield Bash": ("skip", T(...))`) oder je Rang (`("Frostbolt", 1): ...`). `skip` und `optional` brauchen eine Begründung. Alle anderen Ränge, die der Klassenlehrer anbietet, stehen automatisch als „learn“ im Guide. Ränge von Talentzaubern erscheinen nur, wenn das Talent im Pfad ist. Was es nicht beim Klassenlehrer gibt (Portal-Lehrer, Buch, Quest), wird automatisch ein Hinweis mit Namen. Kennen die Spieldaten die Quelle nicht, setzt die Regel `"quest"`, `"tome"` oder `"portal"` sie (`("Instant Poison", 1): ("quest", T(...))`, Beleg in der Begründung).
- **trainer.info:** zusätzliche Hinweise `(Stufe, Text)` oder `(Stufe, Text, [Völker])`, z. B. Klassenquests.
- **trainer.exclude** (1.10.4): englische Namen von Lehrer-Zaubern, die nicht in die Lehrer-Liste gehören (Jäger: Begleiter-Fähigkeiten, die aus `petAbilities` kommen). **trainer.ranks_after_talent:** `True` verschiebt Ränge eines Talentzaubers auf die Stufe, auf der der Talentpfad das Talent erreicht, wenn das später als die Lernstufe ist.
- **petAbilities** (Jäger, 1.10.4): `[{"level", "items": [{"do", "spells": [Zauber-IDs], "note"}]}]`, Stufen aufsteigend; jede Zauber-ID muss ein Rang in den Spieldaten der Klasse sein.
- **macros:** `key`, `level`, `name`, `body`, `note`, optional `replaces`, `icon`, `races`. Im Text `{spell:Name}` statt Zauber-ID. Geprüft: Stufe reicht für alle Zauber, Name höchstens 16 Byte, Text nach dem Einsetzen höchstens 255 Byte, jeweils in jeder Sprache.
- **tips:** `(Stufe, Text)` oder `(Stufe, Text, [Völker])`. **notes:** `(Titel, Text)` oder `(Titel, Text, [Völker])`; `RACE_TITLE("TROLL")` ergibt „Volk: Troll“ in allen Sprachen.
- **Orte und Gegenstände:** `{place:Westfall}` setzt den offiziellen Namen einer Instanz oder eines Gebiets ein (englischer Name wie in `gamedata.json` unter `places`), `{item:12345}` den eines Gegenstands. Gegenstände stehen in `items.json`; nach neuen `{item:ID}` oder Ausrüstungs-IDs einmal `python3 tools/guides/fetch_gamedata.py --items` laufen lassen. Namen kommen aus der Client-Tabelle ItemSparse, die nur einen Teil der Gegenstände enthält; Ausrüstungseinträge (`playstyle`) brauchen nur die ID in der Tabelle Item (gespeichert als `known`), den Namen zeigt das Spiel. `{item:ID}` in Texten braucht einen Namen. NPC- und Questnamen stehen nicht im Client: nur mit Beleg für die jeweilige Sprache (z. B. lokalisierte Datenbankseite), sonst den englischen Namen.
- **playstyle** (1.7.0): `about` (Text), `phases` als `(Stufe, Titel, Text)` aufsteigend (Zauber-IDs kommen aus den `{Name}`-Platzhaltern im englischen Text; ein optionales 4. Element, eine Liste englischer Zaubernamen, legt sie ausdrücklich fest), `stats` als `(Stufe, [Schlüssel], Notiz oder None, Titel oder None)`, `gear` als Gruppen `{"title", "level", "items": [{"slot", "item", "alt", "place" (englischer Ortsname), "how", "note", "derived"}]}`, `sources` als reine Namen. Schlüssel, Plätze und Herkunftsarten: `STAT_KEYS`, `GEAR_SLOTS`, `GEAR_HOW` in `build_guides.py` (dieselben Listen wie `Core/Format.lua`); Einzelheiten in `docs/writing-guides.md`.
- **KEEP_TOC = True** in der Quelle behält die eigene TOC und Zusatzdateien des Moduls (Jäger: Reiter Zähmen und Begleiter, Kartensymbole); der Generator schreibt dann nur Guide.lua.
- **Völker:** HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE. Der Generator lehnt ein Volk ab, das die Klasse in Forever nicht spielen kann. Jedes Volk der Klasse sollte eine Notiz zu seinen Volksfähigkeiten bekommen.

## Neue Fassung eines Guides

Spieler behalten die gewählte Fassung, bis sie wechseln. Darum muss die ältere Fassung im Download bleiben:

```
python3 tools/guides/archive_guide.py warrior   # 1. kopiert die aktuelle Guide.lua nach addon/MentorForever_Archive/
# 2. in classes/warrior.py: edition um eins erhöhen, updated auf heute, Inhalt ändern
python3 tools/guides/build_guides.py warrior    # 3. neu bauen
python3 tests/run.py                            # 4. prüft, dass jede ältere Fassung archiviert ist
```

## Belege

Jede Aussage im Guide braucht einen Beleg: Spieldaten, Blizzard (Entwicklernotizen, Class Deep Dives, Hotfixes) oder mindestens zwei Forever-Guides zum Abgleich; Classic-Quellen nur, wo Forever nachweislich gleich ist. Widersprechen sich Quellen, gelten Spieldaten vor Blizzard vor neueren Guides. Seit 1.10.7 tragen die eingebauten Guides keine Prüfvermerke („zu prüfen“) mehr: Was nur ein renommierter Guide nennt, wird ihm im Text zugeschrieben („laut Icy Veins …“), was keinen Beleg hat, fehlt (`tests/test_guides.py` schlägt bei einem Vermerk fehl). Die Quellenliste je Klasse führt der Autor außerhalb des Repos.

Der Endgame-Teil steht im selben Guide: Notizen mit dem Titel „Endgame: …“ (Schlachtzüge, Raid-Talente, Werte, Rotation, Vorbereitung, Aufgabe in der Gruppe) und Tipps auf Stufe 58–60.

## Quellen und Rechte

Talentbäume, Zauber-IDs und Lernstufen: talentsforever.com (CC BY 4.0, Nennung in jeder LICENSE.txt). Namen: Client-Tabellen von WoW Forever über wago.tools (Produkt `wowf`), sie gehören Blizzard Entertainment. Texte der Guides sind eigene; keine Texte fremder Guide-Seiten übernehmen.

Bekannte Abweichungen meldet `fetch_gamedata.py` als „ABWEICHUNG“. Bis 1.60.1.71139 gab es drei Talente im Druiden-Baum Gleichgewicht nur per Server-Hotfix; seit 1.60.1.71427 stehen sie mit `spell`-ID und allen Namen im Client.
