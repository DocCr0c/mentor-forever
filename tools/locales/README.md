# Sprachen von Mentor Forever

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
- **Nicht belegbar** heißt `check=[...]` und steht als „zu prüfen“ in der Sprachdatei. Bitte im Spiel ablesen und eintragen.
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

---

## For translators (English)

All UI texts live in `tools/locales/texts.py`, one entry per key with all seven languages. Please do not edit the generated `addon/MentorForever/Locales/*.lua` files.

- Use the terms your game client uses, not a literal translation. Official terms come from Blizzard's GlobalStrings of the WoW Forever client (`tools/locales/globalstrings.json`); `gs=` copies one verbatim, `uses=` lists the terms a sentence relies on.
- Mark anything you cannot verify with `check=[...]`; it shows up as "zu prüfen" (to be checked).
- Never copy translations from other addons.
- Keep `%s`/`%d` placeholders in the same order as German, and never use a single `|`.
- Run `python3 tools/locales/build_locales.py` and `python3 tests/test_locales.py` (needs `pip install lupa`) before opening a pull request.

Adding a new language: add its code to `LANGS` in `texts.py`, `NAMES` in `Locales.lua` and the file to `MentorForever.toc`, give every entry a text for it, then fetch, build and test as above.
