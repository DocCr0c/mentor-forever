-- Mentor Forever: prompt with which an AI creates a custom guide as an import text.
-- It describes the format and the check rules from Format.lua. If the format changes, the prompt must follow.
-- One prompt per language: German, English, French, Spanish, Portuguese, Russian.
local _, ns = ...
local Prompt = {}
ns.Prompt = Prompt

local DE = [[Du hilfst mir, einen Levelguide für das WoW-Addon „Mentor Forever“ zu erstellen. Das Spiel ist World of Warcraft: Forever (Patch {GAME}), nicht Retail und nicht Classic Era. Forever hat eigene Talente, Ränge und Lernstufen; verlass dich nicht auf Classic-Wissen, wenn du unsicher bist.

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
- "author": mein Name, "updated": Datum "JJJJ-MM-TT", "game": "{BUILD}" (genau so übernehmen, das ist mein Spielstand), "edition": 1 (bei einer überarbeiteten Fassung desselben Guides um 1 erhöhen)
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
- "keyItems" (optional): [{"item": Gegenstand-ID, "level": 1-60, "why": {"de": "…"}}] Gegenstände, ohne die der Guide nicht funktioniert (ab Stufe). Nur IDs aus einer WoW-Forever-Quelle, keine geratenen. Mentor prüft Taschen und Ausrüstung.
- "playstyle" (optional, Reiter „Spielweise“): {"about": {"de": "wie die Spielweise funktioniert"}, "phases": [{"level": ab Stufe, "title": {"de": "…"}, "text": {"de": "Rotation/Prioritäten"}}], "stats": [{"level": ab Stufe, "order": ["HIT", "STR", …], "note": {"de": "…"}, "title": {"de": "Rolle, optional"}}], "gear": [{"level": ab Stufe, "title": {"de": "z. B. Vor dem Schlachtzug"}, "items": [{"slot": "HEAD", "item": Gegenstand-ID, "alt": [IDs], "place": {"de": "Fundort"}, "how": "drop", "note": {"de": "…"}}]}], "sources": ["Namen der Guide-Seiten, keine Links"]}. Werte: STR, AGI, STA, INT, SPI, AP, RAP, SP, SPELLDMG, HEAL, HIT, SPELLHIT, CRIT, SPELLCRIT, HASTE, MP5, DEF, DODGE, PARRY, BLOCK, ARMOR, WEAPONDPS, WEAPONSKILL, FIRERES, NATURERES, FROSTRES, SHADOWRES, ARCANERES. Plätze: HEAD, NECK, SHOULDER, BACK, CHEST, WRIST, HANDS, WAIST, LEGS, FEET, FINGER, TRINKET, MAINHAND, OFFHAND, TWOHAND, SHIELD, HOLDABLE, RANGED, RELIC (zwei Ringe/Schmuckstücke = zwei Einträge). how: drop, quest, craft, vendor, reputation, world, pvp. Nur belegte Inhalte und echte Forever-Gegenstand-IDs; Mentor zeigt im Charakterfenster, was angelegt ist.
- "races" (optional) an trainer- und petAbilities-items, macros, tips und notes: Liste der Völker, für die der Eintrag gilt, z. B. ["TROLL", "ORC"]. Erlaubt: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE. Ohne "races" gilt der Eintrag für alle. Nutze es für Volksfähigkeiten (z. B. in Makros) und volksabhängige Tipps; schreib keinen eigenen Guide je Volk.

ZAUBER-IDS
Nimm nur IDs, die du sicher für WoW Forever kennst. Mentor prüft jede ID im Spiel und lehnt den Guide bei unbekannten IDs ab. Bist du bei einer ID unsicher, nimm stattdessen ein "info"-item mit Text und sag mir am Ende, welche IDs ich prüfen soll.

BEISPIEL (verkürzt)
!MENTOR1!
{
  "format": "mentor-guide", "version": 1, "id": "hunter-beispiel", "class": "HUNTER",
  "title": {"de": "Jäger Beispiel", "en": "Hunter example"}, "author": "Anna", "updated": "2026-12-01", "game": "{BUILD}", "edition": 1,
  "talents": [{"key": "da", "tree": 1, "row": 1, "col": 2, "max": 5, "name": {"de": "Tödliche Aspekte", "en": "Deadly Aspects"}}],
  "talentOrder": ["da", "da"],
  "trainer": [{"level": 4, "items": [{"do": "learn", "spells": [13163]}, {"do": "info", "note": {"de": "Erste Klassenquest annehmen."}}]}],
  "macros": [{"key": "M01", "level": 1, "name": {"de": "Autoschuss", "en": "Auto Shot"}, "body": "#showtooltip\n/cast !{spell:75}"}],
  "tips": [{"level": 5, "text": {"de": "Erst Gegner, dann Quests."}}],
  "notes": []
}]]

local EN = [[You are helping me create a leveling guide for the WoW addon "Mentor Forever". The game is World of Warcraft: Forever (patch {GAME}), not Retail and not Classic Era. Forever has its own talents, ranks and training levels; do not rely on Classic knowledge when unsure.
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
- "author": my name, "updated": date "YYYY-MM-DD", "game": "{BUILD}" (copy exactly, this is my game version), "edition": 1 (raise by 1 for a revised edition of the same guide)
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
- "keyItems" (optional): [{"item": item ID, "level": 1-60, "why": {"en": "…"}}] items the guide does not work without (from that level). Only IDs from a WoW Forever source, never guessed. Mentor checks bags and gear.
- "playstyle" (optional, "Playstyle" tab): {"about": {"en": "how the playstyle works"}, "phases": [{"level": from level, "title": {"en": "…"}, "text": {"en": "rotation/priorities"}}], "stats": [{"level": from level, "order": ["HIT", "STR", …], "note": {"en": "…"}, "title": {"en": "role, optional"}}], "gear": [{"level": from level, "title": {"en": "e.g. Pre-raid"}, "items": [{"slot": "HEAD", "item": item ID, "alt": [IDs], "place": {"en": "where it drops"}, "how": "drop", "note": {"en": "…"}}]}], "sources": ["names of guide sites, no links"]}. Stats: STR, AGI, STA, INT, SPI, AP, RAP, SP, SPELLDMG, HEAL, HIT, SPELLHIT, CRIT, SPELLCRIT, HASTE, MP5, DEF, DODGE, PARRY, BLOCK, ARMOR, WEAPONDPS, WEAPONSKILL, FIRERES, NATURERES, FROSTRES, SHADOWRES, ARCANERES. Slots: HEAD, NECK, SHOULDER, BACK, CHEST, WRIST, HANDS, WAIST, LEGS, FEET, FINGER, TRINKET, MAINHAND, OFFHAND, TWOHAND, SHIELD, HOLDABLE, RANGED, RELIC (two rings/trinkets = two entries). how: drop, quest, craft, vendor, reputation, world, pvp. Only content with evidence and real Forever item IDs; Mentor shows in the character frame what is worn.
- "races" (optional) on trainer and petAbilities items, macros, tips and notes: list of races the entry applies to, e.g. ["TROLL", "ORC"]. Allowed: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE. Without "races" the entry applies to everyone. Use it for racial abilities (e.g. in macros) and race-specific tips; do not write a separate guide per race.

SPELL IDS
Only use IDs you are sure of for WoW Forever. Mentor checks every ID in the game and rejects the guide if an ID does not exist. If you are unsure about an ID, use an "info" item with text instead and tell me at the end which IDs I should check.

EXAMPLE (shortened)
!MENTOR1!
{
  "format": "mentor-guide", "version": 1, "id": "hunter-example", "class": "HUNTER",
  "title": {"en": "Hunter example", "de": "Jäger Beispiel"}, "author": "Anna", "updated": "2026-12-01", "game": "{BUILD}", "edition": 1,
  "talents": [{"key": "da", "tree": 1, "row": 1, "col": 2, "max": 5, "name": {"en": "Deadly Aspects", "de": "Tödliche Aspekte"}}],
  "talentOrder": ["da", "da"],
  "trainer": [{"level": 4, "items": [{"do": "learn", "spells": [13163]}, {"do": "info", "note": {"en": "Pick up the first class quest."}}]}],
  "macros": [{"key": "M01", "level": 1, "name": {"en": "Auto Shot", "de": "Autoschuss"}, "body": "#showtooltip\n/cast !{spell:75}"}],
  "tips": [{"level": 5, "text": {"en": "Kill first, then quest."}}],
  "notes": []
}]]

-- French, Spanish, Portuguese, Russian: translated from EN (2026-12-01), to be checked by native speakers.
-- Field names, upper-case values, !MENTOR1! and the JSON example stay the same in every language.
local FR = [[Tu m’aides à créer un guide de montée en niveau pour l’addon WoW « Mentor Forever ». Le jeu est World of Warcraft: Forever (patch {GAME}), ni Retail ni Classic Era. Forever a ses propres talents, rangs et niveaux d’apprentissage ; ne te fie pas à tes connaissances de Classic en cas de doute.
Parle-moi en français. Rédige tous les textes du guide dans la ou les langues que je choisis, avec les termes officiels du jeu dans cette langue.

DÉROULEMENT
1. Demande-moi d’abord, une question à la fois : classe, style de jeu/spécialisation, race et faction, montée en niveau en solo ou en groupe, ce qui compte pour moi (p. ex. économiser de l’or, monter vite, donjons) et dans quelles langues les textes doivent être (de, en, fr, es, pt, ru).
2. Propose-moi ensuite le guide sous forme de liste à puces (ordre des talents, niveaux importants chez le maître, macros) et attends mon accord.
3. Ensuite, donne UNIQUEMENT le texte d’import, dans un seul bloc de code, sans rien avant ni après.

TEXTE D’IMPORT
Première ligne exactement : !MENTOR1!
Puis un seul objet JSON (JSON valide : guillemets doubles, pas de commentaires, pas de virgule finale, retours à la ligne dans les textes sous la forme \n).

CHAMPS
- "format": "mentor-guide", "version": 1
- "id" : lettres minuscules, chiffres et tirets, p. ex. "mage-frost-anna"
- "class" : WARRIOR, PALADIN, HUNTER, ROGUE, PRIEST, SHAMAN, MAGE, WARLOCK ou DRUID
- "title" : {"fr": "…", "en": "…"}  (chaque texte est un tel objet avec des codes de langue ; au moins une langue)
- "author" : mon nom, "updated" : date "AAAA-MM-JJ", "game" : "{BUILD}" (à recopier tel quel, c’est ma version du jeu), "edition" : 1 (augmenter de 1 pour une version révisée du même guide)
- "talents" : tous les talents utilisés dans le guide :
  {"key": "court", "tree": 1-3, "row": 1-9, "col": 1-4, "max": rangs 1-5, "name": {"en": "official English name", "fr": "nom officiel français"}, "note": {"fr": "pourquoi"}}
  Facultatif, "spell": l’ID de sort du talent dans WoW Forever, seulement si tu en es sûr (Mentor trouve alors le talent dans toutes les langues).
  key : minuscules/chiffres/_, 16 caractères au maximum. tree = arbre depuis la gauche (1-3), row = rangée depuis le haut, col = colonne depuis la gauche. Noms exactement comme dans le jeu (Mentor associe les talents par leur nom) ; indique l’anglais et le nom dans la langue de mon jeu.
- "talentOrder" : liste de keys, entrée 1 = point au niveau 10, entrée 2 = niveau 11, etc., 51 entrées au maximum. Un talent ne peut pas apparaître plus souvent qu’il n’a de rangs.
- "trainer" : une entrée par niveau : {"level": 1-60, "items": [ … ]}, chaque niveau une seule fois.
  Chaque item : {"do": "learn" | "skip" | "optional" | "info", "spells": [ID de sort du rang, …], "note": {"fr": "…"}}
  learn/skip/optional exigent au moins un ID de sort (l’ID de ce rang précis). "info" n’a pas besoin d’ID mais d’une note (p. ex. quête de classe).
- "petAbilities" (chasseurs uniquement, facultatif) : techniques du familier, même structure que "trainer" ; "level" = niveau à partir duquel le familier peut apprendre le rang. IDs de sort des rangs (p. ex. Grondement rang 1 = 2649). Mentor indique lui-même si le rang s’obtient chez le maître des familiers ou en apprivoisant, et quelle bête l’enseigne.
- "macros" : 18 au maximum : {"key": "M01", "level": à partir du niveau, "name": {"fr": "court, 16 caractères max."}, "body": "#showtooltip\n/cast {spell:ID}", "note": {"fr": "à quoi elle sert"}, "replaces": "key d’une macro plus ancienne (facultatif)"}
  Noms de sorts dans les macros UNIQUEMENT sous la forme {spell:ID} ; Mentor insère le nom dans la langue du jeu. 255 caractères au maximum après insertion.
- "tips" : [{"level": 1-60, "text": {"fr": "…"}}]
- "notes" : [{"title": {"fr": "…"}, "text": {"fr": "…"}}]  (conseils généraux)
- "keyItems" (facultatif) : [{"item": ID d’objet, "level": 1-60, "why": {"fr": "…"}}] objets sans lesquels le guide ne fonctionne pas (à partir de ce niveau). Uniquement des ID issus d’une source WoW Forever, jamais devinés. Mentor vérifie les sacs et l’équipement.
- "playstyle" (facultatif, onglet « Style de jeu ») : {"about": {"fr": "comment fonctionne le style de jeu"}, "phases": [{"level": à partir du niveau, "title": {"fr": "…"}, "text": {"fr": "rotation/priorités"}}], "stats": [{"level": à partir du niveau, "order": ["HIT", "STR", …], "note": {"fr": "…"}, "title": {"fr": "rôle, facultatif"}}], "gear": [{"level": à partir du niveau, "title": {"fr": "p. ex. Avant les raids"}, "items": [{"slot": "HEAD", "item": ID d’objet, "alt": [ID], "place": {"fr": "lieu d’obtention"}, "how": "drop", "note": {"fr": "…"}}]}], "sources": ["noms des sites de guides, sans liens"]}. Caractéristiques : STR, AGI, STA, INT, SPI, AP, RAP, SP, SPELLDMG, HEAL, HIT, SPELLHIT, CRIT, SPELLCRIT, HASTE, MP5, DEF, DODGE, PARRY, BLOCK, ARMOR, WEAPONDPS, WEAPONSKILL, FIRERES, NATURERES, FROSTRES, SHADOWRES, ARCANERES. Emplacements : HEAD, NECK, SHOULDER, BACK, CHEST, WRIST, HANDS, WAIST, LEGS, FEET, FINGER, TRINKET, MAINHAND, OFFHAND, TWOHAND, SHIELD, HOLDABLE, RANGED, RELIC (deux anneaux/bijoux = deux entrées). how : drop, quest, craft, vendor, reputation, world, pvp. Uniquement du contenu sourcé et de vrais ID d’objets de Forever ; Mentor montre dans la fenêtre du personnage ce qui est porté.
- "races" (facultatif) sur les items de trainer et petAbilities, les macros, tips et notes : liste des races concernées, p. ex. ["TROLL", "ORC"]. Valeurs permises : HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE. Sans "races", l’entrée vaut pour tous. Utilise-le pour les techniques raciales (p. ex. dans les macros) et les conseils propres à une race ; n’écris pas un guide séparé par race.

IDS DE SORT
N’utilise que des IDs dont tu es sûr pour WoW Forever. Mentor vérifie chaque ID dans le jeu et refuse le guide si un ID n’existe pas. Si tu as un doute sur un ID, mets plutôt un item "info" avec un texte et dis-moi à la fin quels IDs je dois vérifier.

EXEMPLE (abrégé)
!MENTOR1!
{
  "format": "mentor-guide", "version": 1, "id": "hunter-exemple", "class": "HUNTER",
  "title": {"fr": "Exemple chasseur", "en": "Hunter example"}, "author": "Anna", "updated": "2026-12-01", "game": "{BUILD}", "edition": 1,
  "talents": [{"key": "da", "tree": 1, "row": 1, "col": 2, "max": 5, "name": {"en": "Deadly Aspects", "de": "Tödliche Aspekte"}}],
  "talentOrder": ["da", "da"],
  "trainer": [{"level": 4, "items": [{"do": "learn", "spells": [13163]}, {"do": "info", "note": {"fr": "Accepter la première quête de classe."}}]}],
  "macros": [{"key": "M01", "level": 1, "name": {"en": "Auto Shot", "fr": "Tir auto"}, "body": "#showtooltip\n/cast !{spell:75}"}],
  "tips": [{"level": 5, "text": {"fr": "D’abord les ennemis, ensuite les quêtes."}}],
  "notes": []
}]]

local ES = [[Me ayudas a crear una guía de subida de nivel para el addon de WoW «Mentor Forever». El juego es World of Warcraft: Forever (parche {GAME}), ni Retail ni Classic Era. Forever tiene sus propios talentos, rangos y niveles de aprendizaje; no te fíes de lo que sabes de Classic si tienes dudas.
Háblame en español. Escribe todos los textos de la guía en el idioma o idiomas que yo elija, con los términos oficiales del juego en ese idioma.

PASOS
1. Pregúntame primero, una cosa cada vez: clase, estilo de juego/especialización, raza y facción, si subo de nivel solo o en grupo, qué me importa (p. ej. ahorrar oro, subir rápido, mazmorras) y en qué idiomas deben estar los textos (de, en, fr, es, pt, ru).
2. Después propónme la guía en viñetas (orden de talentos, niveles importantes del instructor, macros) y espera mi visto bueno.
3. Luego muestra SOLO el texto de importación, en un único bloque de código, sin nada antes ni después.

TEXTO DE IMPORTACIÓN
Primera línea exactamente: !MENTOR1!
Después un único objeto JSON (JSON válido: comillas dobles, sin comentarios, sin coma final, saltos de línea dentro de los textos como \n).

CAMPOS
- "format": "mentor-guide", "version": 1
- "id": letras minúsculas, cifras y guiones, p. ej. "mage-frost-anna"
- "class": WARRIOR, PALADIN, HUNTER, ROGUE, PRIEST, SHAMAN, MAGE, WARLOCK o DRUID
- "title": {"es": "…", "en": "…"}  (cada texto es un objeto así con códigos de idioma; al menos un idioma)
- "author": mi nombre, "updated": fecha "AAAA-MM-DD", "game": "{BUILD}" (cópialo tal cual, es mi versión del juego), "edition": 1 (súmale 1 en una edición revisada de la misma guía)
- "talents": todos los talentos que aparecen en la guía:
  {"key": "corto", "tree": 1-3, "row": 1-9, "col": 1-4, "max": rangos 1-5, "name": {"en": "official English name", "es": "nombre oficial en español"}, "note": {"es": "por qué"}}
  Opcional, "spell": el ID de hechizo del talento en WoW Forever, solo si lo sabes con seguridad (así Mentor encuentra el talento en cualquier idioma).
  key: minúsculas/cifras/_, como máximo 16 caracteres. tree = árbol desde la izquierda (1-3), row = fila desde arriba, col = columna desde la izquierda. Nombres exactamente como en el juego (Mentor asocia los talentos por el nombre); incluye el inglés y el nombre en el idioma de mi juego.
- "talentOrder": lista de keys, entrada 1 = punto en el nivel 10, entrada 2 = nivel 11, etc., como máximo 51 entradas. Un talento no puede aparecer más veces de las que tiene rangos.
- "trainer": una entrada por nivel: {"level": 1-60, "items": [ … ]}, cada nivel solo una vez.
  Cada item: {"do": "learn" | "skip" | "optional" | "info", "spells": [ID de hechizo del rango, …], "note": {"es": "…"}}
  learn/skip/optional necesitan al menos un ID de hechizo (el ID de ese rango concreto). "info" no necesita IDs, pero sí una nota (p. ej. misión de clase).
- "petAbilities" (solo cazadores, opcional): habilidades de la mascota con la misma estructura que "trainer"; "level" = nivel a partir del cual la mascota puede aprender el rango. IDs de hechizo de los rangos (p. ej. Gruñido rango 1 = 2649). Mentor muestra por sí mismo si el rango se obtiene del instructor de mascotas o domesticando, y qué bestia lo enseña.
- "macros": como máximo 18: {"key": "M01", "level": desde el nivel, "name": {"es": "corto, máx. 16 caracteres"}, "body": "#showtooltip\n/cast {spell:ID}", "note": {"es": "para qué sirve"}, "replaces": "key de una macro anterior (opcional)"}
  Nombres de hechizos en las macros SOLO como {spell:ID}; Mentor inserta el nombre en el idioma del juego. Como máximo 255 caracteres tras la inserción.
- "tips": [{"level": 1-60, "text": {"es": "…"}}]
- "notes": [{"title": {"es": "…"}, "text": {"es": "…"}}]  (consejos generales)
- "keyItems" (opcional): [{"item": ID de objeto, "level": 1-60, "why": {"es": "…"}}] objetos sin los que la guía no funciona (desde ese nivel). Solo ID de una fuente de WoW Forever, nunca inventados. Mentor revisa las bolsas y el equipo.
- "playstyle" (opcional, pestaña «Estilo»): {"about": {"es": "cómo funciona el estilo de juego"}, "phases": [{"level": desde el nivel, "title": {"es": "…"}, "text": {"es": "rotación/prioridades"}}], "stats": [{"level": desde el nivel, "order": ["HIT", "STR", …], "note": {"es": "…"}, "title": {"es": "rol, opcional"}}], "gear": [{"level": desde el nivel, "title": {"es": "p. ej. Antes de bandas"}, "items": [{"slot": "HEAD", "item": ID de objeto, "alt": [ID], "place": {"es": "dónde se consigue"}, "how": "drop", "note": {"es": "…"}}]}], "sources": ["nombres de las webs de guías, sin enlaces"]}. Atributos: STR, AGI, STA, INT, SPI, AP, RAP, SP, SPELLDMG, HEAL, HIT, SPELLHIT, CRIT, SPELLCRIT, HASTE, MP5, DEF, DODGE, PARRY, BLOCK, ARMOR, WEAPONDPS, WEAPONSKILL, FIRERES, NATURERES, FROSTRES, SHADOWRES, ARCANERES. Ranuras: HEAD, NECK, SHOULDER, BACK, CHEST, WRIST, HANDS, WAIST, LEGS, FEET, FINGER, TRINKET, MAINHAND, OFFHAND, TWOHAND, SHIELD, HOLDABLE, RANGED, RELIC (dos anillos/abalorios = dos entradas). how: drop, quest, craft, vendor, reputation, world, pvp. Solo contenido con fuentes e ID de objetos reales de Forever; Mentor muestra en la ventana de personaje lo que llevas puesto.
- "races" (opcional) en los items de trainer y petAbilities, macros, tips y notes: lista de razas a las que se aplica, p. ej. ["TROLL", "ORC"]. Valores permitidos: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE. Sin "races", la entrada vale para todos. Úsalo para habilidades raciales (p. ej. en macros) y consejos propios de una raza; no escribas una guía aparte para cada raza.

IDS DE HECHIZO
Usa solo IDs de los que estés seguro para WoW Forever. Mentor comprueba cada ID en el juego y rechaza la guía si un ID no existe. Si dudas de un ID, pon en su lugar un item "info" con texto y dime al final qué IDs debo comprobar.

EJEMPLO (abreviado)
!MENTOR1!
{
  "format": "mentor-guide", "version": 1, "id": "hunter-ejemplo", "class": "HUNTER",
  "title": {"es": "Ejemplo de cazador", "en": "Hunter example"}, "author": "Anna", "updated": "2026-12-01", "game": "{BUILD}", "edition": 1,
  "talents": [{"key": "da", "tree": 1, "row": 1, "col": 2, "max": 5, "name": {"en": "Deadly Aspects", "de": "Tödliche Aspekte"}}],
  "talentOrder": ["da", "da"],
  "trainer": [{"level": 4, "items": [{"do": "learn", "spells": [13163]}, {"do": "info", "note": {"es": "Acepta la primera misión de clase."}}]}],
  "macros": [{"key": "M01", "level": 1, "name": {"en": "Auto Shot", "es": "Disparo auto"}, "body": "#showtooltip\n/cast !{spell:75}"}],
  "tips": [{"level": 5, "text": {"es": "Primero los enemigos, luego las misiones."}}],
  "notes": []
}]]

local PT = [[Você vai me ajudar a criar um guia de evolução de nível para o addon de WoW "Mentor Forever". O jogo é World of Warcraft: Forever (patch {GAME}), nem Retail nem Classic Era. Forever tem talentos, graus e níveis de treinamento próprios; não confie no que sabe do Classic quando tiver dúvida.
Fale comigo em português. Escreva todos os textos do guia no idioma ou idiomas que eu escolher, com os termos oficiais do jogo nesse idioma.

ETAPAS
1. Primeiro me pergunte, uma coisa de cada vez: classe, estilo de jogo/especialização, raça e facção, se evoluo sozinho ou em grupo, o que é importante para mim (p. ex. economizar ouro, evoluir rápido, masmorras) e em quais idiomas os textos devem estar (de, en, fr, es, pt, ru).
2. Depois me proponha o guia em tópicos (ordem dos talentos, níveis importantes no instrutor, macros) e espere meu OK.
3. Em seguida mostre SOMENTE o texto de importação, em um único bloco de código, sem nada antes ou depois.

TEXTO DE IMPORTAÇÃO
Primeira linha exatamente: !MENTOR1!
Depois um único objeto JSON (JSON válido: aspas duplas, sem comentários, sem vírgula no final, quebras de linha nos textos como \n).

CAMPOS
- "format": "mentor-guide", "version": 1
- "id": letras minúsculas, números e hifens, p. ex. "mage-frost-anna"
- "class": WARRIOR, PALADIN, HUNTER, ROGUE, PRIEST, SHAMAN, MAGE, WARLOCK ou DRUID
- "title": {"pt": "…", "en": "…"}  (cada texto é um objeto assim com códigos de idioma; pelo menos um idioma)
- "author": meu nome, "updated": data "AAAA-MM-DD", "game": "{BUILD}" (copie exatamente, é a minha versão do jogo), "edition": 1 (aumente em 1 numa edição revisada do mesmo guia)
- "talents": todos os talentos usados no guia:
  {"key": "curto", "tree": 1-3, "row": 1-9, "col": 1-4, "max": graus 1-5, "name": {"en": "official English name", "pt": "nome oficial em português"}, "note": {"pt": "por quê"}}
  Opcional, "spell": o ID de feitiço do talento no WoW Forever, só se você tiver certeza (assim o Mentor encontra o talento em qualquer idioma).
  key: minúsculas/números/_, no máximo 16 caracteres. tree = árvore a partir da esquerda (1-3), row = linha a partir de cima, col = coluna a partir da esquerda. Nomes exatamente como no jogo (o Mentor associa os talentos pelo nome); inclua o inglês e o nome no idioma do meu jogo.
- "talentOrder": lista de keys, item 1 = ponto no nível 10, item 2 = nível 11 e assim por diante, no máximo 51 itens. Um talento não pode aparecer mais vezes do que tem graus.
- "trainer": uma entrada por nível: {"level": 1-60, "items": [ … ]}, cada nível só uma vez.
  Cada item: {"do": "learn" | "skip" | "optional" | "info", "spells": [ID de feitiço do grau, …], "note": {"pt": "…"}}
  learn/skip/optional precisam de pelo menos um ID de feitiço (o ID daquele grau exato). "info" não precisa de IDs, mas de uma nota (p. ex. missão de classe).
- "petAbilities" (só caçadores, opcional): habilidades do ajudante na mesma estrutura de "trainer"; "level" = nível a partir do qual o ajudante pode aprender o grau. IDs de feitiço dos graus (p. ex. Rosnado grau 1 = 2649). O próprio Mentor mostra se o grau vem do instrutor de ajudantes ou da domesticação, e qual fera o ensina.
- "macros": no máximo 18: {"key": "M01", "level": a partir do nível, "name": {"pt": "curto, máx. 16 caracteres"}, "body": "#showtooltip\n/cast {spell:ID}", "note": {"pt": "para que serve"}, "replaces": "key de uma macro mais antiga (opcional)"}
  Nomes de feitiços nas macros SOMENTE como {spell:ID}; o Mentor insere o nome no idioma do jogo. No máximo 255 caracteres depois da inserção.
- "tips": [{"level": 1-60, "text": {"pt": "…"}}]
- "notes": [{"title": {"pt": "…"}, "text": {"pt": "…"}}]  (dicas gerais)
- "keyItems" (opcional): [{"item": ID do item, "level": 1-60, "why": {"pt": "…"}}] itens sem os quais o guia não funciona (a partir desse nível). Só IDs de uma fonte de WoW Forever, nunca inventados. O Mentor verifica as bolsas e o equipamento.
- "playstyle" (opcional, aba “Estilo”): {"about": {"pt": "como o estilo de jogo funciona"}, "phases": [{"level": a partir do nível, "title": {"pt": "…"}, "text": {"pt": "rotação/prioridades"}}], "stats": [{"level": a partir do nível, "order": ["HIT", "STR", …], "note": {"pt": "…"}, "title": {"pt": "papel, opcional"}}], "gear": [{"level": a partir do nível, "title": {"pt": "ex.: Antes das raides"}, "items": [{"slot": "HEAD", "item": ID do item, "alt": [IDs], "place": {"pt": "onde se obtém"}, "how": "drop", "note": {"pt": "…"}}]}], "sources": ["nomes dos sites de guias, sem links"]}. Atributos: STR, AGI, STA, INT, SPI, AP, RAP, SP, SPELLDMG, HEAL, HIT, SPELLHIT, CRIT, SPELLCRIT, HASTE, MP5, DEF, DODGE, PARRY, BLOCK, ARMOR, WEAPONDPS, WEAPONSKILL, FIRERES, NATURERES, FROSTRES, SHADOWRES, ARCANERES. Espaços: HEAD, NECK, SHOULDER, BACK, CHEST, WRIST, HANDS, WAIST, LEGS, FEET, FINGER, TRINKET, MAINHAND, OFFHAND, TWOHAND, SHIELD, HOLDABLE, RANGED, RELIC (dois anéis/berloques = duas entradas). how: drop, quest, craft, vendor, reputation, world, pvp. Só conteúdo com fontes e IDs reais de itens do Forever; o Mentor mostra na janela do personagem o que está equipado.
- "races" (opcional) nos itens de trainer e petAbilities, macros, tips e notes: lista das raças às quais o item se aplica, p. ex. ["TROLL", "ORC"]. Valores permitidos: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE. Sem "races", o item vale para todos. Use para habilidades raciais (p. ex. em macros) e dicas de uma raça; não escreva um guia separado para cada raça.

IDS DE FEITIÇO
Use somente IDs dos quais você tenha certeza para o WoW Forever. O Mentor verifica cada ID no jogo e recusa o guia se um ID não existir. Se tiver dúvida sobre um ID, use em vez disso um item "info" com texto e me diga no final quais IDs devo verificar.

EXEMPLO (resumido)
!MENTOR1!
{
  "format": "mentor-guide", "version": 1, "id": "hunter-exemplo", "class": "HUNTER",
  "title": {"pt": "Exemplo de caçador", "en": "Hunter example"}, "author": "Anna", "updated": "2026-12-01", "game": "{BUILD}", "edition": 1,
  "talents": [{"key": "da", "tree": 1, "row": 1, "col": 2, "max": 5, "name": {"en": "Deadly Aspects", "de": "Tödliche Aspekte"}}],
  "talentOrder": ["da", "da"],
  "trainer": [{"level": 4, "items": [{"do": "learn", "spells": [13163]}, {"do": "info", "note": {"pt": "Aceite a primeira missão de classe."}}]}],
  "macros": [{"key": "M01", "level": 1, "name": {"en": "Auto Shot", "pt": "Tiro automático"}, "body": "#showtooltip\n/cast !{spell:75}"}],
  "tips": [{"level": 5, "text": {"pt": "Primeiro os inimigos, depois as missões."}}],
  "notes": []
}]]

local RU = [[Помоги мне составить руководство по прокачке для аддона WoW «Mentor Forever». Игра — World of Warcraft: Forever (патч {GAME}), не Retail и не Classic Era. В Forever свои таланты, ранги и уровни обучения; если сомневаешься, не полагайся на знания о Classic.
Говори со мной по-русски. Пиши все тексты руководства на выбранном мной языке или языках, используя официальные игровые термины этого языка.

ПОРЯДОК
1. Сначала спроси меня, по одному вопросу за раз: класс, стиль игры/специализация, раса и фракция, качаюсь ли я один или в группе, что для меня важно (например, экономить золото, быстро качаться, подземелья) и на каких языках должны быть тексты (de, en, fr, es, pt, ru).
2. Затем предложи руководство списком (порядок талантов, важные уровни у учителя, макросы) и дождись моего согласия.
3. После этого выведи ТОЛЬКО текст для импорта, одним блоком кода, без текста до или после.

ТЕКСТ ДЛЯ ИМПОРТА
Первая строка ровно: !MENTOR1!
Затем один объект JSON (корректный JSON: двойные кавычки, без комментариев, без запятой в конце, переносы строк в текстах как \n).

ПОЛЯ
- "format": "mentor-guide", "version": 1
- "id": строчные латинские буквы, цифры и дефисы, например "mage-frost-anna"
- "class": WARRIOR, PALADIN, HUNTER, ROGUE, PRIEST, SHAMAN, MAGE, WARLOCK или DRUID
- "title": {"ru": "…", "en": "…"}  (каждый текст — такой объект с кодами языков; минимум один язык)
- "author": мое имя, "updated": дата "ГГГГ-ММ-ДД", "game": "{BUILD}" (скопируйте как есть, это моя версия игры), "edition": 1 (увеличьте на 1 для исправленной версии того же руководства)
- "talents": все таланты, которые встречаются в руководстве:
  {"key": "кратко", "tree": 1-3, "row": 1-9, "col": 1-4, "max": ранги 1-5, "name": {"en": "official English name", "ru": "официальное русское название"}, "note": {"ru": "зачем"}}
  Необязательное "spell": ID заклинания таланта в WoW Forever, только если ты точно его знаешь (тогда Mentor найдет талант на любом языке).
  key: строчные латинские буквы/цифры/_, не более 16 символов. tree = дерево слева (1-3), row = ряд сверху, col = столбец слева. Названия точно как в игре (Mentor сопоставляет таланты по названию); укажи английское название и название на языке моей игры.
- "talentOrder": список keys, элемент 1 = очко на 10-м уровне, элемент 2 = 11-й уровень и т. д., не более 51 элемента. Талант не может встречаться чаще, чем у него рангов.
- "trainer": по одной записи на уровень: {"level": 1-60, "items": [ … ]}, каждый уровень только один раз.
  Каждый item: {"do": "learn" | "skip" | "optional" | "info", "spells": [ID заклинания ранга, …], "note": {"ru": "…"}}
  learn/skip/optional требуют хотя бы один ID заклинания (ID именно этого ранга). "info" не требует ID, но требует заметку (например, классовое задание).
- "petAbilities" (только для охотников, необязательно): способности питомца в том же виде, что и "trainer"; "level" = уровень, с которого питомец может выучить ранг. ID заклинаний рангов (например, Рык ранг 1 = 2649). Mentor сам показывает, дает ли ранг учитель питомцев или приручение, и какой зверь ему учит.
- "macros": не более 18: {"key": "M01", "level": с уровня, "name": {"ru": "кратко, не более 16 символов"}, "body": "#showtooltip\n/cast {spell:ID}", "note": {"ru": "для чего"}, "replaces": "key более старого макроса (необязательно)"}
  Названия заклинаний в макросах ТОЛЬКО как {spell:ID}; Mentor подставит название на языке игры. Не более 255 символов после подстановки.
- "tips": [{"level": 1-60, "text": {"ru": "…"}}]
- "notes": [{"title": {"ru": "…"}, "text": {"ru": "…"}}]  (общие советы)
- "keyItems" (необязательно): [{"item": ID предмета, "level": 1-60, "why": {"ru": "…"}}] предметы, без которых руководство не работает (с этого уровня). Только ID из источника по WoW Forever, никаких догадок. Mentor проверяет сумки и экипировку.
- "playstyle" (необязательно, вкладка «Стиль игры»): {"about": {"ru": "как устроен стиль игры"}, "phases": [{"level": с уровня, "title": {"ru": "…"}, "text": {"ru": "ротация/приоритеты"}}], "stats": [{"level": с уровня, "order": ["HIT", "STR", …], "note": {"ru": "…"}, "title": {"ru": "роль, необязательно"}}], "gear": [{"level": с уровня, "title": {"ru": "напр. До рейдов"}, "items": [{"slot": "HEAD", "item": ID предмета, "alt": [ID], "place": {"ru": "где добыть"}, "how": "drop", "note": {"ru": "…"}}]}], "sources": ["названия сайтов с руководствами, без ссылок"]}. Характеристики: STR, AGI, STA, INT, SPI, AP, RAP, SP, SPELLDMG, HEAL, HIT, SPELLHIT, CRIT, SPELLCRIT, HASTE, MP5, DEF, DODGE, PARRY, BLOCK, ARMOR, WEAPONDPS, WEAPONSKILL, FIRERES, NATURERES, FROSTRES, SHADOWRES, ARCANERES. Ячейки: HEAD, NECK, SHOULDER, BACK, CHEST, WRIST, HANDS, WAIST, LEGS, FEET, FINGER, TRINKET, MAINHAND, OFFHAND, TWOHAND, SHIELD, HOLDABLE, RANGED, RELIC (два кольца/аксессуара = две записи). how: drop, quest, craft, vendor, reputation, world, pvp. Только подтвержденное и настоящие ID предметов Forever; Mentor показывает в окне персонажа, что надето.
- "races" (необязательно) у элементов trainer и petAbilities, macros, tips и notes: список рас, к которым относится запись, например ["TROLL", "ORC"]. Допустимо: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE. Без "races" запись действует для всех. Используй это для расовых способностей (например, в макросах) и советов для конкретной расы; не пиши отдельное руководство для каждой расы.

ID ЗАКЛИНАНИЙ
Используй только ID, в которых ты уверен для WoW Forever. Mentor проверяет каждый ID в игре и отклоняет руководство, если ID не существует. Если сомневаешься в ID, используй вместо него item "info" с текстом и в конце скажи, какие ID мне нужно проверить.

ПРИМЕР (сокращенно)
!MENTOR1!
{
  "format": "mentor-guide", "version": 1, "id": "hunter-primer", "class": "HUNTER",
  "title": {"ru": "Пример охотника", "en": "Hunter example"}, "author": "Anna", "updated": "2026-12-01", "game": "{BUILD}", "edition": 1,
  "talents": [{"key": "da", "tree": 1, "row": 1, "col": 2, "max": 5, "name": {"en": "Deadly Aspects", "de": "Tödliche Aspekte"}}],
  "talentOrder": ["da", "da"],
  "trainer": [{"level": 4, "items": [{"do": "learn", "spells": [13163]}, {"do": "info", "note": {"ru": "Возьмите первое классовое задание."}}]}],
  "macros": [{"key": "M01", "level": 1, "name": {"en": "Auto Shot", "ru": "Автовыстрел"}, "body": "#showtooltip\n/cast !{spell:75}"}],
  "tips": [{"level": 5, "text": {"ru": "Сначала враги, потом задания."}}],
  "notes": []
}]]

local BY_CODE = { de = DE, en = EN, fr = FR, es = ES, pt = PT, ru = RU }

-- The game version comes from the client, so the prompt never goes stale after a Forever patch (rule W2).
function Prompt.GameVersion()
  local version = GetBuildInfo and GetBuildInfo()
  return type(version) == "string" and version ~= "" and version or "?"
end

-- Patch and build, e.g. "1.60.1.71139", for the "game" field of the guide (Guides.ClientGame).
function Prompt.GameBuild()
  local build = ns.Guides and ns.Guides.ClientGame and ns.Guides.ClientGame()
  return build or Prompt.GameVersion()
end

function Prompt.Text(code)
  code = code or ns.Util.LanguageCode()
  local version, build = Prompt.GameVersion(), Prompt.GameBuild()
  return ((BY_CODE[code] or EN):gsub("{GAME}", function() return version end)
    :gsub("{BUILD}", function() return build end))
end

-- For tests: all language codes that have their own prompt.
function Prompt.Codes()
  local out = {}
  for k in pairs(BY_CODE) do out[#out + 1] = k end
  table.sort(out)
  return out
end
