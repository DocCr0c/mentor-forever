# Mentor Forever languages

*Deutsche Fassung weiter unten: [Deutsch](#deutsch).*

Mentor Forever shows its interface in seven languages: English (enUS), German (deDE), French (frFR), Spanish for Spain (esES), Spanish for Latin America (esMX), Brazilian Portuguese (ptBR) and Russian (ruRU).

## How it fits together

| File | Purpose |
|---|---|
| `tools/locales/texts.py` | **The only place for texts.** Every key with all seven languages, source and notes. |
| `tools/locales/globalstrings.json` | Extract from Blizzard's GlobalStrings of the Forever client: only the game terms we use, in all languages. |
| `tools/locales/fetch_globalstrings.py` | Fetches this extract again (after a Forever patch). |
| `tools/locales/build_locales.py` | Generates `addon/MentorForever/Locales/<language>.lua` from it. |
| `addon/MentorForever/Locales/Locales.lua` | In-game mechanics: language choice, switching, fallback. |
| `tests/test_locales.py` | Checks keys, placeholders, game terms and fallback outside the game. |

The `.lua` files per language are generated; do not edit them by hand.

## Rules

- **Do not translate literally.** Every language uses the terms its own client uses. Example: "Raid" is "Schlachtzug" in the German client, the trainer is "Instructor" in the Spanish one, the spellbook "Hechizos".
- **Source of the game terms** is Blizzard's GlobalStrings from WoW Forever (build in `texts.py`), fetched via wago.tools. `gs="KEY"` copies the text verbatim, `uses=[...]` lists the terms a sentence of our own relies on.
- **Anything you cannot verify** gets `check=[...]` and shows up as the comment "to check" in the language file. Please read it off in the game and fill it in.
- **No game names.** The core reads spells, talents, items, classes and zones from the game by their ID at runtime.
- **No translations from other addons**, not even in part (license).
- Placeholders `%s` and `%d` in the same order as in German, and never a single `|`.
- Address the player as the client does: German "du" (the guide's style), French "vous", Spanish "tú", Portuguese "você", Russian "вы".

## Fallback

Active language, then English (except for German), then German, then the core's German default texts (`ns.LDefaults`), finally the key itself. So in the German client everything falls back silently to German, in all others to English. If someone picks a language we do not have (e.g. Italian), Mentor shows English.

## Changing a text or adding a key

1. Change or add the entry in `tools/locales/texts.py` (all seven languages).
2. If a new game term is needed: `python3 tools/locales/fetch_globalstrings.py` (needs internet).
3. `python3 tools/locales/build_locales.py`
4. `pip install lupa` (once), then `python3 tests/test_locales.py`

Same on Mac (Terminal) and Windows (PowerShell); on Windows the command may be `python` instead of `python3`, depending on the installation.

New core keys first appear only in German in `addon/MentorForever/Core/LocaleDefaults.lua` and are then added here with all languages.

Adding a new language: add its code to `LANGS` in `texts.py`, `NAMES` in `Locales.lua` and the file to `MentorForever.toc`, give every entry a text for it, then fetch, build and test as above.

---

<a id="deutsch"></a>

# Sprachen von Mentor Forever (Deutsch)

Mentor Forever zeigt seine Oberfläche in sieben Sprachen: Deutsch (deDE), Englisch (enUS), Französisch (frFR), Spanisch Spanien (esES), Spanisch Lateinamerika (esMX), Portugiesisch Brasilien (ptBR) und Russisch (ruRU).

## So hängt alles zusammen

| Datei | Zweck |
|---|---|
| `tools/locales/texts.py` | **Der einzige Ort für Texte.** Jeder Schlüssel mit allen sieben Sprachen, Quelle und Hinweisen. |
| `tools/locales/globalstrings.json` | Auszug aus Blizzards GlobalStrings des Forever-Clients: nur die Spielbegriffe, die wir nutzen, in allen Sprachen. |
| `tools/locales/fetch_globalstrings.py` | Holt diesen Auszug neu (nach einem Forever-Patch). |
| `tools/locales/build_locales.py` | Erzeugt daraus `addon/MentorForever/Locales/<Sprache>.lua`. |
| `addon/MentorForever/Locales/Locales.lua` | Mechanik im Spiel: Sprachwahl, Umschalten, Rückfall. |
| `tests/test_locales.py` | Prüft Schlüssel, Platzhalter, Spielbegriffe und Rückfall außerhalb des Spiels. |

Die `.lua`-Dateien je Sprache werden erzeugt und nicht von Hand geändert.

## Regeln

- **Nicht wörtlich übersetzen.** Jede Sprache nutzt die Begriffe, die ihr Client selbst verwendet. Beispiel: „Raid“ heißt im deutschen Client „Schlachtzug“, der Lehrer im spanischen „Instructor“, das Zauberbuch im spanischen „Hechizos“.
- **Quelle der Spielbegriffe** sind Blizzards GlobalStrings aus WoW Forever (Build in `texts.py`), abgerufen über wago.tools. `gs="KEY"` übernimmt den Text 1:1, `uses=[...]` nennt die Begriffe, die ein eigener Satz verwendet.
- **Nicht belegbar** heißt `check=[...]` und steht als Kommentar „to check“ (zu prüfen) in der Sprachdatei. Bitte im Spiel ablesen und eintragen.
- **Keine Spielnamen.** Zauber, Talente, Gegenstände, Klassen und Zonen holt der Kern zur Laufzeit über ihre ID aus dem Spiel.
- **Keine Übersetzungen aus anderen Addons**, auch nicht teilweise (Lizenz).
- Platzhalter `%s` und `%d` in derselben Reihenfolge wie im Deutschen, kein einzelnes `|`.
- Anrede wie im Client: Deutsch „du“ (Stil des Guides), Französisch „vous“, Spanisch „tú“, Portugiesisch „você“, Russisch „вы“.

## Rückfall

Aktive Sprache, dann Englisch (außer bei Deutsch), dann Deutsch, dann die deutschen Standardtexte des Kerns (`ns.LDefaults`), zuletzt der Schlüssel selbst. Im deutschen Client fällt also alles still auf Deutsch zurück, in allen anderen auf Englisch. Stellt jemand eine Sprache ein, die wir nicht haben (z. B. Italienisch), zeigt Mentor Englisch.

## Text ändern oder neuen Schlüssel anlegen

1. In `tools/locales/texts.py` den Eintrag ändern oder neu anlegen (alle sieben Sprachen).
2. Wenn ein neuer Spielbegriff dazukommt: `python3 tools/locales/fetch_globalstrings.py` (braucht Internet).
3. `python3 tools/locales/build_locales.py`
4. `pip install lupa` (einmalig), dann `python3 tests/test_locales.py`

Mac (Terminal) und Windows (PowerShell) gleich; unter Windows heißt der Befehl je nach Installation `python` statt `python3`.

Neue Schlüssel des Kerns stehen zuerst nur auf Deutsch in `addon/MentorForever/Core/LocaleDefaults.lua` und werden dann hier mit allen Sprachen übernommen.

Neue Sprache hinzufügen: Kürzel in `LANGS` in `texts.py` und in `NAMES` in `Locales.lua` eintragen, die Datei in `MentorForever.toc` aufnehmen, jedem Eintrag einen Text in der neuen Sprache geben, dann wie oben holen, bauen und prüfen.
