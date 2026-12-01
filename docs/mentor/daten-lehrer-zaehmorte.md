# Daten: Lehrer und Zähm-Orte (MentorForever_Data)

Stand 2026-12-01. Das Modul enthält nur Fakten: NPC-ID, Karte (UiMapID), Ort (0 bis 1), Fraktion und die Quelle je Eintrag. Format siehe `schnittstellen.md`, Abschnitt „Daten-Modul“. Prüfung: `python3 tests/test_data.py`.

## Umfang

- **Klassen- und Tierlehrer:** 233 Einträge für alle 9 Klassen, Allianz und Horde, dazu Tierlehrer. 205 davon ohne `check`, weil zwei Quellen den Forever-Ort übereinstimmend nennen (Abstand höchstens 1,5 Kartenprozent). 42 sind Lehrer im Startgebiet (`starter = true`), die nur bis etwa Stufe 6 lehren.
- **Nicht enthalten:** Portallehrer der Magier und Dämonenlehrer der Hexenmeister (sie lehren keine Klassenfähigkeiten im üblichen Sinn).
- **Zähm-Orte:** 112 Tiere für 83 verschiedene Ränge von Begleiter-Fähigkeiten (Klaue, Biss, Spurt usw.), zusammen 121 Zuordnungen. Je Rang das niedrigststufige Tier mit bekanntem Ort in den Östlichen Königreichen und in Kalimdor (Zephrasinsel nur, wenn es sonst keins gibt). Alle mit `check = true`, weil noch niemand sie in Forever angesehen hat. Manche dieser Tiere sind seltene Einzeltiere, und manchmal liegt die Stufe des Tiers unter der Mindeststufe des Rangs; der Begleiter kann den Rang dann erst später einsetzen.
- **Begleiter-Fähigkeiten:** alle 153 Ränge (26 Fähigkeiten) in `PetAbilities.lua`, erzeugt von `tools/data/build_pet_abilities.py`. Zauber-ID, Lernstufe und Familien aus talentsforever.com/data.json (Spieldaten), Begleiterstufe, Ausbildungspunkte und Herkunft aus Petopia (Forever). Beim Tierausbilder gibt es nur Knurren, Große Ausdauer, Natürliche Rüstung und die fünf Widerstände; alles andere lernt man durch Zähmen. Zwei Lücken: Schattenwiderstand Rang 4 steht bei Petopia mit Begleiterstufe 40, in den Spieldaten mit 50 (`check`, zu prüfen); Netz Rang 5 fehlt bei Petopia (keine Begleiterstufe, keine Ausbildungspunkte).
- **Zusätzliche Zähm-Orte für fehlende Ränge:** 3 Tiere in `TamingRanks.lua` (von Hand gepflegt, je mit Kommentar und Quelle): Sandstrider (Staubwolke 2), Crazed Sandstrider (Staubwolke 3) in Desolace und Drywallow Vicejaw (Zerfleischen 3) in den Düstermarschen. Alle mit `check = true`.
- **Besondere Tiere:** 47 Einträge in `TamingSpecial.lua` für den Reiter „Zähmen“ (seltene Tiere, ungewöhnliches Aussehen, besondere Fähigkeiten, neu in Forever). Erzeugt von `tools/data/build_taming_special.py` aus `tools/data/taming_special.json`; dort stehen je Tier die Quell-URLs. 11 Tiere stehen schon in `Taming.lua`, dafür gibt es nur Merkmale und Hinweis. 37 haben `check = true`.
- `verified` setzt niemand von Hand, sondern erst nach Bestätigung im Spiel.

## Felder zusätzlich zur Schnittstelle

- `src`: Quelle des Eintrags (bei Lehrern die NPC-ID, bei Zähm-Tieren der gelehrte Rang). `loc`: Quelle der Koordinaten, wenn sie anders ist.
- `starter = true`: Lehrer im Startgebiet.

## Wie die Daten entstanden sind

1. **Lehrer-IDs** aus den Lehrer-Kategorien von warcraft.wiki.gg, fehlende IDs per Namenssuche auf classicdb.ch.
2. **Classic-Ort** (Stand 1.12) von classicdb.ch. Dort steht auch der Titel („<Hunter Trainer>“), so fallen NPCs heraus, die erst später Lehrer wurden.
3. **Forever-Karten** aus dem Client 1.60.1.71139 (Tabellen UiMap und UiMapAssignment, gelesen über wago.tools). Die UiMapIDs 1411 bis 1458 sind dieselben wie in Classic. Neu sind 2482 Hyjal, 2521/2665 Zephrasinsel, 2548 Riverglades, 2652 Shen'dralas. In **Sturmwind, Mulgore, Rotkammgebirge und Östliche Pestländer** hat Forever andere Kartengrenzen. Dort sind die Classic-Koordinaten über die Weltkoordinaten auf die Forever-Karte umgerechnet. Die Umrechnung stimmt bei 24 von 25 Sturmwinder Lehrern auf 0,5 Einheiten mit der Forever-Liste von Warcraft Tavern überein; der 25. ist in Forever umgezogen.
4. **Abgleich mit Forever:** Jeder Lehrer ist mit der Forever-Lehrerliste von Warcraft Tavern verglichen. Stimmt der Ort, gilt er als bestätigt. Weicht er ab, steht der Forever-Ort im Eintrag, mit `check = true` und dem alten Ort im Kommentar. In Mulgore nennt diese Liste bei einigen Lehrern noch die alten Classic-Koordinaten; dort bleibt der umgerechnete Ort. Wo die Quellen bei der Fraktion uneins sind, steht `check = true`.
5. **Zähm-Tiere:** welches Tier welchen Rang lehrt, laut Petopia (Forever-Teil), nur eine Auswahl. Ort der Classic-Tiere von classicdb.ch (bis zu 3 Häufungen als `spots`), Ort der Forever-Tiere aus warcraft.wiki.gg. Zauber-IDs der Ränge von talentsforever.com (CC BY 4.0).
6. **Besondere Tiere:** Auswahl nach Petopia (Forever-Teil: Aussehen, Flags wie Rare oder Exotic, „Knows“), Ort aus warcraft.wiki.gg (Forever-Karten) oder classicdb.ch (Classic). Classic-Koordinaten in Zonen mit geänderten Kartengrenzen rechnet der Generator wie bei den Lehrern auf die Forever-Karte um. Der Hinweis je Tier ist ein eigener Satz in sechs Textsprachen; Fähigkeiten stehen darin als `{spell:ID}` und erscheinen im Spiel mit dem Namen aus dem Client. Ortsnamen stehen nicht im Hinweis, weil es für sie keine belegten Übersetzungen gibt.

Übernommen sind nur Fakten, keine Texte. Die Quellen stehen in `MentorForever_Data.Sources`; nennungspflichtig ist nur talentsforever.com. Die englischen NPC-Namen (`name.enUS`) gehören Blizzard; sie dienen nur als Anzeige, bis der Kern den Namen im Spiel gelesen hat.

## Lücken (zu prüfen)

**Lehrer ohne belegte NPC-ID:** Diese Forever-Lehrer nennt die Forever-Liste, aber keine offene Quelle hat ihre NPC-ID (bei Jessa Weaver gibt es nur eine ID aus einer späteren Erweiterung). Ohne ID nimmt der Kern keinen Eintrag an; Mentor lernt sie beim ersten Besuch. Wichtig: Für Allianz-Schamanen gibt es dadurch nur den Startgebiets-Lehrer Teo Hammerstorm.

- Hana Lighthoof (Druid, Horde): Mulgore, Camp Gev'rek 33.4/22.2
- Lotheluum Starbreeze (Druid, beide): Zephras Isle, Valanaar 64.0/75.1
- Naeluna Swiftmend (Druid, beide): Zephras Isle, Shen'dar Village 45.2/44.3
- Elayaa Easewind (Hunter, beide): Zephras Isle, Shen'dar Village 45.2/44.3
- Torin Treehame (Hunter, Alliance): The Hinterlands, Aerie Peak 14.6/42.8
- Jessa Weaver (Mage, Alliance): Dalaran, The Violet Gate 17.7/69.5
- Shenaan Spellwind (Mage, beide): Zephras Isle, Shen'dar Village 45.1/45.8
- Isaac Chan (Pet, Alliance): Elwynn Forest, Goldshire 41.7/66.4
- Quel'dora Quickgale (Pet, beide): Zephras Isle, Valanaar 59.6/72.5
- Boarton Shadetotem (Rogue, Horde): Thunder Bluff, Lower Rise 39.6/65.6
- Miriaan Mistblade (Rogue, beide): Zephras Isle, Shen'dar Village 43.2/43.3
- Aarnor Galestrike (Shaman, Horde): Zephras Isle, Shen'dar Village 43.5/44.8
- Eldrun Stormbreaker (Shaman, Alliance): Ironforge, Forlorn Cavern 47.3/13.5
- Farseer Maret Firetend (Shaman, Alliance): The Hinterlands, Aerie Peak 14.4/42.6
- Ingrid Dunwald (Shaman, Alliance): Dun Morogh, Kharanos 47.5/52.0
- Palah Thunderhoof (Shaman, Horde): Mulgore, Camp Gev'rek 33.6/22.4
- Sessaria Skystride (Shaman, Horde): Zephras Isle, Valanaar 58.3/78.6
- Bordolf Axegrim (Warrior, Alliance): The Hinterlands, Aerie Peak 14.5/43.0
- Corsan Earthrazer (Warrior, beide): Zephras Isle, Shen'dar Village 45.0/45.1

**Begleiter-Ränge ohne Zähm-Ort:** Für 13 der 105 Ränge, die man durch Zähmen lernt, ist kein Tier mit belegtem Ort eingetragen (vorher 22). Wowhead Forever, wo die Spawn-Orte der neuen Forever-Tiere stünden, war bei der Recherche nicht abrufbar.

Tier bekannt (laut Petopia Forever), aber ohne belegte Koordinaten:

- Charge Rang 4: Young Paletusk 258331, Mature Paletusk 255851 (Riverglades)
- Dismember Rang 4: Elder Daggermaw 272384 (Düstermarschen)
- Dust Cloud Rang 4: Moonstrider 272391 (Mondlichtung)
- Mine! Rang 3: Marsh Owl 272389 (Alteracgebirge)
- Pinch Rang 4: Shore Crawler 256807 (Riverglades; nicht der Shore Crawler 1216 aus Westfall)
- Tendon Rip Rang 5: Snickerfang Matriarch 272386 (Verwüstete Lande)

Nur in einer Instanz bekannt, deshalb nicht eingetragen:

- Sonic Blast Rang 3: Shrike Bat 4861 (Uldaman, Elite). Im Freien nennt Petopia Roosting Duskbat 262037 (Riverglades), ohne Koordinaten.

Kein Tier bekannt (Petopia Forever: „No known training source“). Das heißt nur, dass noch niemand ein Tier gefunden hat, nicht, dass der Rang nicht zähmbar ist:

- Dismember Rang 5, Lightning Breath Rang 1, Mine! Rang 2, Savage Rend Rang 4, Tendon Rip Rang 4, Thunderstomp Rang 4

**Weitere offene Punkte**

- NPC-Namen stehen nur auf Englisch. Für deutsche Namen gibt es keine offene Quelle.
- Alodan the Hopeful (Paladin, Donnerfels) fehlt in der Forever-Liste von Warcraft Tavern und ist mit `check` markiert.
- Ob ein Tier in Forever noch genau dieselben Fähigkeiten hat, ist bei allen Zähm-Orten zu prüfen.
- Petopia ist teils älter als der aktuelle Build (z. B. Werte von Dismember und Mine! vor Build 70425). Auch die Zuordnung Tier zu Rang kann daher veraltet sein.
- Bei manchen besonderen Tieren fehlen Koordinaten (u. a. Old Rusthowl, Gorefang, Echeyakee, Sian-Rotam, Bloodroar); sie sind nicht eingetragen. Core Hound ist in Forever noch nicht zähmbar.
