<!--
Changelog of Mentor Forever. Format: Keep a Changelog 1.1.0 (https://keepachangelog.com/en/1.1.0/), versions follow
Semantic Versioning (rule V3).
How to maintain it:
- Newest version on top. Collect changes under "## [Unreleased]". For a release, rename it to
  "## [<version>] - <YYYY-MM-DD>" with the same version as `## Version` in every TOC (rule V6), and start a new
  empty "## [Unreleased]".
- Groups in this order, only those with entries: ### Added, ### Changed, ### Removed, ### Fixed.
- English first, then "### Deutsch" with the same groups as #### Neu, #### Geändert, #### Entfernt, #### Behoben.
  Translate the meaning, not word for word.
- One line per change, from the player's point of view: what is different, not which file.
- Spell and talent names as they appear in the English and German client.
- Release notes for GitHub and CurseForge are cut from this file: `python3 tools/release_notes.py <version>`.

Deutsch: Änderungsliste von Mentor Forever im Format „Keep a Changelog“, Versionen nach SemVer. Neueste Version oben,
Änderungen sammeln sich unter „## [Unreleased]“; beim Release wird daraus „## [<Version>] - <JJJJ-MM-TT>“ wie in den
TOCs. Gruppen Added/Changed/Removed/Fixed, darunter „### Deutsch“ mit #### Neu/Geändert/Entfernt/Behoben. Die
Versionshinweise für GitHub und CurseForge schneidet `tools/release_notes.py` aus dieser Datei.
-->

# Changelog

All notable changes to Mentor Forever are documented in this file. The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project follows
[Semantic Versioning](https://semver.org/spec/v2.0.0.html). Versions 0.1.0 to 0.3.2 were test builds and not published.

Alle wichtigen Änderungen an Mentor Forever stehen in dieser Datei, im Format „Keep a Changelog“ und mit Versionen
nach „Semantic Versioning“. Die Versionen 0.1.0 bis 0.3.2 waren Testversionen und wurden nicht veröffentlicht.

## [Unreleased]

Nothing yet. / Noch nichts.

## [1.10.7] - 2026-12-15

All nine guides without "to verify" notes, raid gear for four classes, and stable masters on the map from the start.

### Added

- New guide editions for all nine classes (game version 1.60.1.71427). The previous editions stay selectable under Settings.
- Raid gear: the Priest (Shadow), Mage (Frost), Warlock (Affliction) and Druid (Feral) guides list the best pieces from Hyjal Summit, The Barrow Deeps and Onyxia's Lair at level 60, as Wowhead lists them, with the boss that drops them. For the tier pieces the guide names the boss whose token you trade at Loren Ravenlock on Mount Hyjal. For Hunter, Warrior, Rogue, Paladin and Shaman no well-known guide site lists raid gear as of 15 December, so their guides list none.
- Hunters: Mentor knows 44 stable masters in the cities and towns from the start (map, "find nearest" and the pets tab), not only the ones you have visited.
- Pets tab: a pet ability that your current pet's family cannot learn is shown in red with the note "Your pet (family) cannot learn this".
- Settings: an imported guide that is older than the built-in guide with the same ID now says "older than the built-in guide, not used" instead of only greying out its button.

### Changed

- The guides no longer contain "to verify" notes. Each of the 72 remaining places was checked against the game data and well-known guide sites: confirmed and kept, attributed to the one source that names it, or taken out.
- Corrections found on the way, for example: Paladin coins drop from dungeon bosses from level 55, not 50; the Shaman's Voodoo Feathers come from the Sunken Temple, not Zul'Farrak; the Warrior raid talents follow Icy Veins (Fury for raids); the raids opened on 9 December and now appear with their names from the game.
- Places and merchants from data sources now say where they come from ("Location from data sources, not from the game") instead of "to verify". This also covers the spawn points of rare beasts from the Classic data.

### Deutsch

Alle neun Guides ohne „zu prüfen“, Raid-Ausrüstung für vier Klassen und Stallmeister von Anfang an auf der Karte.

#### Neu

- Neue Guide-Fassungen für alle neun Klassen (Spielstand 1.60.1.71427). Die bisherigen Fassungen bleiben in den Einstellungen wählbar.
- Raid-Ausrüstung: Die Guides für Priester (Schatten), Magier (Frost), Hexenmeister (Gebrechen) und Druide (Wilder Kampf) nennen die besten Teile aus Hyjalgipfel, Die Tiefengrabhügel und Onyxias Hort auf Stufe 60, wie Wowhead sie führt, mit dem Boss, der sie fallen lässt. Bei den Set-Teilen nennt der Guide den Boss, dessen Marke du bei Loren Ravenlock am Hyjal eintauschst. Für Jäger, Krieger, Schurke, Paladin und Schamane führt Stand 15. Dezember keine bekannte Guide-Seite Raid-Ausrüstung, daher nennen ihre Guides keine.
- Jäger: Mentor kennt von Anfang an 44 Stallmeister in Städten und Orten (Karte, „Nächsten finden“ und Reiter „Begleiter“), nicht nur die besuchten.
- Reiter „Begleiter“: Eine Tierfähigkeit, die die Familie deines aktuellen Begleiters nicht lernen kann, erscheint rot mit dem Hinweis „Dein Begleiter (Familie) kann das nicht lernen“.
- Einstellungen: Ein importierter Guide, der älter ist als der eingebaute mit derselben Kennung, sagt jetzt „älter als der eingebaute Guide, wird nicht verwendet“, statt nur den Knopf auszugrauen.

#### Geändert

- Die Guides enthalten keine „zu prüfen“-Vermerke mehr. Jede der 72 übrigen Stellen wurde mit den Spieldaten und bekannten Guide-Seiten abgeglichen: bestätigt und behalten, der einen Quelle zugeschrieben, die sie nennt, oder herausgenommen.
- Dabei gefundene Korrekturen, zum Beispiel: Paladin-Münzen fallen ab Stufe 55 bei Dungeon-Bossen, nicht ab 50; die Voodoo-Federn des Schamanen kommen aus dem Versunkenen Tempel, nicht aus Zul'Farrak; die Raid-Talente des Kriegers folgen Icy Veins (Furor für Schlachtzüge); die Schlachtzüge sind seit 9. Dezember offen und stehen jetzt mit ihren Namen aus dem Spiel im Guide.
- Orte und Händler aus Datenquellen sagen jetzt, woher sie stammen („Ort laut Datenquellen, nicht aus dem Spiel“), statt „zu prüfen“. Das gilt auch für die Fundorte seltener Tiere aus den Classic-Daten.

## [1.10.6] - 2026-12-15

Rare and special beasts show all their known spawn points on the map.

### Fixed

- World map: rare and special beasts show all their known spawn points instead of only one to three. There are now 150 paw markers for them instead of 74, for example 4 for Broken Tooth in the Badlands and 14 along the north of Duskwood for Lupos. The markers cover spawn places and patrol paths.
- Taming tab: "Set waypoint" and the recommended beast under "Learn abilities" lead to the nearest of all spawn points.

### Changed

- Spawn points of Classic beasts come from the open CMaNGOS Classic-DB (world data of 1.12) and are still marked as not yet confirmed for Forever. Gargantuan Plaguebat has all five places Petopia names, Tainted Hyjal Bear the edges of both areas.

### Deutsch

Seltene und besondere Tiere zeigen alle bekannten Fundorte auf der Karte.

#### Behoben

- Weltkarte: Seltene und besondere Tiere zeigen alle bekannten Fundorte statt nur einen bis drei. Für sie gibt es jetzt 150 Pfoten-Markierungen statt 74, zum Beispiel 4 für Broken Tooth im Ödland und 14 im Norden von Dämmerwald für Lupos. Die Markierungen zeigen Fundorte und Laufwege.
- Reiter „Zähmen“: „Ziel setzen“ und das empfohlene Tier unter „Fähigkeiten lernen“ führen zum nächsten aller Fundorte.

#### Geändert

- Die Fundorte der Classic-Tiere stammen aus der offenen CMaNGOS Classic-DB (Weltdaten von 1.12) und sind weiter als für Forever noch nicht bestätigt markiert. Gargantuan Plaguebat hat alle fünf Orte, die Petopia nennt, Tainted Hyjal Bear die Ränder beider Gebiete.

## [1.10.5] - 2026-12-08

Open guide points researched again, missing trainers added, two small fixes.

### Added

- Find trainer: 19 more trainers with position, among them the three Alliance shaman trainers (Ingrid Dunwald in Kharanos, Eldrun Stormbreaker in Ironforge, Farseer Maret Firetend in The Hinterlands) and the trainers on Zephras Isle. Before, Mentor only learned them on your first visit.

### Changed

- All nine class guides: new editions after a second research round. 72 of 144 points marked "to verify" are now backed by game data or at least two Forever guides, or corrected; the rest stays marked. Raid notes stay as they are until the raids open. The previous editions stay selectable in the guide list.
- Mage: Tier 0.5 head, wrists and gloves with their Forever item numbers; the vendor of the Tarnished Undermine Real is named (port town in southern Stranglethorn Vale).
- Warlock: demons know their first rank when summoned; Imp, Voidwalker and Felhunter chains confirmed for all races; hit cap 17% against bosses (Suppression covers 5%); Wand of Biting Cold comes from Alterac Valley quests.
- Paladin: boss names in the gear notes from the game; the level 40 warhorse comes from a class quest, not the trainer; the Alliance epic charger chain ends in Scholomance (350 gold in total); the Undead weapon quest starts at 18.
- Priest: Tier 0.5 parts 1 to 4 as quests; random-stat items with the Shadow damage to look for; the level 50 class quest gives one of three items.
- Shaman: the totems of rank 1 come from the element quests for every race; the totem items are required to place totems (game data); the Horde gets the level 30 weapon chain too; the Ironforge Greathammer is Alliance only.
- Druid: Growl, Maul and Teleport: Moonglade come with class quests; Shred is bought at the trainer; the level 50 Sunken Temple quest is for both factions.
- Rogue: corrected class quests at 10, 16, 20, 24 and 50 and the "C" letter chain; Sap is optional for the poison quest; hit for poisons 17%.
- Warrior: chest quest and reputation of the gloves confirmed; consumables both guides name.
- Hunter: Aimed Shot and Multi-Shot share their cooldown; Bloodseeker comes from Alterac Valley quests.

### Fixed

- Macros: if you delete a Mentor macro, Mentor forgets it. A macro you later create under the same name is no longer treated as Mentor's and is never overwritten.
- Language change: an open import or copy window (export, talent readout) switches to the new language at once instead of after reopening.

### Deutsch

Offene Guide-Stellen nachrecherchiert, fehlende Lehrer ergänzt, zwei kleine Fehler behoben.

#### Neu

- Lehrer finden: 19 weitere Lehrer mit Ort, darunter die drei Allianz-Schamanenlehrer (Ingrid Dunwald in Kharanos, Eldrun Stormbreaker in Ironforge, Farseer Maret Firetend im Hinterland) und die Lehrer auf Zephras Isle. Bisher lernte Mentor sie erst beim ersten Besuch.

#### Geändert

- Alle neun Klassen-Guides: neue Fassungen nach einer zweiten Recherche. 72 der 144 Stellen „zu prüfen“ sind jetzt mit Spieldaten oder mindestens zwei Forever-Guides belegt oder korrigiert; der Rest bleibt markiert. Hinweise zu den Schlachtzügen bleiben bis zu deren Start unverändert. Die bisherigen Fassungen bleiben in der Guide-Liste wählbar.
- Magier: Tier-0,5-Kopf, -Armschienen und -Handschuhe mit ihren Forever-Nummern; der Händler für den Angelaufenen Real aus Undermine ist benannt (Hafenstadt im Süden des Schlingendorntals).
- Hexenmeister: Dämonen kennen ihren ersten Rang schon beim Beschwören; Wichtel-, Leerwandler- und Teufelsjäger-Kette für alle Völker bestätigt; Trefferwert 17 % gegen Bosse (Unterdrückung deckt 5 %); der Zauberstab der beißenden Kälte kommt aus Quests im Alteractal.
- Paladin: Bossnamen in den Ausrüstungshinweisen aus dem Spiel; das Schlachtross mit 40 kommt aus einer Klassenquest, nicht vom Lehrer; die Streitross-Kette der Allianz endet in Scholomance (insgesamt 350 Gold); die Waffenquest der Untoten beginnt mit 18.
- Priester: Tier 0,5 Teil 1 bis 4 als Quests; Gegenstände mit Zufallswerten mit dem Schattenschaden, auf den du achten solltest; die Klassenquest mit 50 gibt einen von drei Gegenständen.
- Schamane: die Totems im ersten Rang kommen für alle Völker aus den Elementquests; die Totem-Gegenstände braucht man zum Setzen der Totems (Spieldaten); die Horde hat die Waffen-Kette mit 30 ebenfalls; der „Ironforge Greathammer“ aus der Dungeon-Quest ist nur für die Allianz.
- Druide: Knurren, Zermalmen und Teleportieren: Moonglade kommen mit Klassenquests; Schreddern kaufst du beim Lehrer; die Quest im Versunkenen Tempel mit 50 gibt es für beide Fraktionen.
- Schurke: Klassenquests mit 10, 16, 20, 24 und 50 sowie die Kette mit dem Brief von „C“ korrigiert; Kopfnuss ist bei der Gift-Quest nur hilfreich; Trefferwert für Gifte 17 %.
- Krieger: Brust-Quest und Ruf für die Handschuhe bestätigt; Verbrauchsgüter, die beide Guides nennen.
- Jäger: Gezielter Schuss und Mehrfachschuss teilen sich die Abklingzeit; Blutsucher kommt aus Quests im Alteractal.

#### Behoben

- Makros: Löschst du ein Mentor-Makro, vergisst Mentor es. Ein Makro, das du danach mit demselben Namen anlegst, gilt nicht mehr als Mentors und wird nie überschrieben.
- Sprachwechsel: Ein offenes Import- oder Kopierfenster (Export, Talent-Auslesen) wechselt sofort in die neue Sprache, nicht erst nach dem erneuten Öffnen.

## [1.10.4] - 2026-12-03

The hunter guide is now built like the guides of the other classes.

### Added

- Hunter guide: an endgame part like the other classes: raids and dungeons, spec and raid talents, respeccing, preparation (hit chance up to 8%) and your role in the group. Statements that are not settled before the raids open are marked "to verify".
- Hunter guide: a note for every hunter race on its racial abilities, e.g. which ones to use together with Bestial Wrath and Rapid Fire.
- Hunter guide: tip at level 58 on the Onyxia attunement; the level 60 tip points to the endgame notes and the pre-raid gear.

### Changed

- Hunter guide: new edition 3. Edition 2 stays selectable in the guide list, so you can keep playing it.
- Hunter guide: now generated from the game data like all other class guides; trainer levels, ranks and names are checked automatically.

### Deutsch

Der Jäger-Guide ist jetzt so aufgebaut wie die Guides der anderen Klassen.

#### Neu

- Jäger-Guide: ein Endgame-Teil wie bei den anderen Klassen: Schlachtzüge und Dungeons, Spezialisierung und Raid-Talente, Umskillen, Vorbereitung (Trefferchance bis 8 %) und deine Aufgabe in der Gruppe. Was vor dem Start der Schlachtzüge noch nicht feststeht, ist mit „zu prüfen“ markiert.
- Jäger-Guide: zu jedem Jäger-Volk eine Notiz zu seinen Volksfähigkeiten, z. B. welche du zusammen mit Zorn des Wildtiers und Schnellfeuer einsetzt.
- Jäger-Guide: Tipp auf Stufe 58 zur Onyxia-Zugangsquest; der Tipp auf Stufe 60 verweist auf die Endgame-Notizen und die Ausrüstung vor dem Schlachtzug.

#### Geändert

- Jäger-Guide: neue Fassung 3. Fassung 2 bleibt in der Guide-Liste wählbar, damit du sie weiterspielen kannst.
- Jäger-Guide: wird jetzt wie alle anderen Klassen-Guides aus den Spieldaten erzeugt; Lernstufen, Ränge und Namen werden automatisch geprüft.

## [1.10.3] - 2026-12-02

Fixes from a play test of 1.10.2 with a level 13 hunter.

### Fixed

- Character window: a slot where you already wear something as good as the recommendation (by item level) shows a check mark and says so in its tooltip, together with the recommendation. Before, the mark and tooltip lines simply disappeared.
- Character window and Playstyle tab: such slots now count as covered in the gear summary (it read 0/2 although the bow was better than the recommended gun), and the gear row says "You already wear something as good or better".
- Playstyle tab: crafted items you do not have say that you can also get them from a crafter or the auction house, so the profession no longer reads like a requirement.

### Deutsch

Korrekturen aus einem Spieltest von 1.10.2 mit einem Jäger auf Stufe 13.

#### Behoben

- Charakterfenster: Ein Platz, an dem du schon Gleichwertiges oder Besseres als die Empfehlung trägst (nach Gegenstandsstufe), zeigt ein Häkchen und sagt das im Tooltip, zusammen mit der Empfehlung. Vorher verschwanden Symbol und Tooltip-Zeilen einfach.
- Charakterfenster und Reiter „Spielweise“: Solche Plätze zählen in der Ausrüstungs-Übersicht als erledigt (dort stand 0/2, obwohl der Bogen besser war als das empfohlene Gewehr), und die Zeile sagt „Du trägst schon Gleichwertiges oder Besseres“.
- Reiter „Spielweise“: Hergestellte Teile, die du nicht hast, sagen, dass du sie auch von einem Handwerker oder im Auktionshaus bekommst. Der Beruf liest sich so nicht mehr wie eine Voraussetzung.

## [1.10.2] - 2026-12-02

Fixes from a play test of 1.10.1 with a level 13 hunter.

### Fixed

- Pets tab: ammunition and quivers show their names again instead of "Item 3030" while the game has not loaded the item yet.
- Window: the selected tab uses the same font size and position as the other tabs.
- Macros tab: macros for a later level are clearly greyed out (icon, text and button). A macro that replaces one you have not created yet says so ("replaces Traps (not created yet)"), which is why it offers "Create".
- Tips: the arrow and minus signs the game font cannot draw (shown as empty boxes) are replaced in all guides and languages.
- Tips: a macro is no longer named twice (it read "Melee" (Melee)).
- Talent window: the arrows between talents no longer run through the "Level N" labels.

### Deutsch

Korrekturen aus einem Spieltest von 1.10.1 mit einem Jäger auf Stufe 13.

#### Behoben

- Reiter „Begleiter“: Munition und Köcher zeigen wieder ihren Namen statt „Gegenstand 3030“, solange das Spiel den Gegenstand noch nicht geladen hat.
- Fenster: Der gewählte Reiter hat dieselbe Schriftgröße und Höhe wie die anderen.
- Reiter „Makros“: Makros für eine spätere Stufe sind deutlich grau (Symbol, Text und Knopf). Ein Makro, das ein noch nicht angelegtes ersetzt, sagt das („ersetzt Fallen (noch nicht angelegt)“), deshalb steht dort „Anlegen“.
- Tipps: Pfeil und Minuszeichen, die die Spielschrift nicht kennt (leere Kästchen), sind in allen Guides und Sprachen ersetzt.
- Tipps: Ein Makro wird nicht mehr doppelt genannt (dort stand „Nahkampf“ (Nahkampf)).
- Talentfenster: Die Pfeile zwischen den Talenten laufen nicht mehr durch die Beschriftung „Stufe N“.

## [1.10.1] - 2026-12-02

Fixes from a play test with a level 13 hunter that was updated from 1.0.0.

### Added

- Now tab: every open task has a tick box. Tick off what you have already done (for example a quest the game cannot check); it moves to "Checked off" at the bottom, is saved per character and can be unticked again.

### Fixed

- Macros: macros Mentor created in 1.0.0 are recognised again instead of being reported as "your own macro with the same name".
- Macros tab: guide texts name macros by their name instead of internal codes like "M06"; a macro that replaces an existing one offers "Update" instead of "Create"; macros for a later level are greyed out.
- Quests tab: chains for a later level (or closed ones) are folded to one row with the number of quests and can be shown with one click; English quest and NPC names are marked as such on non-English clients; "Set waypoint" now also writes where the target is, how far away, and the route by ship or zeppelin to chat.
- Pets tab: a pet without its own name no longer shows its family twice; one known stable master is named in the singular.
- Character window: no item is recommended over a better one you already wear (a level 5 gun was suggested over a level 11 bow).
- Window: all tabs use the same font size; a long header line puts the guide date on its own line instead of running into the tabs; lines in the lists have a little more room, so a grey line no longer touches the line above it.

### Deutsch

Korrekturen aus einem Spieltest mit einem Jäger auf Stufe 13, der von 1.0.0 aktualisiert wurde.

#### Neu

- Neu, Reiter „Jetzt“: Jede offene Aufgabe hat ein Häkchenfeld. Hake ab, was du schon erledigt hast (zum Beispiel eine Quest, die das Spiel nicht prüfen kann); sie wandert nach unten zu „Abgehakt“, wird pro Charakter gespeichert und lässt sich wieder zurücknehmen.

#### Behoben

- Makros: Makros, die Mentor in 1.0.0 angelegt hat, werden wieder erkannt, statt als „eigenes Makro mit gleichem Namen“ gemeldet zu werden.
- Reiter „Makros“: Guide-Texte nennen Makros mit ihrem Namen statt mit internen Kürzeln wie „M06“; ein Makro, das ein vorhandenes ersetzt, bietet „Aktualisieren“ statt „Anlegen“; Makros für eine spätere Stufe sind grau.
- Reiter „Quests“: Reihen für eine spätere Stufe (oder geschlossene) sind zu einer Zeile mit der Zahl der Quests eingeklappt und lassen sich mit einem Klick zeigen; englische Quest- und NPC-Namen sind in nicht englischen Clients als solche markiert; „Ziel setzen“ schreibt jetzt auch in den Chat, wo das Ziel liegt, wie weit es entfernt ist und den Weg per Schiff oder Zeppelin.
- Reiter „Begleiter“: Ein Tier ohne eigenen Namen zeigt seine Familie nicht mehr doppelt; ein bekannter Stallmeister steht in der Einzahl.
- Charakterfenster: Es wird kein Gegenstand mehr empfohlen, wenn du schon einen besseren trägst (ein Gewehr für Stufe 5 wurde statt eines Bogens für Stufe 11 vorgeschlagen).
- Fenster: Alle Reiter haben dieselbe Schriftgröße; eine lange Kopfzeile setzt das Guide-Datum in eine eigene Zeile, statt in die Reiter zu laufen; Zeilen in den Listen haben etwas mehr Abstand, damit eine graue Zeile die Zeile darüber nicht mehr berührt.

## [1.10.0] - 2026-12-02

Final bug-fix release: a review of all code since 1.0.0. No new features; from now on only the guides are updated.

### Fixed

- Pets tab: your own pet no longer shows up under "In the stable" while it is dismissed or dead.
- Pets tab: the remembered stable is no longer emptied when the game sends a stable update away from the stable master.
- Pets tab: happiness, food, ammunition and item names update while the tab is open, and the pet's family icon shows even if the Taming tab was never opened.
- Ammunition: no ammo warnings or ammo advice when the realm does not need ammunition; an ammo pouch no longer counts as a quiver for arrows (and the other way round).
- Pet abilities: for a pet family Mentor cannot recognise, abilities only some families learn are no longer listed as missing.
- Quests tab: Skyborne only see the class quest chains of their own faction.
- Quests tab: quests or items the game cannot load no longer make the tab redraw over and over.
- Macros: Mentor now knows that a character has 30 macro slots (not 18), so guide macros no longer end up as account-wide macros early.
- Waypoints: a quest, taming or stable waypoint is no longer removed or moved by an older "Find trainer" route.
- Find trainer: weapon masters and other trainers without spells of your guide are no longer remembered as class trainers from your next visit on.
- Guide switch preview: only counts spells and items for your own race (priest racial spells were listed as missing).
- Guides: characters that never chose a guide also use a newer imported copy of the built-in guide; a pinned edition is found even when the other copy with the same ID is newer.
- Import: a playstyle with a stat or "how" value that is not text is refused instead of breaking the Playstyle tab later; error line numbers are right again when the text starts with a code fence.
- Playstyle tab: unknown values show as written instead of as an internal key; Mentor's lines in the character window tooltips appear right away.
- Window: switching tabs starts at the top of the list.
- Levels tab: when two macros replace the same macro, the earlier replacement already hides it.
- Checking a talent link no longer hides the notice that your chosen guide edition is missing; bug reports only say "from talent link" for such guides.

### Deutsch

Letztes Fehlerkorrektur-Release: eine Durchsicht des ganzen Codes seit 1.0.0. Keine neuen Funktionen; ab jetzt werden nur noch die Guides aktualisiert.

#### Behoben

- Reiter „Begleiter“: Dein eigenes Tier steht nicht mehr unter „Im Stall“, wenn es weggeschickt oder tot ist.
- Reiter „Begleiter“: Der gemerkte Stall wird nicht mehr geleert, wenn das Spiel fern vom Stallmeister eine Stall-Änderung meldet.
- Reiter „Begleiter“: Zufriedenheit, Futter, Munition und Gegenstandsnamen aktualisieren sich bei offenem Reiter, und das Familiensymbol des Tiers erscheint auch, wenn der Reiter „Zähmen“ noch nie offen war.
- Munition: Keine Munitionswarnungen und -tipps mehr, wenn der Realm keine Munition braucht; ein Munitionsbeutel zählt bei Pfeilen nicht mehr als Köcher (und umgekehrt).
- Begleiter-Fähigkeiten: Bei einer Tierfamilie, die Mentor nicht erkennt, stehen Fähigkeiten nur bestimmter Familien nicht mehr als fehlend da.
- Reiter „Quests“: Himmelsgeborene sehen nur die Klassenquest-Ketten ihrer eigenen Fraktion.
- Reiter „Quests“: Quests oder Gegenstände, die das Spiel nicht laden kann, lassen den Reiter nicht mehr ständig neu zeichnen.
- Makros: Mentor weiß jetzt, dass ein Charakter 30 Makroplätze hat (nicht 18); Guide-Makros landen also nicht mehr zu früh als accountweite Makros.
- Wegmarken: Eine Quest-, Zähm- oder Stallmeister-Wegmarke wird nicht mehr von einem älteren „Lehrer finden“-Weg entfernt oder versetzt.
- Lehrer finden: Waffenmeister und andere Lehrer ohne Zauber deines Guides werden ab deinem nächsten Besuch nicht mehr als Klassenlehrer gemerkt.
- Vorschau beim Guide-Wechsel: zählt nur Zauber und Gegenstände deines eigenen Volks (Volkszauber der Priester standen als fehlend da).
- Guides: Charaktere ohne gewählten Guide nutzen auch eine neuere importierte Kopie des eingebauten Guides; eine festgelegte Fassung wird auch gefunden, wenn die andere Kopie mit derselben Kennung neuer ist.
- Import: Eine Spielweise mit einem Wert oder einer Herkunft, die kein Text ist, wird abgelehnt, statt später den Reiter „Spielweise“ zu stören; Fehlerzeilen stimmen wieder, wenn der Text mit einem Code-Block beginnt.
- Reiter „Spielweise“: Unbekannte Werte erscheinen wie geschrieben statt als interner Schlüssel; Mentors Zeilen in den Tooltips des Charakterfensters erscheinen sofort.
- Fenster: Beim Wechsel des Reiters beginnt die Liste oben.
- Reiter „Stufen“: Ersetzen zwei Makros dasselbe Makro, blendet schon die frühere Ersetzung es aus.
- Ein geprüfter Talent-Link blendet den Hinweis auf eine fehlende gewählte Guide-Fassung nicht mehr aus; Fehlerberichte nennen „from talent link“ nur noch bei solchen Guides.

## [1.9.0] - 2026-12-02

The last two classes get their standard guide: Shaman (Enhancement) and Druid (Feral), level 1 to 60 with endgame part, playstyle tab and class quests. Every class now has a built-in guide.

### Added

- Shaman guide (Enhancement), level 1 to 60: talent path, trainer visits, totems from the totem quests, macros, tips, a note for every shaman race and an endgame part. Researched from known guide sites for WoW Forever; anything not confirmed is marked "to verify".
- Druid guide (Feral), level 1 to 60: talent path, trainer visits, forms and spells from the druid class quests, macros, tips, a note for every druid race and an endgame part for cat and bear, researched the same way.
- Both guides fill the "Playstyle" tab: how the class plays, rotation per level range, stat priority and recommended gear.
- "Quests" tab: the class quests of shamans (Earth, Fire, Water and Air totem quests and more) and druids (Bear Form, Aquatic Form, Cure Poison, Cat Form and more), with steps, quest givers and waypoints where the sources give a position.

### Deutsch

Die letzten beiden Klassen bekommen ihren Standard-Guide: Schamane (Verstärkung) und Druide (Wilder Kampf), Stufe 1 bis 60 mit Endgame-Teil, Reiter „Spielweise“ und Klassenquests. Damit hat jede Klasse einen eingebauten Guide.

#### Neu

- Schamanen-Guide (Verstärkung), Stufe 1 bis 60: Talentpfad, Lehrerbesuche, Totems aus den Totem-Quests, Makros, Tipps, eine Notiz für jedes Schamanen-Volk und ein Endgame-Teil. Recherchiert auf bekannten Guide-Seiten für WoW Forever; was nicht bestätigt ist, ist mit „zu prüfen“ markiert.
- Druiden-Guide (Wilder Kampf), Stufe 1 bis 60: Talentpfad, Lehrerbesuche, Gestalten und Zauber aus den Druiden-Klassenquests, Makros, Tipps, eine Notiz für jedes Druiden-Volk und ein Endgame-Teil für Katze und Bär, genauso recherchiert.
- Beide Guides füllen den Reiter „Spielweise“: wie die Klasse spielt, Rotation je Stufenabschnitt, Werte-Priorität und empfohlene Ausrüstung.
- Reiter „Quests“: die Klassenquests der Schamanen (Erd-, Feuer-, Wasser- und Luft-Totem-Quests und mehr) und Druiden (Bärengestalt, Wassergestalt, Heilmittel gegen Gift, Katzengestalt und mehr), mit Schritten, Questgebern und Wegmarken, wo die Quellen einen Ort nennen.

## [1.8.0] - 2026-12-02

Two new standard guides: Mage (Frost) and Warlock (Affliction), level 1 to 60 with endgame part, playstyle tab and class quests.

### Added

- Mage guide (Frost), level 1 to 60: talent path, trainer visits, teleports and portals from the portal trainers, macros, tips, a note for every mage race and an endgame part. Researched from known guide sites for WoW Forever; anything not confirmed is marked "to verify".
- Warlock guide (Affliction), level 1 to 60: talent path, trainer visits, demons from their class quests, macros, tips, a note for every warlock race and an endgame part, researched the same way.
- Both guides fill the "Playstyle" tab: how the class plays, rotation per level range, stat priority and recommended gear.
- "Quests" tab: the class quests of mages (letters, wand, Celestial, Morphaz and more) and warlocks (Imp, Voidwalker, Succubus, Incubus, Felhunter, Felsteed, Dreadsteed and more), with steps, quest givers and waypoints where the sources give a position.

### Fixed

- Spell names with a colon (for example Shadow Word: Pain) were shown as {Shadow Word: Pain} in some notes of the priest guide; they now show the name from the game.

### Deutsch

Zwei neue Standard-Guides: Magier (Frost) und Hexenmeister (Gebrechen), Stufe 1 bis 60 mit Endgame-Teil, Reiter „Spielweise“ und Klassenquests.

#### Neu

- Magier-Guide (Frost), Stufe 1 bis 60: Talentpfad, Lehrerbesuche, Teleports und Portale vom Portallehrer, Makros, Tipps, eine Notiz für jedes Magier-Volk und ein Endgame-Teil. Recherchiert auf bekannten Guide-Seiten für WoW Forever; was nicht bestätigt ist, ist mit „zu prüfen“ markiert.
- Hexenmeister-Guide (Gebrechen), Stufe 1 bis 60: Talentpfad, Lehrerbesuche, Dämonen aus ihren Klassenquests, Makros, Tipps, eine Notiz für jedes Hexenmeister-Volk und ein Endgame-Teil, genauso recherchiert.
- Beide Guides füllen den Reiter „Spielweise“: wie die Klasse spielt, Rotation je Stufenabschnitt, Werte-Priorität und empfohlene Ausrüstung.
- Reiter „Quests“: die Klassenquests der Magier (Briefe, Zauberstab, Celestial, Morphaz und mehr) und Hexenmeister (Wichtel, Leerwandler, Sukkubus, Inkubus, Teufelsjäger, Teufelsross, Schreckensross und mehr), mit Schritten, Questgebern und Wegmarken, wo die Quellen einen Ort nennen.

#### Behoben

- Zaubernamen mit Doppelpunkt (z. B. Schattenwort: Schmerz) standen in einigen Notizen des Priester-Guides als {Shadow Word: Pain}; jetzt steht dort der Name aus dem Spiel.

## [1.7.0] - 2026-12-02

Every standard guide gets a "Playstyle" tab: how the class plays, rotation per level range, stat priority and the recommended gear, compared with what you already have.

### Added

- "Playstyle" tab: how the guide's class plays, the rotation and priorities for your level range (the current one is marked), the stat priority with caps, and the recommended gear per level range and before the raid, with sources and the game version the guide is based on.
- Gear check: every recommended piece shows whether you wear it (gold), wear an alternative (silver), carry it in your bags or bank (green) or still miss it (orange), with where it comes from. Shift-click links it in chat, Ctrl-click shows it in the dressing room.
- Character frame: small corner marks on your equipment slots show which slot already has a recommended item, which one is in your bags and which is still missing; the slot tooltip lists the recommendation. A button next to the weapon slots opens the tab, so does `/mentor playstyle`.
- Item tooltips say when an item is recommended in your guide or an alternative, and Mentor says in chat when a recommended item lands in your bags. Can be turned off in the options.
- Content for the hunter, warrior, paladin, priest and rogue guides, researched from known guide sites for WoW Forever; entries Mentor derived from game data because no source covers them are marked as such.
- New edition of all five standard guides; the previous edition stays selectable.
- Guide import and AI prompt know the new "playstyle" field.

### Changed

- Rotation, stat and gear notes moved from the "Tips" tab into the new tab.
- The tabs wrap into two rows when the window is too narrow (hunters now have seven tabs).

### Deutsch

Jeder Standard-Guide bekommt einen Reiter „Spielweise“: wie die Klasse spielt, Rotation je Stufenabschnitt, Werte-Priorität und die empfohlene Ausrüstung, abgeglichen mit dem, was du schon hast.

#### Neu

- Reiter „Spielweise“: wie die Klasse des Guides spielt, Rotation und Prioritäten für deinen Stufenabschnitt (der aktuelle ist hervorgehoben), die Werte-Priorität mit Obergrenzen und die empfohlene Ausrüstung je Stufenabschnitt und vor dem Schlachtzug, mit Quellen und dem Spielstand, auf dem der Guide beruht.
- Ausrüstungs-Abgleich: Jedes empfohlene Teil zeigt, ob du es trägst (Gold), eine Alternative trägst (Silber), es in Tasche oder Bank hast (Grün) oder es noch fehlt (Orange), mit Herkunft. Umschalt-Klick verlinkt es im Chat, Strg-Klick zeigt es in der Anprobe.
- Charakterfenster: kleine Eckmarken an deinen Ausrüstungsplätzen zeigen, wo schon ein empfohlenes Teil sitzt, wo eins in der Tasche liegt und wo noch eins fehlt; der Tooltip des Platzes nennt die Empfehlung. Ein Knopf neben den Waffenplätzen öffnet den Reiter, ebenso `/mentor spielweise`.
- Gegenstands-Tooltips sagen, wenn ein Teil in deinem Guide empfohlen oder eine Alternative ist, und Mentor meldet im Chat, wenn ein empfohlenes Teil in deiner Tasche landet. In den Optionen abschaltbar.
- Inhalte für die Guides von Jäger, Krieger, Paladin, Priester und Schurke, recherchiert auf bekannten Guide-Seiten für WoW Forever; Einträge, die Mentor aus Spieldaten abgeleitet hat, weil keine Quelle sie abdeckt, sind gekennzeichnet.
- Neue Fassung aller fünf Standard-Guides; die bisherige Fassung bleibt wählbar.
- Guide-Import und KI-Prompt kennen das neue Feld „playstyle“.

#### Geändert

- Hinweise zu Rotation, Werten und Ausrüstung sind aus dem Reiter „Tipps“ in den neuen Reiter gewandert.
- Die Reiter brechen in zwei Reihen um, wenn das Fenster zu schmal ist (Jäger haben jetzt sieben Reiter).

## [1.6.0] - 2026-12-02

Hunters get a "Pets" tab: food, happiness and missing abilities for every pet, also those in the stable, plus ammunition, quivers and stable masters.

### Added

- "Pets" tab (hunters): your summoned pet with happiness, damage share and diet, and the food in your bags it eats. The game itself decides what counts as food. Command: `/mentor pets`.
- Every pet, also the ones in your stable, shows which pet abilities from your guide it knows and which are due for its level but missing. Mentor remembers your stable at every visit to a stable master.
- Reminder in chat when your pet is no longer happy, with the food you carry or, if you have none, what it eats. Can be turned off in the options.
- Ammunition: your supply with a warning in chat when it drops below one stack and when it runs out (can be turned off), the merchant arrows or bullets for your level and from which level better ones are sold.
- Quiver and ammo pouch: slots of yours and the merchant quivers or pouches with more slots for your level. Quivers whose merchant only one source names are marked as not yet confirmed.
- Stable masters: Mentor remembers every stable master you talk to, shows them on the world map (can be turned off there and in the options) and finds the nearest one with `/mentor stable` or a new tool macro.

### Deutsch

Jäger bekommen einen Reiter „Begleiter“: Futter, Zufriedenheit und fehlende Fähigkeiten für jedes Tier, auch im Stall, dazu Munition, Köcher und Stallmeister.

#### Neu

- Reiter „Begleiter“ (Jäger): dein gerufener Begleiter mit Zufriedenheit, Schadensanteil und Ernährung, dazu das Futter in deinen Taschen, das er frisst. Was als Futter zählt, entscheidet das Spiel selbst. Befehl: `/mentor begleiter`.
- Jedes Tier, auch die im Stall, zeigt, welche Begleiter-Fähigkeiten aus deinem Guide es kann und welche für seine Stufe fällig sind, aber fehlen. Mentor merkt sich deinen Stall bei jedem Besuch beim Stallmeister.
- Erinnerung im Chat, wenn dein Begleiter nicht mehr glücklich ist, mit dem Futter, das du dabeihast, oder, wenn du keins hast, was er frisst. In den Optionen abschaltbar.
- Munition: dein Vorrat mit Warnung im Chat, wenn er unter einen Stapel fällt und wenn er leer ist (abschaltbar), die Pfeile oder Kugeln vom Händler für deine Stufe und ab welcher Stufe es bessere gibt.
- Köcher und Munitionsbeutel: Plätze deines eigenen und die Köcher oder Beutel vom Händler mit mehr Plätzen für deine Stufe. Köcher, deren Händler nur eine Quelle nennt, sind als noch nicht belegt markiert.
- Stallmeister: Mentor merkt sich jeden Stallmeister, den du ansprichst, zeigt sie auf der Weltkarte (dort und in den Optionen abschaltbar) und findet den nächsten mit `/mentor stall` oder einem neuen Werkzeug-Makro.

## [1.5.0] - 2026-12-02

A new "Quests" tab lists your class quests by level, step by step, with waypoints. Hunters come first.

### Added

- "Quests" tab: the quest lines of your class by level. Each step says what to do next (accept, tame, collect, turn in) and where, with a "Set waypoint" button. Mentor reads your progress from your quest log, so finished steps tick off by themselves. Command: `/mentor quests`.
- Hunter quests for every hunter race: the first class quest at level 1 or 2, the taming quests at level 10 (human, dwarf, night elf, orc and troll, tauren, Skyborne), Ogtinc's quests from level 50, and the epic bow quest line at level 60.
- Quest, NPC and item names come from your game, in your game's language.
- The epic bow line is shown as not playable yet: it starts with an item from a raid that WoW Forever has not opened (as of 2026-12-02).

### Deutsch

Ein neuer Reiter „Quests“ zeigt die Klassenquests nach Stufe, Schritt für Schritt und mit Zielen auf der Karte. Den Anfang machen die Jäger.

#### Neu

- Reiter „Quests“: die Questreihen deiner Klasse nach Stufe. Jeder Schritt sagt, was als Nächstes zu tun ist (annehmen, zähmen, besorgen, abgeben) und wo, mit der Schaltfläche „Ziel setzen“. Mentor liest den Fortschritt aus deinem Questlog, erledigte Schritte haken sich selbst ab. Befehl: `/mentor quests`.
- Jäger-Quests für alle Jäger-Völker: die erste Klassenquest auf Stufe 1 oder 2, die Zähm-Quests auf Stufe 10 (Mensch, Zwerg, Nachtelf, Orc und Troll, Tauren, Himmelsgeborene), Ogtincs Aufträge ab Stufe 50 und die epische Bogen-Questreihe auf Stufe 60.
- Namen von Quests, NPCs und Gegenständen kommen aus deinem Spiel, in der Sprache deines Spiels.
- Die epische Bogen-Questreihe steht als noch nicht spielbar da: Sie beginnt mit einem Gegenstand aus einem Schlachtzug, den WoW Forever noch nicht geöffnet hat (Stand 02.12.2026).

## [1.4.0] - 2026-12-02

Before you switch guides, Mentor shows what the switch costs, and it tells you what the next trainer visit will cost.

### Added

- "Use" in the guide list first shows a preview: how many talent points you would reset and spend anew, which trainer spells are still missing and roughly what they cost, and which key items you lack.
- Mentor remembers trainer prices at every trainer visit. Trainer tasks on the "Now" tab show roughly what they cost and how much money you have; when nothing is due, the tab names the next trainer visit and its cost. Prices Mentor has not seen yet are counted as unknown.
- The talent window marks talents with more points than the guide has there at your level with a red frame and "Differs". The "Now" tab lists what to reset and what the guide wants instead.
- Guides can name key items (new field `keyItems`: item, level, reason). Mentor checks your bags and gear, lists missing ones as tasks and in the level book, and the import checks that the item exists.

### Deutsch

Bevor du den Guide wechselst, zeigt Mentor, was der Wechsel kostet, und sagt dir, was der nächste Lehrerbesuch kostet.

#### Neu

- „Verwenden“ in der Guide-Liste zeigt erst eine Vorschau: wie viele Talentpunkte du zurücksetzen und neu verteilen würdest, welche Lehrer-Zauber noch fehlen und was sie etwa kosten, und welche Schlüssel-Gegenstände dir fehlen.
- Mentor merkt sich die Lehrerpreise bei jedem Lehrerbesuch. Lehrer-Aufgaben im Reiter „Jetzt“ zeigen, was sie etwa kosten und wie viel Geld du hast; ist gerade nichts fällig, nennt der Reiter den nächsten Lehrerbesuch und seine Kosten. Preise, die Mentor noch nicht gesehen hat, zählen als unbekannt.
- Das Talentfenster markiert Talente mit mehr Punkten, als der Guide dort auf deiner Stufe hat, mit rotem Rahmen und „Anders“. Der Reiter „Jetzt“ listet, was zurückzusetzen ist und was der Guide stattdessen will.
- Guides können Schlüssel-Gegenstände nennen (neues Feld `keyItems`: Gegenstand, Stufe, Grund). Mentor prüft Taschen und Ausrüstung, führt fehlende als Aufgabe und im Stufenbuch, und der Import prüft, ob es den Gegenstand gibt.

## [1.3.0] - 2026-12-02

Every guide shows which game version and date it is based on, and older editions of a guide stay available.

### Added

- The guide window, the guide list in the settings and the import preview show the date and the game version a guide is based on, e.g. "As of 2026-12-01 · WoW Forever 1.60.1".
- The "Now" tab warns when your game is on a newer patch than the guide, or when the guide is more than 120 days old.
- Guides can have editions. A new edition never replaces the one you play: Mentor tells you once that a new edition exists, and you switch in the settings when you want. Older editions stay listed there and can be used or exported.
- Importing a different edition of one of your guides keeps the previous edition instead of overwriting it.
- The AI prompt and the talent link import fill in your game version and the edition.

### Changed

- The feedback info block names the edition and game version of the active guide.

### Deutsch

Jeder Guide zeigt, auf welchem Spielstand und Datum er beruht, und ältere Fassungen eines Guides bleiben abrufbar.

#### Neu

- Guide-Fenster, Guide-Liste in den Einstellungen und Import-Vorschau zeigen Datum und Spielstand eines Guides, z. B. „Stand 01.12.2026 · WoW Forever 1.60.1“.
- Der Reiter „Jetzt“ weist darauf hin, wenn dein Spiel auf einem neueren Patch ist als der Guide oder der Guide älter als 120 Tage ist.
- Guides können Fassungen haben. Eine neue Fassung ersetzt nie die, die du spielst: Mentor sagt einmal Bescheid, dass es eine neue gibt, und du wechselst in den Einstellungen, wann du willst. Ältere Fassungen bleiben dort aufgeführt und lassen sich verwenden oder exportieren.
- Importierst du eine andere Fassung eines deiner Guides, bleibt die bisherige erhalten, statt überschrieben zu werden.
- Der KI-Prompt und der Talent-Link-Import tragen deinen Spielstand und die Fassung ein.

#### Geändert

- Der Infoblock fürs Feedback nennt Fassung und Spielstand des aktiven Guides.

## [1.2.0] - 2026-12-02

Easier to use: shorter export texts, waypoints in capitals, and Mentor in the AddOn menu at the minimap.

### Added

- Exporting a guide offers "Only my language". It is on by default and makes the text much shorter; untick it to export every language.
- Mentor Forever has an entry in the game's AddOn menu at the minimap (left click: window, right click: options). It stays there when you hide the minimap button.

### Changed

- If a city map does not allow a waypoint, Mentor sets it on the zone map around the city instead of giving up.
- The minimap button follows square minimaps from other addons instead of floating beside them.

### Deutsch

Leichter zu bedienen: kürzere Export-Texte, Ziele in Hauptstädten und Mentor im AddOn-Menü an der Minikarte.

#### Neu

- Beim Exportieren eines Guides gibt es „Nur meine Sprache“. Das ist voreingestellt und macht den Text viel kürzer; ohne Haken werden alle Sprachen exportiert.
- Mentor Forever hat einen Eintrag im AddOn-Menü des Spiels an der Minikarte (Linksklick: Fenster, Rechtsklick: Optionen). Er bleibt, auch wenn du den Minikarten-Knopf ausblendest.

#### Geändert

- Erlaubt eine Stadtkarte keine Markierung, setzt Mentor sie auf der Zonenkarte um die Stadt, statt aufzugeben.
- Der Minikarten-Knopf folgt eckigen Minikarten anderer Addons, statt daneben zu hängen.

## [1.1.0] - 2026-12-02

The hunter features now live in the hunter module, which talks to the core through a fixed module interface. It is still one download, and your settings are carried over.

### Added

- If the module with your class guide is missing from the AddOns folder, the "Now" tab says which one and how to get it back.
- /mentor debug lists the loaded modules.

### Changed

- The "Taming" tab, the taming spots on the world map, their two options, `/mentor tame` and the "Taming" tool macro come from the hunter module (MentorForever_Hunter) instead of the core.
- Your taming settings (map spots, taming tab, chosen view) move to the hunter module automatically.

### Deutsch

Die Jäger-Funktionen stecken jetzt im Jäger-Modul, das über eine feste Modul-Schnittstelle mit dem Kern spricht. Es bleibt ein Download, und deine Einstellungen werden übernommen.

#### Neu

- Fehlt das Modul mit dem Guide deiner Klasse im AddOns-Ordner, sagt der Reiter „Jetzt“, welches es ist und wie du es zurückbekommst.
- /mentor debug nennt die geladenen Module.

#### Geändert

- Der Reiter „Zähmen“, die Zähm-Orte auf der Weltkarte, ihre beiden Optionen, `/mentor tame` und das Werkzeug-Makro „Zähmen“ kommen aus dem Jäger-Modul (MentorForever_Hunter) statt aus dem Kern.
- Deine Zähm-Einstellungen (Orte auf der Karte, Reiter Zähmen, gewählte Ansicht) ziehen automatisch ins Jäger-Modul um.

## [1.0.2] - 2026-12-02

Code-quality release. Almost nothing changes in the game; the code now follows fixed coding guidelines (docs/coding-guidelines.md in the repository).

### Changed

- The AI prompt in the settings names the game version of your client instead of a fixed "1.60.1", so it stays right after a Forever patch.
- The built-in hunter guide has a new ID (hunter-bm-standard), like the other built-in guides. Your chosen guide is carried over automatically.
- The trainer line in /mentor debug is in English like the rest of the debug output.

### Deutsch

Code-Qualität. Im Spiel ändert sich fast nichts; der Code folgt jetzt festen Code-Regeln (docs/coding-guidelines.md im Repository).

#### Geändert

- Der KI-Prompt in den Einstellungen nennt die Spielversion deines Clients statt eines festen „1.60.1“ und stimmt so auch nach einem Forever-Patch.
- Der eingebaute Jäger-Guide hat eine neue Kennung (hunter-bm-standard), wie die anderen eingebauten Guides. Dein gewählter Guide wird automatisch übernommen.
- Die Lehrer-Zeile in /mentor debug ist englisch wie die übrige Debug-Ausgabe.

## [1.0.1] - 2026-12-02

Bug-fix release. No new features.

### Fixed

- Pet abilities only count as due once your pet is high enough level, not just you. Until then they are greyed out under "Waiting for your pet" with "From pet level 12. Your pet is level 11.", and Mentor no longer sends you to the pet trainer for them. With no pet out, Mentor asks you to call it first. At the pet trainer such ranks are marked unavailable and "Learn recommended" skips them.
- What your pet has learned is now remembered per pet instead of per character, so a newly tamed pet no longer counts as knowing its predecessor's ranks. Your existing list goes to the first pet Mentor sees after the update.
- The "Now" tab only shows what fits your current level, also below level 10. Things from earlier levels you have not done yet are in the catch-up list.
- Guide macros no longer overwrite your own macros with the same name (such as "Pet" or "Traps"); Mentor tells you to rename yours instead. A macro of your own with that name no longer counts as done. Macros Mentor created in 1.0.0 are recognised automatically.
- At the trainer, the status word no longer covers the "Requires" line. Rows now show a small status icon on the spell icon; the status with the guide level is in the tooltip.
- The active guide in Settings is marked with an icon instead of an empty box.
- The waypoint or TomTom arrow from "Find trainer" disappears once you talk to the trainer. A waypoint you set yourself stays.
- Deleting an imported guide asks for confirmation first.
- An old imported copy of a built-in guide no longer hides the newer built-in guide. The imported copy only wins if its date is newer; the import preview says which one will be used.

### Deutsch

Fehlerkorrektur. Keine neuen Funktionen.

#### Behoben

- Begleiter-Fähigkeiten sind erst fällig, wenn auch dein Begleiter die nötige Stufe hat, nicht nur du. Bis dahin stehen sie grau unter „Wartet auf deinen Begleiter“ mit „Ab Begleiterstufe 12. Dein Begleiter ist Stufe 11.“, und Mentor schickt dich dafür nicht mehr zum Tierausbilder. Ohne gerufenen Begleiter bittet Mentor, ihn zu rufen. Beim Tierausbilder sind solche Ränge gesperrt, und „Empfohlenes erlernen“ lässt sie aus.
- Was dein Begleiter gelernt hat, merkt sich Mentor jetzt je Tier statt je Charakter. Ein neu gezähmtes Tier gilt nicht mehr als eins, das die Ränge des vorigen schon kann. Die bisherige Liste geht an den ersten Begleiter, den Mentor nach dem Update sieht.
- Der Reiter „Jetzt“ zeigt nur, was zu deiner aktuellen Stufe passt, auch unter Stufe 10. Was von früheren Stufen noch fehlt, steht unter „Nachholen“.
- Guide-Makros überschreiben keine eigenen Makros gleichen Namens mehr (etwa „Tier“ oder „Fallen“); Mentor bittet stattdessen, deins umzubenennen. Ein eigenes Makro mit dem Namen gilt nicht mehr als erledigt. Makros, die Mentor in 1.0.0 angelegt hat, erkennt es von selbst.
- Beim Lehrer verdeckt das Status-Wort nicht mehr die Zeile „Benötigt“. Die Zeilen zeigen jetzt ein kleines Statussymbol am Zaubersymbol; Status und Guide-Stufe stehen im Tooltip.
- Der aktive Guide in den Einstellungen ist mit einem Symbol markiert statt mit einem leeren Kästchen.
- Die Markierung oder der TomTom-Pfeil von „Lehrer finden“ verschwindet, sobald du den Lehrer ansprichst. Eine selbst gesetzte Markierung bleibt.
- Ein importierter Guide wird erst nach einer Rückfrage gelöscht.
- Eine alte importierte Kopie eines eingebauten Guides verdeckt den neueren eingebauten Guide nicht mehr. Die Kopie gilt nur, wenn ihr Datum neuer ist; die Import-Vorschau sagt, welcher verwendet wird.

## [1.0.0] - 2026-12-01

First release. Tested in game with a level 12 hunter.

### Added

- Guide window that knows your class and level: what to do now, a catch-up list for anything you missed, the whole guide by level, macros and tips. Done tasks disappear on their own.
- Class guides from level 1 to 60 for Hunter (Beast Mastery), Warrior (Arms), Paladin (Retribution), Priest (Shadow) and Rogue (Combat), the last four with an endgame part.
- Talent advisor in the talent window and trainer advisor at the class trainer and pet trainer, in the guide's colours.
- Find trainer with a waypoint, including the boat, zeppelin, portal or tram to take.
- Hunters: taming spots on the world map, special beasts to tame, and pet ability ranks with the beasts that teach them.
- Macros with one click, import and export of guides, your own guide with an AI prompt, talent links from talentsforever.com.
- Seven languages: English, German, French, Spanish (EU and Latin America), Brazilian Portuguese and Russian.
- Feedback from the game: `/mentor feedback` with a short form and a link to GitHub issues.

### Deutsch

Erste Veröffentlichung, im Spiel getestet mit einem Jäger auf Stufe 12.

#### Neu

- Guide-Fenster, das Klasse und Stufe kennt: was jetzt dran ist, eine Nachhol-Liste für Verpasstes, der ganze Guide nach Stufen, Makros und Tipps. Erledigtes verschwindet von selbst.
- Klassen-Guides von Stufe 1 bis 60 für Jäger (Tierherrschaft), Krieger (Waffen), Paladin (Vergeltung), Priester (Schatten) und Schurke (Kampf), die letzten vier mit Endgame-Teil.
- Talent-Ratgeber im Talentfenster und Lehrer-Ratgeber beim Klassenlehrer und Tierausbilder, in den Farben des Guides.
- Lehrer finden mit Wegmarke, auch mit Schiff, Zeppelin, Portal oder Tiefenbahn.
- Jäger: Zähm-Orte auf der Weltkarte, besondere Tiere zum Zähmen und Ränge der Begleiter-Fähigkeiten mit den Tieren, die sie lehren.
- Makros mit einem Klick, Import und Export von Guides, eigener Guide per KI-Prompt, Talent-Links von talentsforever.com.
- Sieben Sprachen: Englisch, Deutsch, Französisch, Spanisch (EU und Lateinamerika), brasilianisches Portugiesisch und Russisch.
- Feedback aus dem Spiel: `/mentor feedback` mit kurzem Formular und Link zu den GitHub-Issues.

## [0.3.2] - 2026-12-01

Test build, not published.

### Fixed

- Trainer tasks for spells you have not learned yet said "The game provides no information on this. Please check it yourself." Mentor now reads them correctly as not learned, so the line is gone and catch-up works as intended.

### Deutsch

Testversion, nicht veröffentlicht.

#### Behoben

- Lehrer-Aufgaben für noch nicht gelernte Zauber zeigten „Das Spiel gibt dazu keine Auskunft. Prüfe es selbst.“ Mentor erkennt sie jetzt richtig als nicht gelernt, die Zeile entfällt, und das Nachholen funktioniert wie gedacht.

## [0.3.1] - 2026-12-01

Test build, not published.

### Changed

- Hunters: nine more beasts to tame for pet ability ranks that had no beast yet (Charge 4, Sonic Blast 3, Pinch 4, Mine! 2 and 3, Dismember 4, Tendon Rip 4 and 5, Dust Cloud 4). The "Learn abilities" view and the world map now show them; only 4 ranks are left without a known beast.

### Fixed

- Hunters: Methuselah Crab is shown at its real spots in Swamp of Sorrows.

### Deutsch

Testversion, nicht veröffentlicht.

#### Neu

- Jäger: neun weitere Tiere zum Zähmen für Ränge von Begleiter-Fähigkeiten, die noch kein Tier hatten (Charge 4, Sonic Blast 3, Pinch 4, Mine! 2 und 3, Dismember 4, Tendon Rip 4 und 5, Dust Cloud 4). Die Ansicht „Fähigkeiten lernen“ und die Weltkarte zeigen sie; nur noch 4 Ränge sind ohne bekanntes Tier.

#### Behoben

- Methuselah Crab steht jetzt an seinen richtigen Orten in den Sümpfen des Elends.

## [0.3.0] - 2026-12-01

Test build, not published.

### Added

- Talent window: the talent your guide wants next gets a green frame and the word "Next"; missed points are orange, finished talents gold, and later talents show the level they are due. Points you set but have not applied yet count right away. The tooltip says which rank comes next and shows the guide's note. Can be switched off in the settings.

### Deutsch

Testversion, nicht veröffentlicht.

#### Neu

- Talentfenster: Das Talent, das dein Guide als Nächstes will, bekommt einen grünen Rahmen und das Wort „Jetzt“; verpasste Punkte sind orange, fertige Talente golden, und spätere Talente zeigen die Stufe, ab der sie dran sind. Gesetzte, noch nicht übernommene Punkte zählen sofort. Der Tooltip nennt den nächsten Rang und zeigt den Hinweis aus dem Guide. In den Einstellungen abschaltbar.

## [0.2.0] - 2026-12-01

Test build, not published.

Second test build, with the findings from the first play test.

### Added

- Find trainer now gives directions: if the best trainer is across the sea, Mentor lists the boat, zeppelin, portal or tram to take in the chat and moves the waypoint on to the next step after each ride. It also avoids trainers in zones far above your level (a level 11 Night Elf in Auberdine is sent to Darnassus, not to Felwood). Routes come only from documented connections; docks not yet confirmed in the game are marked.
- Feedback: a button in the guide window, in the settings and `/mentor feedback` open a small window with a link to a feedback form (no account or sign-in needed), a link to GitHub issues and an info block with addon version, class, level, race, language and active guide (no character names). The form link fills in the info block for you. The game cannot open links, so you copy them with Ctrl+C.
- Hunter guide: every note, tip, talent and macro description now in all six languages (English, German, French, Spanish, Portuguese, Russian). French, Spanish, Portuguese and Russian still to be checked by native speakers.

### Changed

- The guide window no longer opens on level up by default. You can turn it on in the settings; it never opens in combat.
- Macro tasks stay open until the macro is on an action bar; the task then offers to pick it up and place it.
- Trainer window: status word on every spell, brighter frames with a glow, and a clearer tooltip that says what to do and why (for example why a spell can be skipped).
- Taming spots on the world map are larger, coloured paws with a shadow; a switch in the world map filter menu shows or hides them. Beast names appear in your game language.
- The AI prompt in the settings is now available in all six languages (French, Spanish, Portuguese and Russian still to be checked by native speakers).

### Fixed

- Mentor modules in the addon list show the Mentor icon instead of a question mark.
- Macros created by Mentor always get an icon; the Hunter pet macro uses the Call Pet icon.
- Pet trainer NPC (e.g. Silvaria) is recognised: its window is marked like the Beast Training window, bought ranks are remembered, and the pet task moves on to "teach your pet".
- Talents: orphaned talent nodes in the game data with impossible positions are ignored, so the hunter guide finds every talent in the Forever tree.

### Deutsch

Testversion, nicht veröffentlicht.

Zweite Testversion mit den Befunden aus dem ersten Spieltest.

#### Neu

- Lehrer finden mit Wegbeschreibung: Liegt der beste Lehrer jenseits des Meeres, nennt Mentor im Chat Schiff, Zeppelin, Portal oder Tiefenbahn und setzt die Markierung nach jeder Fahrt auf den nächsten Schritt. Lehrer in Zonen weit über deiner Stufe meidet Mentor (ein Nachtelf der Stufe 11 in Auberdine kommt nach Darnassus, nicht in den Teufelswald). Nur belegte Verbindungen; noch nicht im Spiel bestätigte Anleger sind markiert.
- Feedback: Ein Knopf im Guide-Fenster, in den Optionen und `/mentor feedback` öffnen ein kleines Fenster mit dem Link zu einem Feedback-Formular (ohne Konto und Anmeldung), dem Link zu den GitHub-Issues und einem Infoblock mit Addon-Version, Klasse, Stufe, Volk, Sprache und aktivem Guide (keine Charakternamen). Der Formular-Link trägt den Infoblock selbst ein. Links öffnen kann das Spiel nicht, du kopierst sie mit Strg+C.
- Jäger-Guide: alle Notizen, Tipps, Talent- und Makrobeschreibungen jetzt in allen sechs Sprachen (Englisch, Deutsch, Französisch, Spanisch, Portugiesisch, Russisch). Französisch, Spanisch, Portugiesisch und Russisch noch von Muttersprachlern zu prüfen.

#### Geändert

- Das Guide-Fenster öffnet sich beim Stufenaufstieg nicht mehr von selbst. In den Einstellungen einschaltbar, nie im Kampf.
- Makro-Aufgaben bleiben offen, bis das Makro auf einer Aktionsleiste liegt; die Aufgabe bietet dann an, es aufzunehmen und abzulegen.
- Lehrerfenster mit Statuswort an jedem Zauber, helleren Rahmen mit Schein und einem klareren Tooltip, der sagt, was zu tun ist und warum (z. B. warum man etwas auslassen kann).
- Zähm-Orte auf der Weltkarte sind größere, farbige Pfoten mit Schatten; ein Schalter im Filtermenü der Weltkarte blendet sie ein und aus. Tiernamen erscheinen in der Sprache des Spiels.
- Den KI-Prompt in den Einstellungen gibt es jetzt in allen sechs Sprachen (Französisch, Spanisch, Portugiesisch und Russisch noch von Muttersprachlern zu prüfen).

#### Behoben

- Die Mentor-Module zeigen in der Addon-Liste das Mentor-Symbol statt eines Fragezeichens.
- Von Mentor angelegte Makros haben immer ein Symbol; das Begleiter-Makro des Jägers nutzt das Symbol von „Tier rufen“.
- Der Tierausbilder (z. B. Silvaria) wird erkannt: sein Fenster wird wie das der Wildtierausbildung markiert, gekaufte Ränge merkt sich Mentor, und die Begleiter-Aufgabe geht weiter zu „Begleiter ausbilden“.
- Verwaiste Talentknoten mit unmöglicher Position in den Spieldaten werden übergangen; der Jäger-Guide findet so jedes Talent im Forever-Baum.

## [0.1.0] - 2026-12-01

Test build, not published.

### Added

- Guide window (`/mentor` or `/mf`): movable, resizable, position and size are saved.
- Class and level are detected automatically; the guide moves on when you level up.
- Tasks per level with automatic tick-off for learned spells, spent talent points and created macros.
- Catch-up list for anything missed at earlier levels.
- Create the guide's macros with one click and drag them to your action bar (out of combat).
- Hunter levelling guide built in.
- Import your own guides as plain text, with a line-by-line check, including spells that don't exist in the game.
- Minimap button with a counter of open tasks.
- Instructions and a ready-made prompt in the settings for writing guides with an AI assistant.
- 7 languages: English, German, French, Spanish (Europe, Latin America), Portuguese (Brazil), Russian.
- Find trainer: a button in the guide window, on trainer tasks and `/mentor trainer` marks the nearest class trainer for your faction (TomTom arrow if installed, otherwise a map pin). Hunters can also find the nearest pet trainer (right-click or `/mentor pettrainer`).
- Trainer and taming data module (MentorForever_Data), loaded only when needed.
- Hunters: taming spots on the world map. Hover a paw pin for beast, family, level and ability rank; click to set a waypoint (TomTom or the game's map pin).
- Hunters: new "Taming" tab in the guide window with special beasts to tame (rare beasts, unusual looks, special abilities, new in Forever). Each entry shows level, family, zone, what makes it special and the ability ranks it teaches; hover for a turning 3D model of the beast, "Set waypoint" marks the nearest spot. Sorted into "tameable now" and "at a higher level". The beasts also appear as paw pins on the world map. Can be turned off in the settings; `/mentor tame` opens the tab.
- Hunters: "Learn abilities" view in the Taming tab. For every pet ability learned by taming it shows the best rank for your level and the next rank, each with the recommended beast (tameable now, same continent, nearest spot) and a waypoint button. Ranks your pet already knows get a gold frame. Three more beasts for missing ranks (Dust Cloud 2 and 3, Dismember 3).
- Trainer advisor: the class trainer and pet trainer windows mark each spell by your guide (learn now, catch up, optional, skip, learned, not yet available), add the guide's note to the tooltip and offer a button to learn everything recommended you can afford.
- Guides can mark trainer entries, macros, tips and notes for certain races (`races`). Mentor shows each player only what fits their race, so one guide per class covers all races.
- Guide checklist for writing your own guides (`docs/writing-guides.md`).
- Talent builds from talentsforever.com: paste a talent link into the import window. Mentor takes the talents and their order and keeps the trainer, macros, tips and notes of your guide.
- Talents in guides can carry their spell ID (`spell`). Mentor then finds them in every client language, including talents that esES and esMX name differently.
- Warrior (Arms), Paladin (Retribution) and Priest (Shadow) guides, level 1 to 60 plus an endgame part, in six languages, with notes for every race of the class. Researched from Blizzard's Forever notes, the game data and several Forever guides; anything not yet confirmed is marked "to verify". Built from the new guide generator (`tools/guides/`), which checks talent order, trainer levels and macros against the game data. Macros get the icon of their first spell.
- Rogue guide (Combat, level 1 to 60) plus an endgame part, in six languages, with a Night Elf route and notes for every Rogue race. Uncertain points are marked "to be checked".
- The data module now contains the talent trees of all classes, for importing talent calculator links.
- The Hunter guide carries the spell ID of every talent, so talents are found on Latin American Spanish clients too.
- Hunters: pet abilities in the guide (`petAbilities`). The built-in hunter guide now covers Growl, Great Stamina, Natural Armor and the resistances from the pet trainer, plus Bite and Claw as optional. The pet trainer window marks them like the class trainer, and the level book shows where each rank comes from: pet trainer or taming, with the beasts that teach it, pet level, training points and families.
- Mentor tools as macros: the Macros tab has a new section to drag the guide window, Find trainer and (hunters) Find pet trainer and the Taming tab onto your action bar. Mentor never overwrites a macro of your own with the same name.

### Changed

- Guide window frames follow the guide colours everywhere: under "Next" only the first task is the pulsing next step, further tasks of your level are green instead of orange. In the level book, entries above your level are grey (not yet available), open entries below your level orange (catch up), your own level green.
- The next step, recommended and catch-up frames are now animated in the guide window.
- Code clean-up for current API rules: Mentor uses only the current game functions (C_SpellBook, C_Spell, C_AddOns, Settings, C_CurrencyInfo, SetResizeBounds) and no deprecated ones. The only global table is now `MentorForever` (was `Mentor`, which another addon could also use). Mentor no longer redraws when other addons load or request spell data.
- The addon list shows the English names and descriptions of the Mentor modules by default; German and the other languages appear in their own clients.

### Fixed

- Button labels no longer spill over the button edges. Buttons grow with their text, switch to a smaller font if needed and shorten the text as a last resort. This fixes e.g. the language buttons in the options and "Find pet trainer" in French, Spanish, Portuguese and Russian.

### Deutsch

Testversion, nicht veröffentlicht.

#### Neu

- Guide-Fenster (`/mentor` oder `/mf`): verschiebbar, in der Größe änderbar, Position und Größe bleiben gespeichert.
- Klasse und Stufe werden automatisch erkannt; beim Aufstieg geht der Guide weiter.
- Aufgaben je Stufe, die sich bei gelernten Zaubern, gesetzten Talentpunkten und angelegten Makros selbst abhaken.
- Nachhol-Liste für alles, was auf früheren Stufen offen geblieben ist.
- Makros aus dem Guide per Knopf anlegen und in die Aktionsleiste ziehen (außerhalb des Kampfes).
- Jäger-Levelguide eingebaut.
- Eigene Guides als Klartext importieren, mit zeilengenauer Prüfung, auch gegen Zauber, die es im Spiel nicht gibt.
- Knopf an der Minikarte mit Zähler für offene Aufgaben.
- Anleitung und fertiger Prompt in den Einstellungen, um Guides mit einem KI-Assistenten zu schreiben.
- 7 Sprachen: Englisch, Deutsch, Französisch, Spanisch (Europa, Lateinamerika), Portugiesisch (Brasilien), Russisch.
- Lehrer finden: Ein Knopf im Guide-Fenster, an Lehrer-Aufgaben und `/mentor lehrer` markieren den nächsten Klassenlehrer deiner Fraktion (TomTom-Pfeil, falls installiert, sonst Kartenmarkierung). Jäger finden auch den nächsten Tierausbilder (Rechtsklick oder `/mentor tierlehrer`).
- Datenmodul für Lehrer und Zähm-Orte (MentorForever_Data), wird nur bei Bedarf geladen.
- Jäger: Zähm-Orte auf der Weltkarte. Tooltip der Pfote mit Tier, Familie, Stufe und Fähigkeitsrang; Klick setzt das Ziel (TomTom oder Kartenmarkierung des Spiels).
- Jäger: neuer Reiter „Zähmen“ im Guide-Fenster mit besonderen Tieren zum Zähmen (seltene Tiere, besonderes Aussehen, besondere Fähigkeiten, neu in Forever). Jeder Eintrag zeigt Stufe, Familie, Zone, die Besonderheit und die Fähigkeitsränge, die das Tier beibringt; mit der Maus darüber dreht sich das Tier als 3D-Modell, „Ziel setzen“ markiert den nächsten Ort. Aufgeteilt in „Jetzt zähmbar“ und „Ab höherer Stufe“. Die Tiere stehen auch als Pfoten auf der Weltkarte. In den Einstellungen abschaltbar; `/mentor zaehmen` öffnet den Reiter.
- Jäger: Ansicht „Fähigkeiten lernen“ im Reiter „Zähmen“. Für jede Begleiter-Fähigkeit, die man durch Zähmen lernt, stehen der beste Rang für deine Stufe und der nächste Rang, jeweils mit empfohlenem Tier (jetzt zähmbar, gleicher Kontinent, nächster Ort) und Knopf für das Ziel. Ränge, die der Begleiter schon kann, haben einen goldenen Rahmen. Drei weitere Tiere für fehlende Ränge (Staubwolke 2 und 3, Zerfleischen 3).
- Lehrer-Ratgeber: Im Fenster des Klassenlehrers und des Tierausbilders markiert Mentor jeden Zauber nach deinem Guide (jetzt erlernen, nachholen, optional, überspringen, erlernt, noch nicht verfügbar), ergänzt den Hinweis aus dem Guide im Tooltip und erlernt per Knopf alles Empfohlene, was dein Geld hergibt.
- Guides können Lehrer-Einträge, Makros, Tipps und Notizen für bestimmte Völker markieren (`races`). Mentor zeigt jedem nur, was zu seinem Volk passt; ein Guide je Klasse reicht damit für alle Völker.
- Checkliste zum Schreiben eigener Guides (`docs/writing-guides.md`).
- Talentverteilung von talentsforever.com: Talent-Link ins Import-Fenster einfügen. Mentor übernimmt Talente und Reihenfolge, Lehrer, Makros, Tipps und Notizen deines Guides bleiben.
- Talente im Guide können ihre Zauber-ID tragen (`spell`). Mentor findet sie damit in jeder Client-Sprache, auch dort, wo esES und esMX sie verschieden benennen.
- Guides für Krieger (Waffen), Paladin (Vergeltung) und Priester (Schatten), Stufe 1 bis 60 plus Endgame-Teil, in sechs Sprachen, mit Hinweisen für jedes Volk der Klasse. Recherchiert aus Blizzards Forever-Notizen, den Spieldaten und mehreren Forever-Guides; noch nicht Bestätigtes ist mit „zu prüfen“ markiert. Erzeugt mit dem neuen Guide-Generator (`tools/guides/`), der Talentreihenfolge, Lehrerstufen und Makros gegen die Spieldaten prüft. Makros bekommen das Symbol ihres ersten Zaubers.
- Schurken-Guide (Kampf, Stufe 1 bis 60) plus Endgame-Teil, in sechs Sprachen, mit einer Route für Nachtelfen und Hinweisen für jedes Schurken-Volk. Unsichere Angaben sind mit „zu prüfen“ markiert.
- Das Datenmodul enthält jetzt die Talentbäume aller Klassen, für den Import von Talentrechner-Links.
- Der Jäger-Guide trägt an jedem Talent die Zauber-ID; Talente werden so auch im lateinamerikanisch-spanischen Client gefunden.
- Jäger: Begleiter-Fähigkeiten im Guide (`petAbilities`). Der eingebaute Jäger-Guide enthält jetzt Knurren, Große Ausdauer, Natürliche Rüstung und die Widerstände vom Tierausbilder, dazu Biss und Klaue als optional. Das Fenster des Tierausbilders markiert sie wie beim Klassenlehrer, und das Stufenbuch zeigt, woher jeder Rang kommt: Tierausbilder oder Zähmen, mit den Tieren, die ihn lehren, Begleiterstufe, Ausbildungspunkten und Familien.
- Mentor-Werkzeuge als Makro: Im Reiter Makros gibt es einen neuen Abschnitt, aus dem du Guide-Fenster, Lehrer finden und (Jäger) Tierausbilder finden und den Reiter Zähmen in die Aktionsleiste ziehst. Ein eigenes Makro mit gleichem Namen überschreibt Mentor nie.

#### Geändert

- Die Rahmen im Guide-Fenster folgen überall den Guide-Farben. Unter „Als Nächstes“ pulsiert nur die erste Aufgabe als nächster Schritt, weitere Aufgaben deiner Stufe sind grün statt orange. Im Stufenbuch ist alles über deiner Stufe grau (noch nicht verfügbar), Offenes unter deiner Stufe orange (nachholen), deine Stufe grün.
- Die Rahmen für nächsten Schritt, Empfohlenes und Nachholen sind im Guide-Fenster jetzt bewegt.
- Code nach aktuellen API-Regeln aufgeräumt. Mentor nutzt nur noch die aktuellen Spielfunktionen (C_SpellBook, C_Spell, C_AddOns, Settings, C_CurrencyInfo, SetResizeBounds) und keine veralteten mehr. Die einzige globale Tabelle heißt jetzt `MentorForever` (vorher `Mentor`, das auch ein anderes Addon nutzen könnte). Mentor zeichnet nicht mehr neu, wenn andere Addons laden oder Zauberdaten anfordern.
- Die Addon-Liste zeigt Namen und Beschreibungen der Mentor-Module standardmäßig auf Englisch; Deutsch und die anderen Sprachen erscheinen im jeweiligen Client.

#### Behoben

- Knopftexte ragen nicht mehr über den Knopf hinaus. Knöpfe wachsen mit dem Text, nehmen bei Bedarf eine kleinere Schrift und kürzen erst zuletzt. Das betraf etwa die Sprachknöpfe in den Optionen und „Tierausbilder finden“ auf Französisch, Spanisch, Portugiesisch und Russisch.

<!--
Template for a new version (copy, fill in, delete empty groups) / Muster für eine neue Version:

## [1.2.3] - YYYY-MM-DD

### Added
- …
### Changed
- …
### Removed
- …
### Fixed
- …

### Deutsch

#### Neu
- …
#### Geändert
- …
#### Entfernt
- …
#### Behoben
- …
-->
