# Klassen-Guides erzeugen

Die eingebauten Standard-Guides der Klassen (`addon/MentorForever_<Klasse>/Guide.lua`) werden aus einer kurzen Quelle je Klasse erzeugt: `tools/guides/classes/<klasse>.py`. Der Generator holt Lage, Ränge, Zauber-IDs, Lernstufen und die offiziellen Namen in allen Sprachen aus den Spieldaten und prüft alles, was der Import im Spiel nicht prüfen kann. Der Jäger-Guide ist noch von Hand gepflegt.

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

- **Kopf:** `id`, `class` (WARRIOR, PALADIN, …), `updated`, `title`. `author` ist „Mentor Forever“, wenn nicht gesetzt.
- **Texte:** `T(de=…, en=…, fr=…, es=…, pt=…, ru=…)`, de und en sind Pflicht, ein Standard-Guide hat alle sechs. `es` gilt für esES und esMX, `pt` für ptBR.
- **Spielnamen nie selbst übersetzen:** `{Heroic Strike}` im Text wird je Sprache durch den offiziellen Namen aus dem Client ersetzt. Das geht für Zauber und Talente der Klasse, Volksfähigkeiten (`{Stoneform}`) und Völker (`{NIGHTELF}`). Ein unbekannter Name bricht den Bau ab. Werte-Begriffe (Stärke, Trefferwert, …) nach den GlobalStrings des Clients schreiben.
- **talents:** `key: (englischer Talentname, Begründung)`. Lage, Ränge, `spell` und Namen setzt der Generator. Jedes Talent braucht mindestens einen Punkt.
- **order:** 51 Punkte als `key:Anzahl`, erster Punkt auf Stufe 10. Geprüft wird wie im Spiel: 5 Punkte je Reihe im selben Baum, Voraussetzung voll ausgebaut, nie über dem Höchstrang.
- **trainer.spells:** Ausnahmen vom Standard „learn“, je Zauber (`"Shield Bash": ("skip", T(...))`) oder je Rang (`("Frostbolt", 1): ...`). `skip` und `optional` brauchen eine Begründung. Alle anderen Ränge, die der Klassenlehrer anbietet, stehen automatisch als „learn“ im Guide. Ränge von Talentzaubern erscheinen nur, wenn das Talent im Pfad ist. Was es nicht beim Klassenlehrer gibt (Portal-Lehrer, Buch, Quest), wird automatisch ein Hinweis mit Namen. Kennen die Spieldaten die Quelle nicht, setzt die Regel `"quest"`, `"tome"` oder `"portal"` sie (`("Instant Poison", 1): ("quest", T(...))`, Beleg in der Begründung).
- **trainer.info:** zusätzliche Hinweise `(Stufe, Text)` oder `(Stufe, Text, [Völker])`, z. B. Klassenquests.
- **macros:** `key`, `level`, `name`, `body`, `note`, optional `replaces`, `icon`, `races`. Im Text `{spell:Name}` statt Zauber-ID. Geprüft: Stufe reicht für alle Zauber, Name höchstens 16 Byte, Text nach dem Einsetzen höchstens 255 Byte, jeweils in jeder Sprache.
- **tips:** `(Stufe, Text)` oder `(Stufe, Text, [Völker])`. **notes:** `(Titel, Text)` oder `(Titel, Text, [Völker])`; `RACE_TITLE("TROLL")` ergibt „Volk: Troll“ in allen Sprachen.
- **Orte und Gegenstände:** `{place:Westfall}` setzt den offiziellen Namen einer Instanz oder eines Gebiets ein (englischer Name wie in `gamedata.json` unter `places`), `{item:12345}` den eines Gegenstands. Gegenstände stehen in `items.json`; nach neuen `{item:ID}` einmal `python3 tools/guides/fetch_gamedata.py --items` laufen lassen. NPC- und Questnamen stehen nicht im Client: nur mit Beleg für die jeweilige Sprache (z. B. lokalisierte Datenbankseite), sonst den englischen Namen und „zu prüfen“.
- **Völker:** HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE. Der Generator lehnt ein Volk ab, das die Klasse in Forever nicht spielen kann. Jedes Volk der Klasse sollte eine Notiz zu seinen Volksfähigkeiten bekommen.

## Belege

Jede Aussage im Guide braucht einen Beleg: Spieldaten, Blizzard (Entwicklernotizen, Class Deep Dives, Hotfixes) oder mindestens zwei Forever-Guides zum Abgleich; Classic-Quellen nur, wo Forever nachweislich gleich ist. Widersprechen sich Quellen, gelten Spieldaten vor Blizzard vor neueren Guides. Was nicht sicher belegt ist, steht mit Prüfvermerk im Text („(zu prüfen)“, „(to verify)“, „(à vérifier)“, „(por comprobar)“, „(a verificar)“, „(требует проверки)“) oder fehlt. Die Quellenliste je Klasse führt der Autor außerhalb des Repos.

Der Endgame-Teil steht im selben Guide: Notizen mit dem Titel „Endgame: …“ (Schlachtzüge, Raid-Talente, Werte, Rotation, Vorbereitung, Aufgabe in der Gruppe) und Tipps auf Stufe 58–60.

## Quellen und Rechte

Talentbäume, Zauber-IDs und Lernstufen: talentsforever.com (CC BY 4.0, Nennung in jeder LICENSE.txt). Namen: Client-Tabellen von WoW Forever über wago.tools (Produkt `wowf`), sie gehören Blizzard Entertainment. Texte der Guides sind eigene; keine Texte fremder Guide-Seiten übernehmen.

Bekannte Abweichungen meldet `fetch_gamedata.py` als „ABWEICHUNG“. Stand 1.60.1.71139: Drei Talente im Druiden-Baum Gleichgewicht gibt es nur per Server-Hotfix, sie haben keine `spell`-ID und nur den englischen Namen.
