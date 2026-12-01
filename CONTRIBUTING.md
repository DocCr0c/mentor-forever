# Mitmachen bei Mentor Forever

Danke, dass du helfen willst! Mentor Forever ist ein Guide-Addon für **World of Warcraft: Forever** (Patch 1.60.1, Interface 16001). Ideen, Fehlermeldungen und Pull Requests sind willkommen.

*English below.*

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
- **Texte nur über `ns.L`** mit festem Schlüssel. Neue Schlüssel bekommen mindestens einen deutschen und einen englischen Text.
- **Keine fremden Inhalte ohne Lizenz.** Code, Texte, Grafiken oder Daten aus anderen Addons oder Webseiten nur, wenn ihre Lizenz zur GPLv3 passt, und immer mit Quellenangabe in `LICENSE.txt`.
- **Nichts erfinden.** Werte, die nicht belegt sind (z. B. Koordinaten, Zauber-IDs), werden als „zu prüfen“ markiert.
- **Kampf respektieren.** Nichts, was im Kampf geschützte Funktionen aufruft oder Blizzard-Fenster verändert (Taint). Blizzard-Fenster nur ergänzen, z. B. mit `hooksecurefunc`.

### Lizenz

Mit deinem Pull Request stimmst du zu, dass dein Beitrag unter der **GNU General Public License v3** steht, wie der Rest des Addons.

---

## Contributing (English)

Ideas, bug reports and pull requests are welcome.

- **Ideas and bugs:** open an issue with the "Idee" (idea) or "Fehler" (bug) template. For bugs, include the info block from `/mentor feedback`, the output of `/mentor debug` and the full Lua error. No GitHub account? Use the form linked in `/mentor feedback`.
- **Your own guides:** everything a complete guide has to cover is in the [guide checklist](docs/writing-guides.md). A guide for another class is welcome as a pull request. The built-in class guides are generated: edit `tools/guides/classes/<class>.py`, not Guide.lua (see [`tools/guides/README.md`](tools/guides/README.md)).
- **Pull requests:** fork, work on a branch, follow [`docs/mentor/schnittstellen.md`](docs/mentor/schnittstellen.md), run `python3 tests/run.py` (needs `pip install lupa`), and describe what changes and why.
- **Rules:** no hard-coded game names (read them by ID at runtime), all UI text through `ns.L`, no third-party content unless its license is compatible with GPLv3 and credited, mark unverified values as "to check", and never touch protected functions in combat.
- **License:** by submitting a pull request you agree that your contribution is licensed under the GNU GPL v3, like the rest of the addon.
