# Contributing to Mentor Forever

Thanks for wanting to help! Mentor Forever is a guide addon for **World of Warcraft: Forever** (patch 1.60.1, interface 16001). Ideas, bug reports and pull requests are welcome.

*Deutsche Fassung weiter unten.*

## Ideas and bugs

- **Idea:** open an issue with the "Idea" template. Describe what you want to achieve in the game, not only the solution.
- **Your own guides:** everything a complete guide has to cover is in the [guide checklist](docs/writing-guides.md#english). A guide for another class is welcome as a pull request. The built-in class guides are generated: edit `tools/guides/classes/<class>.py`, not Guide.lua (see [`tools/guides/README.md`](tools/guides/README.md)).
- **Bug:** open an issue with the "Bug" template. The most helpful things are the info block from `/mentor feedback`, the output of `/mentor debug` and what you did before. No GitHub account? Use the form linked in `/mentor feedback`. Please copy Lua errors in full (e.g. with BugSack).

## Pull requests

1. Fork the repository and work on a branch of your own.
2. Follow the layout in [`docs/mentor/schnittstellen.md`](docs/mentor/schnittstellen.md): core in `addon/MentorForever`, texts in `Locales/`, graphics in `Media/`, class guides as separate modules.
3. Check outside the game: `pip install lupa`, then `python3 tests/run.py`. All checks must pass.
4. Test in the game if you can, and write in the PR what you tested.
5. Describe in the PR **what** changes and **why**.

### Rules

- **No game names hard-coded.** Mentor reads spells, talents, items and classes by their ID from the game at runtime, so they are right in every language.
- **Texts only through `ns.L`** with a fixed key. New keys get at least an English and a German text.
- **No third-party content without a license.** Code, texts, graphics or data from other addons or websites only if their license is compatible with the GPLv3, and always credited in `LICENSE.txt`.
- **Invent nothing.** Values without a source (e.g. coordinates, spell IDs) are marked "to check".
- **Respect combat.** Nothing that calls protected functions in combat or changes Blizzard frames (taint). Only add to Blizzard frames, e.g. with `hooksecurefunc`.
- **Current game API only.** No global variables except the ones the game requires (prefix `MentorForever`), and no deprecated functions. `tests/run.py` checks both.
- **Only what players and contributors need.** No test plans, screenshot lists, upload or release notes, personal paths or settings files in the repository. `tests/run.py` checks this with `tests/test_public.py`, which can also check a PR description before you send it: `python3 tests/test_public.py --text description.md`.

### License

By submitting a pull request you agree that your contribution is licensed under the **GNU General Public License v3**, like the rest of the addon.

---

# Mitmachen bei Mentor Forever

Danke, dass du helfen willst! Mentor Forever ist ein Guide-Addon für **World of Warcraft: Forever** (Patch 1.60.1, Interface 16001). Ideen, Fehlermeldungen und Pull Requests sind willkommen.


## Ideen und Fehler

- **Idee:** Lege ein Issue mit der Vorlage „Idee“ an. Beschreib, was du im Spiel erreichen willst, nicht nur die Lösung.
- **Eigene Guides:** Alles, was ein vollständiger Guide abdecken muss, steht in der [Checkliste für Guides](docs/writing-guides.md#deutsch). Ein Guide für eine weitere Klasse ist als Pull Request willkommen. Die eingebauten Klassen-Guides werden erzeugt: ändere `tools/guides/classes/<klasse>.py`, nicht die Guide.lua (Anleitung in [`tools/guides/README.md`](tools/guides/README.md)).
- **Fehler:** Lege ein Issue mit der Vorlage „Fehler“ an. Am meisten helfen der Infoblock aus `/mentor feedback`, die Ausgabe von `/mentor debug` und was du vorher getan hast. Ohne GitHub-Konto nimm das Formular, dessen Link `/mentor feedback` zeigt. Lua-Fehler bitte vollständig kopieren (z. B. mit BugSack).

## Pull Requests

1. Forke das Repository und arbeite auf einem eigenen Branch.
2. Halte dich an den Aufbau in [`docs/mentor/schnittstellen.md`](docs/mentor/schnittstellen.md): Kern in `addon/MentorForever`, Texte in `Locales/`, Grafiken in `Media/`, Klassen-Guides als eigene Module.
3. Prüfe außerhalb des Spiels: `pip install lupa`, dann `python3 tests/run.py`. Alle Prüfungen müssen bestehen.
4. Teste im Spiel, wenn möglich, und schreib in den PR, was du getestet hast.
5. Beschreibe im PR, **was** sich ändert und **warum**.

### Regeln

- **Keine Spielnamen fest im Code.** Zauber, Talente, Gegenstände und Klassen holt Mentor zur Laufzeit über ihre ID aus dem Spiel, damit sie in jeder Sprache stimmen.
- **Texte nur über `ns.L`** mit festem Schlüssel. Neue Schlüssel bekommen mindestens einen englischen und einen deutschen Text.
- **Keine fremden Inhalte ohne Lizenz.** Code, Texte, Grafiken oder Daten aus anderen Addons oder Webseiten nur, wenn ihre Lizenz zur GPLv3 passt, und immer mit Quellenangabe in `LICENSE.txt`.
- **Nichts erfinden.** Werte, die nicht belegt sind (z. B. Koordinaten, Zauber-IDs), werden als „zu prüfen“ markiert.
- **Kampf respektieren.** Nichts, was im Kampf geschützte Funktionen aufruft oder Blizzard-Fenster verändert (Taint). Blizzard-Fenster nur ergänzen, z. B. mit `hooksecurefunc`.
- **Nur aktuelle Spiel-API.** Keine globalen Variablen außer denen, die das Spiel verlangt (Präfix `MentorForever`), und keine veralteten Funktionen. `tests/run.py` prüft beides.
- **Nur, was Spieler und Mitwirkende brauchen.** Keine Testpläne, Listen für Screenshots, Upload- oder Veröffentlichungsnotizen, persönlichen Pfade oder Einstellungsdateien im Repository. `tests/run.py` prüft das mit `tests/test_public.py`; das prüft auf Wunsch auch eine PR-Beschreibung vor dem Absenden: `python3 tests/test_public.py --text beschreibung.md`.

### Lizenz

Mit deinem Pull Request stimmst du zu, dass dein Beitrag unter der **GNU General Public License v3** steht, wie der Rest des Addons.
