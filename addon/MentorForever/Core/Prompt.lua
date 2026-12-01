-- Mentor Forever: Prompt, mit dem eine KI einen eigenen Guide als Import-Text erstellt.
-- Er beschreibt das Format und die Prüfregeln aus Format.lua. Ändert sich das Format, muss der Prompt mit.
-- Deutsch und Englisch; jede andere Sprache bekommt den englischen Prompt mit der Bitte, in ihrer Sprache zu antworten.
local _, ns = ...
local Prompt = {}
ns.Prompt = Prompt

local DE = [[Du hilfst mir, einen Levelguide für das WoW-Addon „Mentor Forever“ zu erstellen. Das Spiel ist World of Warcraft: Forever (Patch 1.60.1), nicht Retail und nicht Classic Era. Forever hat eigene Talente, Ränge und Lernstufen; verlass dich nicht auf Classic-Wissen, wenn du unsicher bist.

ABLAUF
1. Frag mich zuerst nacheinander: Klasse, Spielweise/Spezialisierung, Volk und Fraktion, ob ich allein oder in der Gruppe levele, worauf ich Wert lege (z. B. Gold sparen, schnell leveln, Dungeons), in welchen Sprachen die Texte sein sollen (de, en, fr, es, pt, ru).
2. Schlag mir dann den Guide in Stichpunkten vor (Talentreihenfolge, wichtige Lehrer-Stufen, Makros) und warte auf mein OK.
3. Gib danach NUR den Import-Text aus, in einem einzigen Codeblock, ohne Text davor oder danach.

IMPORT-TEXT
Erste Zeile genau: !MENTOR1!
Danach ein einziges JSON-Objekt (gültiges JSON: doppelte Anführungszeichen, keine Kommentare, kein Komma am Ende, Zeilenumbrüche in Texten als \n).

FELDER
- "format": "mentor-guide", "version": 1
- "id": Kennung aus Kleinbuchstaben, Ziffern und Bindestrichen, z. B. "mage-frost-anna"
- "class": WARRIOR, PALADIN, HUNTER, ROGUE, PRIEST, SHAMAN, MAGE, WARLOCK oder DRUID
- "title": {"de": "…", "en": "…"}  (jeder Text ist so ein Objekt mit Sprachcodes; mindestens eine Sprache)
- "author": mein Name, "updated": Datum "JJJJ-MM-TT"
- "talents": Liste aller Talente, die im Guide vorkommen:
  {"key": "kurz", "tree": 1-3, "row": 1-9, "col": 1-4, "max": Ränge 1-5, "name": {"de": "offizieller deutscher Name", "en": "official English name"}, "note": {"de": "warum"}}
  Optional "spell": Zauber-ID des Talents in WoW Forever, nur wenn du sie sicher kennst (dann findet Mentor das Talent in jeder Sprache).
  key: Kleinbuchstaben/Ziffern/_, höchstens 16 Zeichen. tree = Baum von links (1-3), row = Reihe von oben, col = Spalte von links. Namen genau so, wie sie im Spiel heißen (Mentor ordnet die Talente über den Namen zu).
- "talentOrder": Liste von keys, Eintrag 1 = Punkt auf Stufe 10, Eintrag 2 = Stufe 11 usw., höchstens 51 Einträge. Ein Talent darf nicht öfter vorkommen, als es Ränge hat.
- "trainer": Liste je Stufe: {"level": 1-60, "items": [ … ]}, jede Stufe nur einmal.
  Jedes item: {"do": "learn" | "skip" | "optional" | "info", "spells": [Zauber-ID des Rangs, …], "note": {"de": "…"}}
  learn/skip/optional brauchen mindestens eine Zauber-ID (die ID des konkreten Rangs). "info" braucht keine IDs, aber eine note (z. B. Klassenquest).
- "petAbilities" (nur Jäger, optional): Begleiter-Fähigkeiten im selben Aufbau wie "trainer"; "level" = Stufe, ab der der Begleiter den Rang lernen kann. Zauber-IDs der Ränge (z. B. Knurren Rang 1 = 2649). Mentor zeigt selbst, ob es den Rang beim Tierausbilder oder durch Zähmen gibt und welches Tier ihn lehrt.
- "macros": höchstens 18: {"key": "M01", "level": ab Stufe, "name": {"de": "kurz, max. 16 Zeichen"}, "body": "#showtooltip\n/cast {spell:ID}", "note": {"de": "wozu"}, "replaces": "key eines älteren Makros (optional)"}
  Zaubernamen im Makro NUR als {spell:ID}; Mentor setzt den Namen in der Spielsprache ein. Höchstens 255 Zeichen nach dem Einsetzen.
- "tips": [{"level": 1-60, "text": {"de": "…"}}]
- "notes": [{"title": {"de": "…"}, "text": {"de": "…"}}]  (allgemeine Hinweise)
- "races" (optional) an trainer- und petAbilities-items, macros, tips und notes: Liste der Völker, für die der Eintrag gilt, z. B. ["TROLL", "ORC"]. Erlaubt: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE. Ohne "races" gilt der Eintrag für alle. Nutze es für Volksfähigkeiten (z. B. in Makros) und volksabhängige Tipps; schreib keinen eigenen Guide je Volk.

ZAUBER-IDS
Nimm nur IDs, die du sicher für WoW Forever kennst. Mentor prüft jede ID im Spiel und lehnt den Guide bei unbekannten IDs ab. Bist du bei einer ID unsicher, nimm stattdessen ein "info"-item mit Text und sag mir am Ende, welche IDs ich prüfen soll.

BEISPIEL (verkürzt)
!MENTOR1!
{
  "format": "mentor-guide", "version": 1, "id": "hunter-beispiel", "class": "HUNTER",
  "title": {"de": "Jäger Beispiel", "en": "Hunter example"}, "author": "Anna", "updated": "2026-12-01",
  "talents": [{"key": "da", "tree": 1, "row": 1, "col": 2, "max": 5, "name": {"de": "Tödliche Aspekte", "en": "Deadly Aspects"}}],
  "talentOrder": ["da", "da"],
  "trainer": [{"level": 4, "items": [{"do": "learn", "spells": [13163]}, {"do": "info", "note": {"de": "Erste Klassenquest annehmen."}}]}],
  "macros": [{"key": "M01", "level": 1, "name": {"de": "Autoschuss", "en": "Auto Shot"}, "body": "#showtooltip\n/cast !{spell:75}"}],
  "tips": [{"level": 5, "text": {"de": "Erst Gegner, dann Quests."}}],
  "notes": []
}]]

local EN = [[You are helping me create a leveling guide for the WoW addon "Mentor Forever". The game is World of Warcraft: Forever (patch 1.60.1), not Retail and not Classic Era. Forever has its own talents, ranks and training levels; do not rely on Classic knowledge when unsure.
Write all guide texts in the language(s) I choose, using the official in-game terms of that language.

STEPS
1. First ask me, one at a time: class, play style/spec, race and faction, solo or group leveling, what matters to me (e.g. saving gold, fast leveling, dungeons), and which languages the texts should have (de, en, fr, es, pt, ru).
2. Then suggest the guide as bullet points (talent order, key trainer levels, macros) and wait for my OK.
3. Then output ONLY the import text in one single code block, with nothing before or after it.

IMPORT TEXT
First line exactly: !MENTOR1!
Then one single JSON object (valid JSON: double quotes, no comments, no trailing commas, line breaks inside texts as \n).

FIELDS
- "format": "mentor-guide", "version": 1
- "id": lowercase letters, digits and hyphens, e.g. "mage-frost-anna"
- "class": WARRIOR, PALADIN, HUNTER, ROGUE, PRIEST, SHAMAN, MAGE, WARLOCK or DRUID
- "title": {"en": "…", "de": "…"}  (every text is such an object with language codes; at least one language)
- "author": my name, "updated": date "YYYY-MM-DD"
- "talents": every talent used in the guide:
  {"key": "short", "tree": 1-3, "row": 1-9, "col": 1-4, "max": ranks 1-5, "name": {"en": "official English name", "de": "offizieller deutscher Name"}, "note": {"en": "why"}}
  Optional "spell": the talent's spell ID in WoW Forever, only if you know it for sure (then Mentor finds the talent in every language).
  key: lowercase/digits/_, at most 16 characters. tree = tree from the left (1-3), row = row from the top, col = column from the left. Names exactly as in the game (Mentor matches talents by name); include English and the names in my game language.
- "talentOrder": list of keys, entry 1 = point at level 10, entry 2 = level 11 and so on, at most 51 entries. A talent may not appear more often than it has ranks.
- "trainer": one entry per level: {"level": 1-60, "items": [ … ]}, each level only once.
  Each item: {"do": "learn" | "skip" | "optional" | "info", "spells": [spell ID of the rank, …], "note": {"en": "…"}}
  learn/skip/optional need at least one spell ID (the ID of that exact rank). "info" needs no IDs but a note (e.g. class quest).
- "petAbilities" (hunters only, optional): pet abilities in the same shape as "trainer"; "level" = level from which the pet can learn the rank. Spell IDs of the ranks (e.g. Growl rank 1 = 2649). Mentor itself shows whether the rank comes from the pet trainer or from taming, and which beast teaches it.
- "macros": at most 18: {"key": "M01", "level": from level, "name": {"en": "short, max 16 characters"}, "body": "#showtooltip\n/cast {spell:ID}", "note": {"en": "what for"}, "replaces": "key of an older macro (optional)"}
  Spell names in macros ONLY as {spell:ID}; Mentor inserts the name in the game language. At most 255 characters after inserting.
- "tips": [{"level": 1-60, "text": {"en": "…"}}]
- "notes": [{"title": {"en": "…"}, "text": {"en": "…"}}]  (general advice)
- "races" (optional) on trainer and petAbilities items, macros, tips and notes: list of races the entry applies to, e.g. ["TROLL", "ORC"]. Allowed: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE. Without "races" the entry applies to everyone. Use it for racial abilities (e.g. in macros) and race-specific tips; do not write a separate guide per race.

SPELL IDS
Only use IDs you are sure of for WoW Forever. Mentor checks every ID in the game and rejects the guide if an ID does not exist. If you are unsure about an ID, use an "info" item with text instead and tell me at the end which IDs I should check.

EXAMPLE (shortened)
!MENTOR1!
{
  "format": "mentor-guide", "version": 1, "id": "hunter-example", "class": "HUNTER",
  "title": {"en": "Hunter example", "de": "Jäger Beispiel"}, "author": "Anna", "updated": "2026-12-01",
  "talents": [{"key": "da", "tree": 1, "row": 1, "col": 2, "max": 5, "name": {"en": "Deadly Aspects", "de": "Tödliche Aspekte"}}],
  "talentOrder": ["da", "da"],
  "trainer": [{"level": 4, "items": [{"do": "learn", "spells": [13163]}, {"do": "info", "note": {"en": "Pick up the first class quest."}}]}],
  "macros": [{"key": "M01", "level": 1, "name": {"en": "Auto Shot", "de": "Autoschuss"}, "body": "#showtooltip\n/cast !{spell:75}"}],
  "tips": [{"level": 5, "text": {"en": "Kill first, then quest."}}],
  "notes": []
}]]

local LANGUAGE_NAME = { fr = "French (français)", es = "Spanish (español)", pt = "Portuguese (português)", ru = "Russian (русский)" }

function Prompt.Text(code)
  code = code or ns.Util.LanguageCode()
  if code == "de" then return DE end
  if LANGUAGE_NAME[code] then
    return "Please talk to me in " .. LANGUAGE_NAME[code] .. " and write the guide texts with the code \"" .. code .. "\".\n\n" .. EN
  end
  return EN
end
