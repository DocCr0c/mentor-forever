# Mentor Forever – Schnittstellen zwischen Kern und Modulen

Anzeigename überall „Mentor Forever“ (TOC-Titel, Fenster, CurseForge), weil es „Mentor“ schon gibt. Befehle `/mentor` und `/mf`. Ordner und globale Tabelle heißen `MentorForever`.

Stand 01.12.2026. Verbindlich für alle Beiträge zu Mentor Forever. Änderungen an diesen Schnittstellen bitte in einem eigenen Pull Request, getrennt von anderen Änderungen.

## Ordner

| Ordner | Inhalt |
|---|---|
| `addon/MentorForever/Core/`, `UI/`, `MentorForever.toc` | Kern: Fenster, Import, Prüfung, Makros, Karte, Einstellungen |
| `addon/MentorForever/Locales/` | Texte der Oberfläche, erzeugt aus `tools/locales/texts.py` |
| `addon/MentorForever/Media/` | Symbole und Rahmen als TGA |
| `addon/MentorForever_Hunter/` | Jäger-Guide (`Guide.lua` ist die Quelle) |
| `addon/MentorForever_<Klasse>/` | Weitere Klassen-Guides, erzeugt von `tools/guides/` |
| `addon/MentorForever_Data/` | Lehrer, Zähm-Orte, Begleiter-Fähigkeiten, Talentbäume |
| `tools/`, `tests/` | Erzeugen, Packen und Prüfen; gemeinsame Testdatei ist `tests/run.py` |

Ein Pull Request sollte möglichst nur einen Bereich ändern.

## Globale Tabelle und Namensraum

Alle Dateien im Ordner `MentorForever` teilen sich den Addon-Namensraum (`local _, ns = ...`). `Core/Init.lua` macht ihn zusätzlich als globale Tabelle `MentorForever` verfügbar, damit die Module (eigene Addons) darauf zugreifen können. Weitere globale Namen legt der Kern nur an, wo das Spiel sie verlangt: die gespeicherten Variablen, die Slash-Befehle, das Mixin der Kartenpins und benannte Fenster (alle mit Präfix `MentorForever`). `tests/run.py` prüft das.

```lua
ns.VERSION / MentorForever.VERSION      -- z. B. "0.1.0"
ns.L / MentorForever.L                  -- Texte, siehe „Sprachen“
MentorForever.RegisterGuide(guide)      -- nur aus Klassenmodulen, z. B. MentorForever_Hunter
MentorForever.Media(kind, slug)         -- Pfad zu einer eigenen Grafik
```

## Sprachen

- Dateien in dieser Ladereihenfolge, vor allen Kern-Dateien: `Locales/Locales.lua` (Mechanik), `Locales/deDE.lua`, `Locales/enUS.lua`.
- Zugriff: `local L = ns.L`, dann `L.WINDOW_TITLE` oder `L["WINDOW_TITLE"]`. Schlüssel in GROSSBUCHSTABEN mit Unterstrich, vorne der Bereich (`WINDOW_`, `IMPORT_`, `SETTINGS_`, `STATUS_`, `MACRO_`, `MAP_`, `TRAINER_` …). Platzhalter mit `string.format`, z. B. `L.IMPORT_ERROR_LINE:format(zeile)`.
- Standard nach `GetLocale()`: `deDE` → Deutsch, sonst Englisch. Umschalten mit `ns.SetLanguage("auto"|"deDE"|"enUS")`, abfragen mit `ns.GetLanguage()`, Rückruf `ns.OnLanguageChanged(func)`. Der Kern speichert die Wahl in `MentorForeverDB.language` und ruft `ns.SetLanguage` bei `ADDON_LOADED`.
- Suche: aktive Sprache → Deutsch → `ns.LDefaults` (vom Kern, `Core/LocaleDefaults.lua`, deutsche Texte neuer Schlüssel) → der Schlüssel selbst.
- Neue Schlüssel trägt der Kern nur in `Core/LocaleDefaults.lua` ein. Die Übersetzungen kommen in `tools/locales/texts.py` dazu, mit den offiziellen Spielbegriffen.
- Zauber-, Talent-, Gegenstands-, Klassen- und Zonennamen stehen nie in den Sprachdateien. Der Kern holt sie über ihre ID aus dem Spiel. Wo Blizzards GlobalStrings einen Begriff liefern, nutzt die Sprachdatei diesen.

## Grafiken

- Symbole: `Media/Icons/<slug>.tga`, 64 × 64, mit Alphakanal.
- Rahmen: `Media/Frames/<slug>.tga`, 128 × 128, Symbol im Bereich 32..96.
- `<slug>` wie im Symbolsatz (Kleinbuchstaben, Bindestriche, keine Umlaute), z. B. `lehrer-finden`, `pin-zaehm-ort`.
- Der Kern ruft `Mentor.Media("icon", "lehrer-finden")` bzw. `Mentor.Media("frame", "gelernt")` und bekommt `Interface\AddOns\MentorForever\Media\Icons\lehrer-finden.tga`.
- `Media/Ready.lua` listet die fertigen Slugs: `ns.MediaReady = { icon = { ["lehrer-finden"] = true, … }, frame = { … } }`. Für Slugs, die dort fehlen, zeigt der Kern ein Spielsymbol als Ersatz, damit nie grüne Flächen erscheinen.

## Daten-Modul (Lehrer, Zähm-Orte)

`MentorForever_Data` ist LoadOnDemand und hängt von `MentorForever` ab. Der Kern lädt es bei Bedarf und liest danach die globale Tabelle `MentorForever_Data`:

```lua
MentorForever_Data = {
  version = "2026-12-01",
  Sources = { wiki = { name = "warcraft.wiki.gg", url = "...", date = "2026-12-01" } },
  Trainers = {
    { npc = 3352, kind = "class", class = "HUNTER", faction = "Horde", map = 1454, x = 0.665, y = 0.181,
      name = { deDE = "...", enUS = "..." }, src = "wiki", check = true },
    -- kind = "pet" für Tierlehrer, class weglassen
  },
  Taming = {
    { npc = 1234, family = "Cat", minLevel = 10, maxLevel = 11, faction = nil,
      map = 1438, x = 0.42, y = 0.51,            -- oder spots = { { map = 1438, x = 0.42, y = 0.51 }, … }
      abilities = { { spell = 16827 } },        -- Zauber-ID des Rangs; nur wenn unbekannt { key = "Claw", rank = 1 }
      name = { deDE = "...", enUS = "..." }, src = "wiki", check = true },
  },
}
```

- `map` ist die UiMapID des Spiels (wie `C_Map.GetBestMapForUnit`), `x` und `y` von 0 bis 1 (66,5 → 0.665). Classic-UiMapIDs sind für Forever zu prüfen; der Kern lernt die echten Werte bei jedem Lehrerbesuch mit.
- `faction`: `"Alliance"`, `"Horde"`, `"Neutral"` oder `nil` für beide.
- `check = true`: Forever-Abweichung möglich, noch zu prüfen. `verified = true` erst, wenn der Ort im Spiel bestätigt ist.
- `npc`, `map` und Ort sind Pflicht. Der Kern verwirft ungültige Einträge und meldet sie mit `/mentor debug`.
- `src` ist das Kürzel aus `Sources`: bei Lehrern die Quelle der NPC-ID, bei Zähm-Tieren die Quelle des gelehrten Rangs. `loc` ist das Kürzel der Quelle für die Koordinaten, wenn es nicht dieselbe wie `src` ist.
- `starter = true` markiert Lehrer im Startgebiet, die nur bis etwa Stufe 6 lehren. „Nächsten Lehrer finden“ überspringt sie ab Stufe 7.
- Einträge in `Sources` haben zusätzlich `note` (kurzer Hinweis zur Quelle).
- `TamingSpecial` (Datei `TamingSpecial.lua`): besondere Zähm-Tiere für den Reiter „Zähmen“ im Fenster und die Pfoten auf der Karte. Steht das Tier schon in `Taming`, reichen `npc`, `tags`, `note` (und Quellen); die übrigen Felder kommen dann von dort. Sonst dieselben Pflichtfelder wie in `Taming`.
  ```lua
  { npc = 2850, tags = { "rare", "ability" }, family = "Cat", minLevel = 37, maxLevel = 37, map = 1418, x = 0.6, y = 0.33,
    abilities = { { spell = 1234 } }, name = { enUS = "..." },
    note = { de = "...", en = "...", fr = "...", es = "...", pt = "...", ru = "..." }, src = "petopia", check = true },
  ```
  `tags`: `rare` (selten), `elite`, `look` (besonderes Aussehen), `ability` (besondere Fähigkeit), `exotic` (exotisch), `new` (neu in Forever); `elite` nie allein. `note` ist ein eigener, sachlicher Satz in allen sechs Textsprachen (Kurzcodes wie im Guide-Format), keine übernommenen Texte. Ein Tier steht höchstens einmal in der Liste.
- `PetAbilities` (Datei `PetAbilities.lua`, erzeugt von `tools/data/build_pet_abilities.py`): alle Ränge der Begleiter-Fähigkeiten, `{ name = "Bite", rank = 3, spell = 17256, level = 16, petLevel = 16, tp = 7, source = "tame", notFamilies = { "Bird of Prey", "Crab", "Scorpid" } }`. `source` ist `"trainer"` (Tierausbilder) oder `"tame"` (Zähmen); `families` = nur diese Familien, `notFamilies` = alle außer diesen; `check` nennt eine Abweichung der Quellen. Welches Tier einen Rang lehrt, steht in `Taming`. Nicht von Hand ändern.
- `Families` (Datei `Families.lua`, erzeugt von `tools/data/build_families.py` aus der Client-Tabelle CreatureFamily): `Families["Cat"] = { id = 2, icon = 132185, name = { deDE = "Katze", enUS = "Cat", … } }`. Schlüssel ist der englische Name wie bei `family` in `Taming`. Nicht von Hand ändern.

### Kern-Bausteine für Daten und Ziele

- `ns.Data.Load()` lädt `MentorForever_Data` bei Bedarf und gibt die Tabelle zurück, sonst `nil` und einen Grund (`"combat"`, `"missing"`, `"disabled"`). Im Kampf wird nichts geladen.
- `ns.Data.ValidPlace(map, x, y)`, `ns.Data.WorldPos(map, x, y)` (Kontinent, x, y in Yards), `ns.Data.PlayerPlace()` (Karte, x, y der Spielfigur oder `nil`), `ns.Data.MapName(map)`, `ns.Data.NpcName(npc)` (Name im Spiel, sonst `nil`; dann `name.enUS` anzeigen).
- `ns.Data.PetAbility(spell)` (Rang aus `PetAbilities` oder `nil`), `ns.Data.PetAbilityTamers(spell)` (Tiere aus `Taming`, die den Rang lehren, eigene Fraktion, niedrigste Stufe zuerst), `ns.Data.FamilyName(key)` (Familienname in Client-Sprache).
- `ns.Waypoint.Set(map, x, y, title)` setzt ein Ziel: mit TomTom einen Pfeil, sonst die eingebaute Kartenmarkierung. Rückgabe `"tomtom"` oder `"map"`, sonst `nil` und `"place"`, `"map"` oder `"api"`. `ns.Waypoint.Clear()` entfernt es.

### Zähm-Orte auf der Weltkarte (`UI/MapPins.lua`, `UI/MapPins.xml`)

- Nur für Jäger. Eigener Datenanbieter an `WorldMapFrame` (`MapCanvasDataProviderMixin`), Pin-Vorlage `MentorForeverTamingPinTemplate` (XML, Mixin `MentorForeverTamingPinMixin`). Das Datenmodul wird erst beim Öffnen der Karte über `ns.Data.Load()` geladen; im Kampf wartet die Karte bis `PLAYER_REGEN_ENABLED`.
- Ein Pin je Ort (`spots` oder `map/x/y`), nur auf der Karte der Zone. Tiere über der eigenen Stufe erscheinen grau.
- Tooltip: Name aus dem Spiel (`ns.Data.NpcName`, sonst `name.enUS`), Familie aus `Families`, Stufe, Fähigkeiten mit Rang (`Game.SpellLabel`), Hinweis „noch nicht bestätigt“ ohne `verified`.
- Linksklick: `ns.Waypoint.Set(map, x, y, Name)`. Einstellung `MentorForeverDB.mapTaming` (Standard an), `ns.MapPins.SetEnabled(bool)`.

### Lehrer-Ratgeber (`UI/TrainerAdvisor.lua`)

- Ergänzt Blizzards Lehrerfenster (`Blizzard_TrainerUI`, Forever nutzt die Mainline-Fassung) nur per `hooksecurefunc` auf `ClassTrainerFrame_InitServiceButton`, `ClassTrainerFrame_Update` und `GameTooltip:SetTrainerService`. Eigener Event-Frame; `Core/Main.lua` bleibt unberührt.
- Zuordnung einer Lehrerzeile zum Guide über die Zauber-ID aus `C_TooltipInfo.GetTrainerService(index).id`, ersatzweise über Name und Rang aus dem Spiel. Gilt für Klassenlehrer (Liste `trainer`) und Tierausbilder (`C_Trainer.GetTrainerType()`, Liste `petAbilities`), Berufslehrer bleiben unberührt. Beim Tierausbilder richtet sich „fällig“ nach der Stufe des Begleiters (ohne Begleiter nach der eigenen).
- Was der Tierausbilder als erlernt („used“) zeigt, merkt sich Mentor je Charakter in `MentorForeverCharDB.petLearned[spell] = true`; daraus liest `Game.PetAbilityKnown` für die Aufgabenliste (sonst Zauberbuch des Jägers und des Begleiters, nie `false`).
- Status: `learn` (Grün, Rahmen `empfohlen`), `catchup` (Orange, Guide-Stufe unter der letzten fälligen Lehrer-Stufe), `optional` (Silber), `skip` (Rot), `learned` (Gold, Lehrer meldet „used“), `locked` (Grau, Lehrer meldet „unavailable“). `info` und Zauber ohne Guide-Eintrag bleiben ohne Rahmen.
- Knopf „Empfohlenes erlernen“ kauft alle verfügbaren `learn`/`catchup`, älteste Guide-Stufe zuerst, soweit Geld bzw. Ausbildungspunkte reichen; gekauft wird in einem Klick von hinten nach vorn (`BuyTrainerService`).
- Im Kampf und bei geheimen Werten (`issecretvalue`) tut der Ratgeber nichts. Abschaltbar in den Optionen: `MentorForeverDB.trainerAdvisor = false` (nil gilt als an).
- Ohne Spiel prüfbar: `Advisor.BuildIndex`, `DueLevel`, `Classify`, `PickPurchases`; Tests in `tests/test_trainer.py` (läuft in `tests/run.py` mit).

### Werkzeug-Makros (`Core/ToolMacros.lua`)

- `ToolMacros.LIST`: Mentor-Funktionen als Makro (`/mentor`, `/mentor trainer`, `/mentor pettrainer` und `/mentor tame` nur für Jäger), Symbol als Datei-ID eines Zaubersymbols, Namen über `TOOL_*_NAME`.
- `ToolMacros.Ensure(t)` / `Pickup(t)` legen das Makro über `Game.EnsureMacro` an (nur außerhalb des Kampfes). Der zuletzt benutzte Name steht in `MentorForeverCharDB.toolMacros[key]` und zählt beim Suchen mit (Sprachwechsel). Heißt schon ein eigenes Makro so, ohne `/mentor` im Text, gibt es `nil, "taken"` und Mentor ändert nichts.
- Anzeige im Reiter Makros, Abschnitt „Mentor-Werkzeuge“ (`build.tools` in `UI/Window.lua`).

## Guide-Format (Version 1)

Ein Guide ist eine Lua-Tabelle (Klassenmodul) oder ein Import-Text (`!MENTOR1!` gefolgt von JSON). Beide haben denselben Aufbau. Die genaue Beschreibung für KIs steht im Prompt (`Core/Prompt.lua`); die Prüfregeln stehen in `Core/Format.lua`.

```json
{
  "format": "mentor-guide", "version": 1,
  "id": "hunter-bm-doccr0c", "class": "HUNTER",
  "title": { "de": "...", "en": "..." }, "author": "...", "updated": "2026-12-01",
  "talents": [ { "key": "da", "tree": 1, "row": 1, "col": 2, "max": 5, "spell": 12345,
                 "name": { "de": "...", "en": "..." }, "note": { "de": "...", "en": "..." } } ],
  "talentOrder": [ "da", "da", "da" ],
  "trainer": [ { "level": 4, "items": [ { "do": "learn", "spells": [13163], "note": { "de": "..." } } ] } ],
  "petAbilities": [ { "level": 10, "items": [ { "do": "learn", "spells": [2649] } ] } ],
  "macros": [ { "key": "M01", "level": 1, "icon": 132369, "name": { "de": "...", "en": "..." },
                "body": "#showtooltip\n/cast !{spell:75}", "replaces": null, "note": { "de": "..." } } ],
  "tips": [ { "level": 9, "text": { "de": "...", "en": "..." } },
            { "level": 20, "races": [ "TROLL" ], "text": { "de": "..." } } ],
  "notes": [ { "title": { "de": "..." }, "text": { "de": "..." } } ]
}
```

- `talentOrder[i]` ist der Punkt auf Stufe `9 + i` (erster Punkt auf Stufe 10).
- `spell` (optional) am Talent: Zauber-ID der Talent-Definition im Trait-Baum (die `Game.ReadTalents` je Knoten als `spellID` liest). `Game.TalentNode` sucht zuerst darüber, dann über die Namen. Im Beispiel ist 12345 ein Platzhalter.
- `do`: `learn`, `skip`, `optional` oder `info` (nur Hinweis, z. B. Klassenquest).
- `petAbilities` (optional, Jäger): Begleiter-Fähigkeiten im selben Aufbau wie `trainer`; `level` = Stufe, ab der der Begleiter den Rang lernen kann. `learn`-Einträge werden Aufgaben `a:<Stufe>` (Art `pet`), geprüft über `state.petKnown`. Das Stufenbuch zeigt dazu Herkunft (Tierausbilder oder Zähmen mit den ersten drei Tieren aus `Taming`), Begleiterstufe, Ausbildungspunkte und Familien aus `PetAbilities`.
- `races` (optional) an Lehrer- und Begleiter-Einträgen, Makros, Tipps und Notizen: Völker, für die der Eintrag gilt (`HUMAN`, `DWARF`, `NIGHTELF`, `GNOME`, `ORC`, `UNDEAD`, `TAUREN`, `TROLL`, `SKYBORNE`). Ohne `races` gilt er für alle. `ns.activeGuide` ist die Sicht für das Volk des Spielers (`Guides.ForRace`); der gespeicherte Guide steht in `ns.activeGuide.source`, falls gefiltert wurde.
- Makro-Text: Zaubernamen nur als `{spell:ID}`. Der Kern setzt beim Anlegen den Namen in Client-Sprache ein. Höchstens 255 Zeichen nach dem Einsetzen.
- Texte: `de` ist Pflicht, `en` optional (fehlt es, still `de`).

## Talent-Link-Import (`Core/TalentLink.lua`)

Liest Links von talentsforever.com im aktuellen Code-Format (Endziffer `12`) und baut daraus einen Guide: Talente und `talentOrder` aus dem Link, alles andere aus dem aktiven Guide der Klasse. Der neue Guide heißt `<id>-link` und wird wie ein Import gespeichert.

- Format: `/<klasse>/<stufe>/<b1>-<b2>-<b3>[-<l1>-<l2>-<l3>][-<reihenfolge>]-12`, Ziffer je Talent in der Reihenfolge von talentsforever.com/data.json; Reihenfolge-Code mit 58 Symbolen (`TalentLink.SYMS`) und optionaler Anzahl 1–4. Legacy-Teile werden übersprungen. Ältere Versionen werden abgelehnt (`oldVersion`).
- Fehlt die Reihenfolge, verteilt Mentor die Punkte Baum für Baum (meiste Punkte zuerst) von oben nach unten.
- Talentdaten: `MentorForever_Data.Talents[CLASS] = { {…}, {…}, {…} }`, drei Bäume, je Talent `{ name = "<englisch>", row, col, max, spell }`, **genau in data.json-Reihenfolge, auch Talente ohne Punkte**, sonst verschieben sich die Ziffern. Die Datei erzeugt `tools/guides/build_guides.py`; die Tests nutzen sie direkt.
- Talente, die im Grund-Guide auf demselben Feld stehen, behalten dessen Namen in allen Sprachen, Hinweis und `spell`.
- Wowhead- und andere Rechner-Links liest Mentor nicht (Format nicht belegt).

## Feedback (`Core/Feedback.lua`, `UI/Feedback.lua`)

Das Spiel kann keine Links öffnen. Mentor zeigt die Adressen deshalb in Feldern zum Markieren und Kopieren.

- `Feedback.FORM_URL`: Adresse des Formulars (`…/viewform`), leer = nur GitHub. `Feedback.FORM_INFO_ENTRY`: Kennung des Felds „Infoblock“ (`entry.<Zahl>`, aus dem vorausgefüllten Link des Formulars). Ist sie gesetzt, hängt `Feedback.FormLink(info)` den Infoblock prozentkodiert an (`usp=pp_url&entry.<Zahl>=…`).
- `Feedback.ISSUES_URL`: Auswahl der Issue-Vorlagen auf GitHub.
- `Feedback.Info()`: Infoblock auf Englisch: Addon-Version, Spielversion mit Build und Interface, Client- und Mentor-Sprache, Klasse, Stufe, Volk, Fraktion, aktiver Guide (Kennung, Stand, eingebaut oder importiert) und ein Modulproblem, falls es eins gibt. Keine Charakter-, Realm- oder Gildennamen.
- Öffnen: Knopf oben rechts im Guide-Fenster, Knopf in den Optionen, `/mentor feedback`. Nichts davon ist im Kampf gesperrt.
- Wer das Addon weitergibt (Fork), setzt hier die eigenen Adressen ein.
