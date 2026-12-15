# Writing a guide for Mentor Forever

[English](#english) · [Deutsch](#deutsch)

<a id="english"></a>

## English

A guide is complete when it covers all 51 talent points, every trainer level from 1 to 60, macros, tips and notes, and imports without errors. This checklist works for every class. The built-in hunter guide (`addon/MentorForever_Hunter/Guide.lua`) is the reference: 30 trainer levels, 127 trainer entries, 51 talent points, 9 macros.

You can write a guide by hand or with an AI. The ready-made AI prompt is in the addon settings. The rules below are the ones the import checks (`addon/MentorForever/Core/Format.lua`).

### How a guide looks

1. The first line is exactly `!MENTOR1!`.
2. After it comes one JSON object (double quotes, no comments, no trailing commas).
3. Every text is an object with language codes, for example `{"en": "…", "de": "…"}`.
4. Import it with `/mentor import` or the import button in the settings. Mentor checks the format first, then every spell ID and talent name in the game. Errors stop the import, warnings don't.

### Header

| Field | Required | Content | Rule |
| --- | --- | --- | --- |
| format | yes | `"mentor-guide"` | exactly this value |
| version | yes | `1` | exactly this value |
| id | yes | e.g. `"mage-frost-anna"` | lowercase letters, digits, hyphens, at most 48 characters, unique |
| class | yes | WARRIOR, PALADIN, HUNTER, ROGUE, PRIEST, SHAMAN, MAGE, WARLOCK, DRUID | upper case, one class |
| title | yes | text per language | at most 120 characters per language |
| author | no | your name | at most 60 characters |
| updated | no | `"2026-12-01"` | format YYYY-MM-DD |
| game | no | `"1.60.1.71139"` | game version the guide is based on: patch and build (`/dump GetBuildInfo()`) |
| edition | no | `2` | whole number 1 to 999, default 1; raise it when you change the content of a shared guide |

- [ ] The id names class and play style, e.g. `warrior-arms-anna`.
- [ ] The title names class, play style and level range, e.g. "Warrior: Arms 1–60".

Mentor shows `updated` and `game` in the window header, the guide list and the import preview, and warns when the
client runs a newer patch than `game` or when `updated` is older than 120 days. A new `edition` does not replace
the old one: whoever imports it keeps the older edition in the guide list and stays on the one they chose until
they switch.

### Talents

`talentOrder` lists 51 talent keys. Entry 1 is the point at level 10, entry 51 the point at level 60.

`talents` lists every talent used in the order, once:

| Field | Content | Rule |
| --- | --- | --- |
| key | short name, e.g. `"ff"` | lowercase letters, digits, `_`, at most 16 characters, unique |
| tree | tree from the left | 1 to 3 |
| row | row from the top | 1 to 9 |
| col | column from the left | 1 to 4 |
| max | number of ranks | 1 to 5 |
| name | official name per language | required, at most 80 characters |
| note | why this talent | optional, but recommended |
| spell | spell ID of the talent in the WoW Forever talent tree | optional; if set, Mentor finds the talent by this ID in every client language |

- [ ] Row, column and ranks match the WoW Forever talent tree, not Classic. `/mentor talents` prints your tree in the game.
- [ ] Set `spell` where you know the ID for sure. Otherwise names exactly as in the game, in every language the guide is meant for. Note that esES and esMX name some talents differently. Without `spell`, Mentor finds the talent by its name in the game's language.
- [ ] No two talents on the same field.
- [ ] No talent appears in `talentOrder` more often than it has ranks.
- [ ] The order works in the game: 5 points per row in the same tree, prerequisites (arrows) before the talent behind them. The import does not check this, so check it yourself.
- [ ] Each talent has a short reason with its value per rank, e.g. "+1% damage per rank (2/2: +2%)".

### Trainer levels

`trainer` is a list of levels `{"level": 1–60, "items": […]}`, each level once, at most 30 items per level.

| do | Meaning | spells | note |
| --- | --- | --- | --- |
| learn | learn it | required, ID of that exact rank | optional |
| optional | can be learned, not needed | required | says when it pays off |
| skip | don't learn (saves gold) | required | says why |
| info | hint without a spell, e.g. a class quest | none | required |

- [ ] Every trainer level from 1 to 60 is there (for most classes every even level, plus level 1 and the starting levels).
- [ ] Every rank the trainer offers on that level has exactly one decision: learn, optional or skip.
- [ ] Spell IDs are the IDs of the rank in WoW Forever, not copied from Classic. Mentor rejects unknown IDs in the game.
- [ ] Never guess an ID. If you are unsure, add an info item with text instead and mark it "to check".
- [ ] Class quests and spells not sold by the trainer (book, quest, talent) are info items on the right level.
- [ ] Things the class learns elsewhere (weapon skills, pets, forms) are info items or tips from the level they become available.

### Pet abilities (hunters only)

`petAbilities` has the same shape as `trainer`: levels with items (`learn`, `optional`, `skip`, `info`). `level` is the level from which the pet can learn the rank. The data module (`MentorForever_Data/PetAbilities.lua`) knows all 153 ranks with spell ID, pet level, training points, families and where they come from. Mentor shows that on its own, including which beast teaches a rank (taming spots). A rank only counts as due once both your level and your pet's level (from the data module) are high enough; until then Mentor shows it greyed out with the pet level it needs.

- [ ] Every pet trainer rank the guide wants has an item: Growl, Great Stamina, Natural Armor, the five resistances.
- [ ] Abilities that only some families learn (Bite, Claw, Dash and so on) are `optional`; Mentor names the families.
- [ ] Spell IDs are the IDs of the rank, taken from `PetAbilities.lua`, not guessed.
- [ ] Mentor ticks a `learn` rank off once the pet trainer window shows it as learned. Tamed ranks stay "no information" until then, so keep them `optional`.

### Macros

At most 18. Mentor creates them in the game.

| Field | Content | Rule |
| --- | --- | --- |
| key | e.g. `"M01"` | letters, digits, `_`, at most 12 characters, unique |
| level | create from this level | 1 to 60 |
| name | macro name per language | required, at most 16 characters in the game |
| body | macro text | spells only as `{spell:ID}`, at most 255 characters after the names are filled in |
| icon | icon | optional, icon ID or file name |
| replaces | key of an older macro | optional, replaces that one |
| note | what it is for | optional, but recommended |

- [ ] Every spell in a macro is written as `{spell:ID}`, never as a name. Mentor fills in the name in the game language.
- [ ] A macro is created only from the level at which all its spells are learned.
- [ ] A macro that replaces an earlier one names it in `replaces`.

### Tips and notes

`tips`: `{"level": 1–60, "text": {…}}`, at most 120. `notes`: `{"title": {…}, "text": {…}}`, at most 40.

- [ ] Every important level has a tip: new core ability, change of rotation, class quest, change of zone.
- [ ] A tip is one to three sentences and says what to do now.
- [ ] Play style, rotation, stat priority and gear go into `playstyle` (below), not into notes.
- [ ] Notes cover what is special about the class, e.g. pets, forms, stances, totems, poisons.

### Key items

`keyItems` (optional): `{"item": item ID, "level": 1–60, "why": {…}}`, at most 20, optional `races`. Items the guide does not work without from that level on, e.g. a quest reward the build relies on. Mentor checks bags and gear and lists missing ones as tasks.

- [ ] Every item ID from a Forever source, none guessed; the import rejects IDs the game does not know.
- [ ] Only what the guide really needs, not a wish list.

### Playstyle, rotation, stats and gear

`playstyle` (optional, tab "Playstyle", since 1.7.0):

```json
"playstyle": {
  "about": { "en": "How the spec plays and what this guide relies on" },
  "phases": [ { "level": 1, "title": { "en": "Levels 1–9" }, "text": { "en": "1. ... 2. ..." }, "spells": [ 78 ] },
              { "level": 60, "title": { "en": "Level 60: raid" }, "text": { "en": "..." } } ],
  "stats": [ { "level": 60, "order": [ "HIT", "STR", "CRIT" ], "note": { "en": "Hit up to 8 percent" },
               "title": { "en": "Fury" } } ],
  "gear": [ { "level": 60, "title": { "en": "Pre-raid" }, "items": [
    { "slot": "HEAD", "item": 12640, "alt": [ 13404 ], "place": { "en": "Blackrock Depths" }, "how": "craft",
      "note": { "en": "..." }, "derived": false } ] } ],
  "sources": [ "Icy Veins", "Warcraft Tavern" ]
}
```

- `about` (required if `playstyle` is there): how the class plays in this guide, at most 2000 characters.
- `phases` (at most 16): rotation and priorities per level range, ascending; an entry applies from its `level` until the next one. Several entries on the same level (e.g. two roles at 60) are shown together. `spells` (optional, at most 8): spell IDs for icon and tooltip.
- `stats` (at most 8): `order` with up to 12 keys: `STR` `AGI` `STA` `INT` `SPI` `AP` `RAP` `SP` `SPELLDMG` `HEAL` `HIT` `SPELLHIT` `CRIT` `SPELLCRIT` `HASTE` `MP5` `DEF` `DODGE` `PARRY` `BLOCK` `ARMOR` `WEAPONDPS` `WEAPONSKILL` `FIRERES` `NATURERES` `FROSTRES` `SHADOWRES` `ARCANERES`. `note` for caps, `title` for a role.
- `gear` (at most 10 groups with up to 24 entries): `slot` one of `HEAD` `NECK` `SHOULDER` `BACK` `CHEST` `WRIST` `HANDS` `WAIST` `LEGS` `FEET` `FINGER` `TRINKET` `MAINHAND` `OFFHAND` `TWOHAND` `SHIELD` `HOLDABLE` `RANGED` `RELIC` (two rings or trinkets are two entries), `item` and `alt` (at most 6) are item IDs, `how` one of `drop` `quest` `craft` `vendor` `reputation` `world` `pvp`, `place` a text, `derived: true` marks an entry derived from game data because no good source exists.
- `sources` (at most 8): names of the guide sites the content is based on, no links.

Mentor marks the current phase and stat set, compares the gear list with what the player wears and carries (gold worn, silver alternative worn, green in the bags or bank, orange missing), marks the slots in the character frame, adds a line to item tooltips and says in chat when a recommended item lands in the bags.

- [ ] Rotation, stats and gear come from known guide sites (and Blizzard); adapt only with evidence, never invent.
- [ ] Every item ID exists in WoW Forever; the import rejects IDs the game does not know.
- [ ] Entries derived from game data have `derived: true`.

### Languages

Codes: `de`, `en`, `fr`, `es`, `pt`, `ru` (`es` covers esES and esMX, `pt` covers ptBR). Every text needs at least one language. If a language is missing, Mentor shows English, or German in a German client.

- [ ] Game terms (talents, spells, stats) use the official names of each language, never a literal translation.

### Races

Write one guide per class and play style, not one per race. Trainer items, macros, tips and notes can carry `"races"`: the list of races the entry is for, e.g. `["TROLL", "ORC"]`. Without `races` an entry applies to everyone. Mentor shows each player only the entries for their race.

Allowed: `HUMAN`, `DWARF`, `NIGHTELF`, `GNOME`, `ORC`, `UNDEAD`, `TAUREN`, `TROLL`, `SKYBORNE`.

- [ ] Racial abilities that belong in the rotation have their own macros with `races` (e.g. Berserking for trolls).
- [ ] Race-only class spells are trainer items with `races`.
- [ ] Racial bonuses that change gear or play (weapon skills, resistances) are tips or notes with `races`.
- [ ] Every playable race of the class gets what it needs; nothing for one race is shown to another.

### Limits

| What | Maximum |
| --- | --- |
| Talents in `talents` | 120 |
| Points in `talentOrder` | 51 |
| Trainer levels | 60 |
| Items per trainer level | 30 |
| Spells per item | 8 |
| Macros | 18 |
| Tips | 120 |
| Notes | 40 |
| Characters per text | 2000 |
| Characters per title | 120 |
| Characters per macro body (before filling in names) | 1000 |

**Stops the import:** missing required fields, wrong type, values out of range, duplicate keys or levels, unknown talents in the order, too many points on a talent, spell IDs that don't exist in the game.

**Only a warning:** unknown fields, unknown language codes, wrong date format, a talent name the game doesn't find, a guide for a class other than the one you play.

### Before you share it

- [ ] First line `!MENTOR1!`, then valid JSON.
- [ ] format, version, id, class and title set; author, updated and game too.
- [ ] Changed an already shared guide: same id, `edition` raised by one, `updated` set to today.
- [ ] 51 points in `talentOrder`, each of their talents also in `talents`.
- [ ] Talent fields, ranks and names checked against the Forever tree.
- [ ] Every trainer level from 1 to 60, every rank with learn, optional or skip.
- [ ] Hunters: pet trainer ranks in `petAbilities`, family abilities as optional.
- [ ] Every spell ID from a Forever source, none guessed; anything unsure marked "to check".
- [ ] Macros only with `{spell:ID}`, from the right level, replaced ones named in `replaces`.
- [ ] Tips on the important levels, notes on play style, rotation, stats and class specials.
- [ ] All texts at least in English, with official game terms.
- [ ] Race differences marked with `races`.
- [ ] Imported in the game: preview without errors, warnings read.
- [ ] Checked once with a character of that class at a trainer.

---

<a id="deutsch"></a>

## Deutsch

Ein Guide ist vollständig, wenn er alle 51 Talentpunkte, jede Lehrerstufe von 1 bis 60, Makros, Tipps und Notizen abdeckt und ohne Fehler importiert. Diese Checkliste gilt für jede Klasse. Maßstab ist der eingebaute Jäger-Guide (`addon/MentorForever_Hunter/Guide.lua`): 30 Lehrerstufen, 127 Lehrer-Einträge, 51 Talentpunkte, 9 Makros.

Du kannst einen Guide von Hand oder mit einer KI schreiben. Den fertigen KI-Prompt findest du in den Einstellungen des Addons. Die Regeln unten sind die, die der Import prüft (`addon/MentorForever/Core/Format.lua`).

### So sieht ein Guide aus

1. Die erste Zeile ist genau `!MENTOR1!`.
2. Danach kommt ein einziges JSON-Objekt (doppelte Anführungszeichen, keine Kommentare, kein Komma am Ende).
3. Jeder Text ist ein Objekt mit Sprachcodes, z. B. `{"de": "…", "en": "…"}`.
4. Importieren mit `/mentor import` oder dem Import-Knopf in den Einstellungen. Mentor prüft zuerst das Format, dann im Spiel jede Zauber-ID und jeden Talentnamen. Fehler verhindern den Import, Hinweise nicht.

### Kopf

| Feld | Pflicht | Inhalt | Regel |
| --- | --- | --- | --- |
| format | ja | `"mentor-guide"` | genau dieser Wert |
| version | ja | `1` | genau dieser Wert |
| id | ja | z. B. `"mage-frost-anna"` | Kleinbuchstaben, Ziffern, Bindestriche, höchstens 48 Zeichen, eindeutig |
| class | ja | WARRIOR, PALADIN, HUNTER, ROGUE, PRIEST, SHAMAN, MAGE, WARLOCK, DRUID | Großbuchstaben, eine Klasse |
| title | ja | Text je Sprache | höchstens 120 Zeichen je Sprache |
| author | nein | dein Name | höchstens 60 Zeichen |
| updated | nein | `"2026-12-01"` | Form JJJJ-MM-TT |
| game | nein | `"1.60.1.71139"` | Spielstand, auf dem der Guide beruht: Patch und Build (`/dump GetBuildInfo()`) |
| edition | nein | `2` | ganze Zahl 1 bis 999, ohne Angabe 1; erhöhen, wenn du den Inhalt eines weitergegebenen Guides änderst |

- [ ] Die id nennt Klasse und Spielweise, z. B. `warrior-arms-anna`.
- [ ] Der Titel nennt Klasse, Spielweise und Stufenbereich, z. B. „Krieger: Waffen 1–60“.

Mentor zeigt `updated` und `game` im Fensterkopf, in der Guide-Liste und in der Import-Vorschau und warnt, wenn
der Client einen neueren Patch hat als `game` oder `updated` älter als 120 Tage ist. Eine neue `edition` ersetzt
die alte nicht: Wer sie importiert, behält die ältere Fassung in der Guide-Liste und bleibt bei der gewählten,
bis er wechselt.

### Talente

`talentOrder` listet 51 Talent-keys. Eintrag 1 ist der Punkt auf Stufe 10, Eintrag 51 der auf Stufe 60.

`talents` listet jedes Talent aus der Reihenfolge einmal:

| Feld | Inhalt | Regel |
| --- | --- | --- |
| key | Kurzname, z. B. `"ff"` | Kleinbuchstaben, Ziffern, `_`, höchstens 16 Zeichen, eindeutig |
| tree | Baum von links | 1 bis 3 |
| row | Reihe von oben | 1 bis 9 |
| col | Spalte von links | 1 bis 4 |
| max | Anzahl Ränge | 1 bis 5 |
| name | offizieller Name je Sprache | Pflicht, höchstens 80 Zeichen |
| note | warum dieses Talent | freiwillig, aber empfohlen |
| spell | Zauber-ID des Talents im Talentbaum von WoW Forever | freiwillig; wenn gesetzt, findet Mentor das Talent über diese ID in jeder Client-Sprache |

- [ ] Reihe, Spalte und Ränge stimmen mit dem Talentbaum von WoW Forever überein, nicht mit Classic. `/mentor talente` gibt deinen Baum im Spiel aus.
- [ ] `spell` setzen, wo die ID sicher bekannt ist. Sonst Namen genau wie im Spiel, in jeder Sprache, für die der Guide gedacht ist. Achtung: esES und esMX nennen manche Talente verschieden. Ohne `spell` findet Mentor das Talent über seinen Namen in der Sprache des Spiels.
- [ ] Keine zwei Talente auf demselben Feld.
- [ ] Kein Talent kommt in `talentOrder` öfter vor, als es Ränge hat.
- [ ] Die Reihenfolge geht im Spiel: 5 Punkte je Reihe im selben Baum, Voraussetzungen (Pfeile) vor dem Talent dahinter. Der Import prüft das nicht, also selbst kontrollieren.
- [ ] Jedes Talent hat eine kurze Begründung mit dem Wert pro Rang, z. B. „+1 % Schaden pro Rang (2/2: +2 %)“.

### Lehrerstufen

`trainer` ist eine Liste von Stufen `{"level": 1–60, "items": […]}`, jede Stufe einmal, höchstens 30 Einträge je Stufe.

| do | Bedeutung | spells | note |
| --- | --- | --- | --- |
| learn | lernen | Pflicht, ID des konkreten Rangs | freiwillig |
| optional | kann man lernen, muss nicht | Pflicht | sagt, wann es sich lohnt |
| skip | nicht lernen (spart Gold) | Pflicht | sagt, warum |
| info | Hinweis ohne Zauber, z. B. Klassenquest | keine | Pflicht |

- [ ] Jede Lehrerstufe von 1 bis 60 ist da (bei den meisten Klassen jede gerade Stufe, dazu Stufe 1 und die Startstufen).
- [ ] Jeder Rang, den der Lehrer auf dieser Stufe anbietet, hat genau eine Entscheidung: learn, optional oder skip.
- [ ] Zauber-IDs sind die IDs des Rangs in WoW Forever, nicht aus Classic übernommen. Mentor lehnt unbekannte IDs im Spiel ab.
- [ ] Nie eine ID raten. Wenn du unsicher bist, nimm einen info-Eintrag mit Text und markiere ihn „zu prüfen“.
- [ ] Klassenquests und Zauber, die es nicht beim Lehrer gibt (Buch, Quest, Talent), stehen als info-Eintrag auf der passenden Stufe.
- [ ] Was die Klasse woanders lernt (Waffenfertigkeiten, Begleiter, Formen), steht als info-Eintrag oder Tipp ab der Stufe, ab der es geht.

### Begleiter-Fähigkeiten (nur Jäger)

`petAbilities` ist genauso aufgebaut wie `trainer`: Stufen mit Einträgen (`learn`, `optional`, `skip`, `info`). `level` ist die Stufe, ab der der Begleiter den Rang lernen kann. Das Datenmodul (`MentorForever_Data/PetAbilities.lua`) kennt alle 153 Ränge mit Zauber-ID, Begleiterstufe, Ausbildungspunkten, Familien und Herkunft. Mentor zeigt das selbst an, auch welches Tier einen Rang lehrt (Zähm-Orte). Fällig ist ein Rang erst, wenn deine Stufe und die Stufe deines Begleiters (aus dem Datenmodul) reichen; bis dahin zeigt Mentor ihn grau mit der nötigen Begleiterstufe.

- [ ] Jeder Rang vom Tierausbilder, den der Guide will, hat einen Eintrag: Knurren, Große Ausdauer, Natürliche Rüstung, die fünf Widerstände.
- [ ] Fähigkeiten, die nur manche Familien lernen (Biss, Klaue, Spurt usw.), sind `optional`; Mentor nennt die Familien.
- [ ] Zauber-IDs sind die IDs des Rangs aus `PetAbilities.lua`, nicht geraten.
- [ ] Einen `learn`-Rang hakt Mentor ab, sobald das Fenster des Tierausbilders ihn als erlernt zeigt. Gezähmte Ränge bleiben bis dahin „ohne Auskunft“, deshalb besser `optional`.

### Makros

Höchstens 18. Mentor legt sie im Spiel an.

| Feld | Inhalt | Regel |
| --- | --- | --- |
| key | z. B. `"M01"` | Buchstaben, Ziffern, `_`, höchstens 12 Zeichen, eindeutig |
| level | ab dieser Stufe anlegen | 1 bis 60 |
| name | Makroname je Sprache | Pflicht, im Spiel höchstens 16 Zeichen |
| body | Makrotext | Zauber nur als `{spell:ID}`, höchstens 255 Zeichen nach dem Einsetzen der Namen |
| icon | Symbol | freiwillig, Symbol-ID oder Dateiname |
| replaces | key eines älteren Makros | freiwillig, ersetzt dieses |
| note | wozu | freiwillig, aber empfohlen |

- [ ] Jeder Zauber im Makro steht als `{spell:ID}`, nie als Name. Mentor setzt den Namen in der Spielsprache ein.
- [ ] Ein Makro wird erst ab der Stufe angelegt, auf der alle seine Zauber gelernt sind.
- [ ] Ein Makro, das ein früheres ablöst, nennt dieses in `replaces`.

### Tipps und Notizen

`tips`: `{"level": 1–60, "text": {…}}`, höchstens 120. `notes`: `{"title": {…}, "text": {…}}`, höchstens 40.

- [ ] Jede wichtige Stufe hat einen Tipp: neue Kernfähigkeit, Wechsel der Rotation, Klassenquest, Gebietswechsel.
- [ ] Ein Tipp ist ein bis drei Sätze und sagt, was jetzt zu tun ist.
- [ ] Spielweise, Rotation, Werte-Priorität und Ausrüstung gehören in `playstyle` (unten), nicht in Notizen.
- [ ] Notizen nennen, was die Klasse besonders macht, z. B. Begleiter, Formen, Haltungen, Totems, Gifte.

### Schlüssel-Gegenstände

`keyItems` (optional): `{"item": Gegenstand-ID, "level": 1–60, "why": {…}}`, höchstens 20, optional `races`. Gegenstände, ohne die der Guide ab dieser Stufe nicht funktioniert, z. B. eine Questbelohnung, auf die der Build baut. Mentor prüft Taschen und Ausrüstung und führt fehlende als Aufgabe.

- [ ] Jede Gegenstand-ID aus einer Forever-Quelle, keine geraten; der Import lehnt IDs ab, die das Spiel nicht kennt.
- [ ] Nur, was der Guide wirklich braucht, keine Wunschliste.

### Spielweise, Rotation, Werte und Ausrüstung

`playstyle` (optional, Reiter „Spielweise“, ab 1.7.0), Aufbau wie im englischen Beispiel oben:

- `about` (Pflicht, wenn `playstyle` da ist): wie die Klasse in diesem Guide spielt, höchstens 2000 Zeichen.
- `phases` (höchstens 16): Rotation und Prioritäten je Stufenabschnitt, aufsteigend; ein Eintrag gilt ab seiner `level` bis zum nächsten. Mehrere Einträge auf derselben Stufe (z. B. zwei Rollen auf 60) erscheinen zusammen. `spells` (optional, höchstens 8): Zauber-IDs für Symbol und Tooltip.
- `stats` (höchstens 8): `order` mit bis zu 12 Schlüsseln: `STR` `AGI` `STA` `INT` `SPI` `AP` `RAP` `SP` `SPELLDMG` `HEAL` `HIT` `SPELLHIT` `CRIT` `SPELLCRIT` `HASTE` `MP5` `DEF` `DODGE` `PARRY` `BLOCK` `ARMOR` `WEAPONDPS` `WEAPONSKILL` `FIRERES` `NATURERES` `FROSTRES` `SHADOWRES` `ARCANERES`. `note` für Obergrenzen, `title` für eine Rolle.
- `gear` (höchstens 10 Gruppen mit bis zu 24 Einträgen): `slot` einer von `HEAD` `NECK` `SHOULDER` `BACK` `CHEST` `WRIST` `HANDS` `WAIST` `LEGS` `FEET` `FINGER` `TRINKET` `MAINHAND` `OFFHAND` `TWOHAND` `SHIELD` `HOLDABLE` `RANGED` `RELIC` (zwei Ringe oder Schmuckstücke sind zwei Einträge), `item` und `alt` (höchstens 6) sind Gegenstand-IDs, `how` einer von `drop` `quest` `craft` `vendor` `reputation` `world` `pvp`, `place` ein Text, `derived: true` kennzeichnet einen aus Spieldaten abgeleiteten Eintrag, wenn es keine gute Quelle gibt.
- `sources` (höchstens 8): Namen der Guide-Seiten, auf denen der Inhalt beruht, keine Links.

Mentor hebt den aktuellen Abschnitt und Werte-Satz hervor, gleicht die Ausrüstungsliste mit dem ab, was angelegt und dabei ist (Gold angelegt, Silber Alternative angelegt, Grün in Tasche oder Bank, Orange fehlt), markiert die Plätze im Charakterfenster, ergänzt Gegenstands-Tooltips um eine Zeile und meldet im Chat, wenn ein empfohlenes Teil in der Tasche landet.

- [ ] Rotation, Werte und Ausrüstung stammen von bekannten Guide-Seiten (und Blizzard); nur mit Beleg anpassen, nie erfinden.
- [ ] Jede Gegenstand-ID gibt es in WoW Forever; der Import lehnt IDs ab, die das Spiel nicht kennt.
- [ ] Aus Spieldaten abgeleitete Einträge haben `derived: true`.

### Sprachen

Codes: `de`, `en`, `fr`, `es`, `pt`, `ru` (`es` gilt für esES und esMX, `pt` für ptBR). Jeder Text braucht mindestens eine Sprache. Fehlt eine Sprache, zeigt Mentor Englisch, im deutschen Client Deutsch.

- [ ] Spielbegriffe (Talente, Zauber, Werte) in den offiziellen Namen der jeweiligen Sprache, nie wörtlich übersetzt.

### Völker

Schreib einen Guide je Klasse und Spielweise, nicht einen je Volk. Lehrer-Einträge, Makros, Tipps und Notizen können `"races"` tragen: die Liste der Völker, für die der Eintrag gilt, z. B. `["TROLL", "ORC"]`. Ohne `races` gilt ein Eintrag für alle. Mentor zeigt jedem nur die Einträge für sein Volk.

Erlaubt: `HUMAN`, `DWARF`, `NIGHTELF`, `GNOME`, `ORC`, `UNDEAD`, `TAUREN`, `TROLL`, `SKYBORNE`.

- [ ] Volksfähigkeiten, die in die Rotation gehören, haben eigene Makros mit `races` (z. B. Berserker für Trolle).
- [ ] Klassenzauber nur für bestimmte Völker sind Lehrer-Einträge mit `races`.
- [ ] Volksboni, die Ausrüstung oder Spielweise ändern (Waffenfertigkeiten, Widerstände), sind Tipps oder Notizen mit `races`.
- [ ] Jedes spielbare Volk der Klasse bekommt, was es braucht; nichts für ein Volk wird einem anderen gezeigt.

### Grenzen

| Was | Höchstwert |
| --- | --- |
| Talente in `talents` | 120 |
| Punkte in `talentOrder` | 51 |
| Lehrerstufen | 60 |
| Einträge je Lehrerstufe | 30 |
| Zauber je Eintrag | 8 |
| Makros | 18 |
| Tipps | 120 |
| Notizen | 40 |
| Zeichen je Text | 2000 |
| Zeichen je Titel | 120 |
| Zeichen je Makrotext (vor dem Einsetzen der Namen) | 1000 |

**Verhindert den Import:** fehlende Pflichtfelder, falscher Typ, Werte außerhalb der Grenzen, doppelte keys oder Stufen, unbekannte Talente in der Reihenfolge, zu viele Punkte auf einem Talent, Zauber-IDs, die es im Spiel nicht gibt.

**Nur ein Hinweis:** unbekannte Felder, unbekannte Sprachcodes, falsches Datumsformat, ein Talentname, den das Spiel nicht findet, ein Guide für eine andere Klasse als die gespielte.

### Bevor du ihn weitergibst

- [ ] Erste Zeile `!MENTOR1!`, danach gültiges JSON.
- [ ] format, version, id, class und title gesetzt; author, updated und game auch.
- [ ] Einen weitergegebenen Guide geändert: gleiche id, `edition` um eins erhöht, `updated` auf heute.
- [ ] 51 Punkte in `talentOrder`, jedes Talent daraus auch in `talents`.
- [ ] Talentfelder, Ränge und Namen gegen den Forever-Baum geprüft.
- [ ] Jede Lehrerstufe von 1 bis 60, jeder Rang mit learn, optional oder skip.
- [ ] Jäger: Ränge vom Tierausbilder in `petAbilities`, Familienfähigkeiten als optional.
- [ ] Jede Zauber-ID aus einer Forever-Quelle, keine geraten; Unsicheres als „zu prüfen“ markiert.
- [ ] Makros nur mit `{spell:ID}`, ab der richtigen Stufe, abgelöste in `replaces` genannt.
- [ ] Tipps auf den wichtigen Stufen, Notizen zu Spielweise, Rotation, Werten und Klassenbesonderheiten.
- [ ] Alle Texte mindestens auf Englisch, mit offiziellen Spielbegriffen.
- [ ] Unterschiede je Volk mit `races` markiert.
- [ ] Im Spiel importiert: Vorschau ohne Fehler, Hinweise gelesen.
- [ ] Einmal mit einer Figur der Klasse beim Lehrer gegengeprüft.
