# Contributing to Mentor Forever

Thanks for wanting to help! Mentor Forever is a guide addon for **World of Warcraft: Forever** (patch 1.60.1, interface 16001). Ideas, bug reports and pull requests are welcome.

*Deutsche Fassung weiter unten.*

## Ideas and bugs

- **Idea:** open an issue with the "Idea" template. Describe what you want to achieve in the game, not only the solution.
- **Your own guides:** everything a complete guide has to cover is in the [guide checklist](docs/writing-guides.md#english). A guide for another class is welcome as a pull request. The built-in class guides are generated: edit `tools/guides/classes/<class>.py`, not Guide.lua (see [`tools/guides/README.md`](tools/guides/README.md)).
- **Bug:** open an issue with the "Bug" template. The most helpful things are the info block from `/mentor feedback`, the output of `/mentor debug` and what you did before. No GitHub account? Use the form linked in `/mentor feedback`. Please copy Lua errors in full (e.g. with BugSack).

## Pull requests

1. Fork the repository and work on a branch of your own.
2. Read the [coding guidelines](docs/coding-guidelines.md#english) and follow the layout in [`docs/mentor/schnittstellen.md`](docs/mentor/schnittstellen.md): core in `addon/MentorForever`, texts in `Locales/`, graphics in `Media/`, class guides as separate modules.
3. Check outside the game: `pip install -r tests/requirements.txt`, then `python3 tests/run.py`. It runs every test, including the coding-guideline checks and Ruff. All checks must pass.
4. Test in the game if you can, and write in the PR what you tested.
5. Describe the PR with the template: fill in every section, English first, then German. Check the description before you send it: `python3 tests/test_pr.py --text description.md`. It also rejects real names in the "Requested by" line, private e-mail addresses and internal content.

### Rules

All rules for code, texts, data, tests and versions are in the [coding guidelines](docs/coding-guidelines.md#english). They are fixed but alive: if you learn something while working, propose a new rule in your pull request under "Rule proposals". The most important ones in short:

- **No game names hard-coded.** Spells, talents, items and classes come from the game by their ID.
- **Texts only through `ns.L`**, maintained in `tools/locales/texts.py` in all seven languages.
- **Invent nothing.** Values without a source are left out; what only one source names is attributed to it.
- **Respect combat** and only add to Blizzard frames (no taint).
- **No third-party content without a compatible license**, always credited in `LICENSE.txt`.
- **Only what players and contributors need.** No test plans, screenshot lists, internal upload notes, personal paths or settings files in the repository. `tests/test_public.py` checks this (also part of `tests/run.py`) and can check a PR description before you send it: `python3 tests/test_public.py --text description.md`.

### Changelog and releases

- Note every change players notice in `addon/MentorForever/CHANGELOG.md` under `## [Unreleased]`, in the Keep a Changelog groups, English first, then German (rule K3).
- Releases come only from version tags set by the maintainer (rule V6). The release checklist and how the GitHub Action uploads to GitHub and CurseForge: [release/README.md](release/README.md).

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
2. Lies die [Code-Regeln](docs/coding-guidelines.md#deutsch) und halte dich an den Aufbau in [`docs/mentor/schnittstellen.md`](docs/mentor/schnittstellen.md): Kern in `addon/MentorForever`, Texte in `Locales/`, Grafiken in `Media/`, Klassen-Guides als eigene Module.
3. Prüfe außerhalb des Spiels: `pip install -r tests/requirements.txt`, dann `python3 tests/run.py`. Das startet alle Tests, auch die Prüfung der Code-Regeln und Ruff. Alle Prüfungen müssen bestehen.
4. Teste im Spiel, wenn möglich, und schreib in den PR, was du getestet hast.
5. Beschreibe den PR mit der Vorlage: jeden Abschnitt ausfüllen, zuerst Englisch, dann Deutsch. Prüfe die Beschreibung vor dem Absenden: `python3 tests/test_pr.py --text beschreibung.md`. Sie lehnt auch Klarnamen in der Zeile „Requested by“, private E-Mail-Adressen und interne Inhalte ab.

### Regeln

Alle Regeln für Code, Texte, Daten, Tests und Versionen stehen in den [Code-Regeln](docs/coding-guidelines.md#deutsch). Sie sind fest, aber lebendig: Wenn du bei der Arbeit etwas lernst, schlag in deinem Pull Request unter „Rule proposals“ eine neue Regel vor. Die wichtigsten kurz:

- **Keine Spielnamen fest im Code.** Zauber, Talente, Gegenstände und Klassen kommen per ID aus dem Spiel.
- **Texte nur über `ns.L`**, gepflegt in `tools/locales/texts.py` in allen sieben Sprachen.
- **Nichts erfinden.** Werte ohne Quelle fehlen; was nur eine Quelle nennt, wird ihr zugeschrieben.
- **Kampf respektieren** und Blizzard-Fenster nur ergänzen (kein Taint).
- **Keine fremden Inhalte ohne passende Lizenz**, immer mit Quellenangabe in `LICENSE.txt`.
- **Nur, was Spieler und Mitwirkende brauchen.** Keine Testpläne, Listen für Screenshots, internen Upload-Notizen, persönlichen Pfade oder Einstellungsdateien im Repository. Das prüft `tests/test_public.py` (auch Teil von `tests/run.py`), auf Wunsch auch eine PR-Beschreibung vor dem Absenden: `python3 tests/test_public.py --text beschreibung.md`.

### Changelog und Releases

- Jede Änderung, die Spieler bemerken, kommt in `addon/MentorForever/CHANGELOG.md` unter `## [Unreleased]`, in den Gruppen von „Keep a Changelog“, erst Englisch, dann Deutsch (Regel K3).
- Releases entstehen nur aus Versions-Tags, die der Maintainer setzt (Regel V6). Die Release-Checkliste und wie die GitHub Action zu GitHub und CurseForge hochlädt: [release/README.md](release/README.md).

### Lizenz

Mit deinem Pull Request stimmst du zu, dass dein Beitrag unter der **GNU General Public License v3** steht, wie der Rest des Addons.
