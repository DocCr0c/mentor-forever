# Coding guidelines for Mentor Forever

[English](#english) · [Deutsch](#deutsch)

<a id="english"></a>

## English

**As of: 2026-12-02**

These rules apply to every change to Mentor Forever, whoever makes it. They are fixed: each rule applies until it is changed the way described under [How the rules change](#how-the-rules-change). They are also alive: anyone who learns something while working proposes a new rule, and every change is recorded in the [change log](#change-log).

**Check** says how a rule is enforced: **test** means `tests/run.py` checks it, **review** means whoever reviews the pull request checks it.


### How the rules change

1. **Occasion.** You run into something that can happen again: a bug a rule would have prevented, a rule that gets in the way, a new game API.
2. **Proposal.** Write the new or changed rule, with the reason and an example, in your pull request under "Rule proposals". Do not quietly enforce it yourself.
3. **Own pull request.** A rule change is a pull request of its own that changes only this file and the matching test, so it stays visible when which rule came.
4. **Approval.** Rule changes follow V4: proposals from outside the project need the maintainer's approval.
5. **Record.** Update "As of" at the top and add one line to the change log: date, rule ID, change, reason.
6. **Automate.** If a rule can be checked by a program, the same pull request adds a test and the rule gets the check **test**.
7. **Existing code.** If existing code breaks the new rule, a follow-up pull request fixes it. Until then the rule says "known exception: …".

Four principles:

- **IDs are stable.** A rule keeps its ID (e.g. T1) even when its text changes. A removed rule stays as "withdrawn on …", and its ID is never reused, so references in old pull requests stay right.
- **Exceptions are visible.** Whoever deliberately breaks a rule writes a comment with the ID and the reason, e.g. `-- rule F1: long prompt text`. The tests recognise this pattern.
- **Read before you work.** Read these rules before you start, and say in your pull request whether you propose a rule.
- **Review before every minor version** (e.g. 1.1.0) whether a rule is out of date, for example after a Forever patch.

### A · Structure

| ID | Rule | Check |
| --- | --- | --- |
| A1 | One module per file: `local _, ns = ...`, then `local X = {}` and `ns.X = X`. At the top, 1–3 comment lines on what the file does. | test |
| A2 | `Core/` holds the logic, `UI/` the frames. Logic that can be tested without the game lives in pure functions (model: `Advisor.Classify`). | review |
| A3 | The load order is only in the TOC. While loading, a module only uses modules listed before it. | test |
| A4 | Class guides and data are LoadOnDemand modules, loaded only when needed and never in combat. | review |
| A5 | Whoever changes an interface between core and modules changes [`docs/mentor/schnittstellen.md`](mentor/schnittstellen.md) in the same pull request. | review |

### W · One value, one place

| ID | Rule | Check |
| --- | --- | --- |
| W1 | Every rule and every fixed value lives in exactly one place; everything else calls it. Example: what "due" means is `Tasks.IsDue`. | review |
| W2 | Game version and build live only in `tools/guides/gamedata.json` or come from `GetBuildInfo()` at runtime, never hard-coded in texts. | test |
| W3 | The addon version is the same in every TOC, `Core/Init.lua`, `tools/guides/build_guides.py` and the CHANGELOG. | test |
| W4 | Never edit generated files by hand (language files, class guides except the hunter, `PetAbilities.lua`, `Families.lua`). Their header names the generator, and a test checks that they match it. | test |

### N · Names

| ID | Rule | Check |
| --- | --- | --- |
| N1 | Identifiers in English. Modules and public functions in PascalCase (`Tasks.Build`), local names in camelCase, constants in UPPER_SNAKE_CASE. Lua files in PascalCase, Python files in snake_case. | review |
| N2 | Everything global starts with `MentorForever` (tables, frames, mixins, templates). | test |
| N3 | Text keys in UPPER_SNAKE_CASE with the area first (`WINDOW_`, `TRAINER_` …). | test |
| N4 | Guide IDs in lower case with hyphens: built-in guides `<class>-<spec>-standard`, imported guides `<class>-<spec>-<author>`. Renaming an ID needs a migration of the saved choice. | test |

### G · Game API and combat

| ID | Rule | Check |
| --- | --- | --- |
| G1 | Only the current API of WoW Forever (interface 16001), `C_` functions preferred, no deprecated functions. | test |
| G2 | Before using a new API function, check that Forever has it (the game documentation of the Forever client) and name the source in the pull request. | review |
| G3 | Everything `local`. Global names only from the allowed list in `tests/run.py`. | test |
| G4 | Protected actions only out of combat: creating macros, loading modules, buying at a trainer. Otherwise wait for `PLAYER_REGEN_ENABLED`. | review |
| G5 | Only add to Blizzard frames (`hooksecurefunc`, own textures and tooltip lines). Never replace their functions or overwrite their fields (taint). | review |
| G6 | Never evaluate secret values (`issecretvalue`); then Mentor does nothing. | review |
| G7 | Other addons (e.g. TomTom) are optional: check that they are there, otherwise use the game's own means. | review |

### T · Texts and languages

| ID | Rule | Check |
| --- | --- | --- |
| T1 | Every visible text goes through `ns.L` with a key, including error messages. Exception: the diagnostic output of `/mentor debug` and the info block of `/mentor feedback` stay in English, so maintainers can read every report. | test (rough) |
| T2 | Texts are maintained only in `tools/locales/texts.py`, always in all seven languages. Anything unverified gets `check=[...]`. | test |
| T3 | No game names in code or language files: spells, talents, items, classes, zones and NPCs by ID from the game. | review |
| T4 | Official terms from Blizzard's GlobalStrings of the Forever client. Never translate word for word, never take texts from other addons. | review |
| T5 | Placeholders (`%s`, `%d`) in every language as in German, never a single `|`. | test |

### D · Data

| ID | Rule | Check |
| --- | --- | --- |
| D1 | Invent nothing: every value has a source (`src`); anything unverified has `check = true` or "to check". | test |
| D2 | Third-party data, texts and graphics only under a license compatible with the GPLv3 and credited in `LICENSE.txt`. | review |
| D3 | Data is generated by tools in `tools/`. Where there is none, the file header says "maintained by hand". | review |

### S · Players' saved data

| ID | Rule | Check |
| --- | --- | --- |
| S1 | Only `MentorForeverDB` (account) and `MentorForeverCharDB` (character). A new setting means the default when it is `nil`, so old saved data stays valid. | review |
| S2 | Whoever renames or restructures a saved key writes a migration, driven by the saved-data number `schema`. Never lose data silently. | test |
| S3 | What belongs to the player (their own macros, imported guides) is never overwritten or deleted without asking. | review |

### P · Performance

| ID | Rule | Check |
| --- | --- | --- |
| P1 | Events instead of polling. `OnUpdate` only throttled and only while it is needed. | review |
| P2 | Read expensive data (talent tree, spellbook) once per occasion and cache it; drop the cache on the matching event. | review |

### K · Comments and documentation

| ID | Rule | Check |
| --- | --- | --- |
| K1 | Comments in English. They say why something is the way it is, not what the line does. | review |
| K2 | English is the main language of the repository, German the second. Code, comments, commits, pull request titles and answers on GitHub are in English; public documentation, the CHANGELOG, templates and pull request descriptions are in English first, then German. Internal working notes, test plans and names of people do not belong in the repository. | review |
| K3 | Every change players notice goes into the CHANGELOG under "Unreleased" or the new version, English first, from the player's point of view. | review |

### Q · Tests

| ID | Rule | Check |
| --- | --- | --- |
| Q1 | Before every merge all tests pass locally, and the result is in the pull request. GitHub Actions only run the release workflow `.github/workflows/release.yml`: a dry build without upload on pushes to `main`, packaging and upload on version tags (V6). No other workflows. | review |
| Q2 | Changed logic gets a test. A fixed bug gets a test that fails without the fix. | review |
| Q3 | `tests/requirements.txt` lists what the tests need; one command (`python3 tests/run.py`) runs all tests. | test |
| Q4 | Python in `tools/` and `tests/` passes `ruff check` with the settings in the repository. | test |

### F · Form

| ID | Rule | Check |
| --- | --- | --- |
| F1 | Lua indented with 2 spaces, no tabs, no trailing spaces, lines at most 120 characters (except long texts, data tables such as `MentorForever_Data` and guides, and generated files). UTF-8, LF line endings. | test |
| F2 | Python follows PEP 8 with 4 spaces, lines at most 120 characters. | test (Ruff) |

### V · Branches, pull requests and versions

| ID | Rule | Check |
| --- | --- | --- |
| V1 | One pull request, one topic. Rule changes, interfaces and data maintenance come separately. Commits and pull request titles short, in English: what and why. | review |
| V2 | Before merging, merge the current `main` into your branch (merge, not rebase), resolve conflicts without losing anything and run the tests again. | review |
| V3 | Versions follow SemVer: bug fixes 1.0.Z, new features 1.Y.0. Every test package has its own version. | test (via W3) |
| V4 | Pull requests from contributors outside the project are merged only after the maintainer's approval. The project's own pull requests are merged by their author as soon as all tests pass locally (Q1, V2). | review |
| V5 | Every pull request description follows the template [`.github/pull_request_template.md`](../.github/pull_request_template.md): all sections, in the same order, filled in, English first, then German. Before you create the pull request (and before every later edit of its description), check the description with `python3 tests/test_pr.py --text description.md`; maintainers set `MENTOR_PRIVATE_TERMS` to the private terms file. The check rejects a real name instead of the GitHub login in the "Requested by" line, private e-mail addresses (only noreply addresses) and internal content (leak guard of `tests/test_public.py`). A description that fails is not sent. | test |
| V6 | Releases come only from a version tag `vX.Y.Z` on `main`. The tag must match `## Version` in every TOC, and the CHANGELOG has a section `## [X.Y.Z] - YYYY-MM-DD`, from which the release notes for GitHub and CurseForge are cut; `python3 tests/test_release.py --tag vX.Y.Z` checks this (without `--tag` it runs in `tests/run.py`). Only the maintainer sets a tag or approves one in writing. | test |

### Change log

| Date | Rule | Change | Reason |
| --- | --- | --- | --- |
| 2026-12-02 | Q1, V6 | GitHub Actions allowed for the release workflow only; new rule V6 for version tags. | Maintainer's decision: automatic releases on GitHub and CurseForge. The repository is public, so the standard runners cost no Actions minutes. |
| 2026-12-02 | V5 | The description is checked before the pull request is created; `tests/test_pr.py --text` now also rejects real names, private e-mail addresses and internal content. | A real name reached pull request descriptions three times. |
| 2026-12-02 | V4 | The project's own pull requests are merged as soon as all tests pass; only outside pull requests wait for approval. | Maintainer's decision. |
| 2026-12-02 | V5 | New: fixed layout for pull request descriptions, checked by `tests/test_pr.py`. | Every pull request answers the same questions. |
| 2026-12-02 | K2 | English is the main language, German the second, for everything public in the repository. | Maintainer's decision. |
| 2026-12-02 | T1 | Exception for `/mentor debug` and the feedback info block: they stay in English. | Bug reports must be readable for maintainers in every language. |
| 2026-12-02 | F1 | Clarified: data tables and guides count as long texts. Tests for A1, W2, W3, W4, N4, S2, T1, Q3, Q4, F1, F2 added in `tests/test_rules.py` (version 1.0.2). | Data records are one entry per line, like texts. |
| 2026-12-02 | all | First version: rules collected from CONTRIBUTING, the interfaces and the language README, plus the review of 1.0.0. | Fixed rules every contribution can rely on. |

---

<a id="deutsch"></a>

## Deutsch

**Stand: 2026-12-02**

Diese Regeln gelten für jede Änderung an Mentor Forever, egal von wem. Sie sind fest: Jede Regel gilt, bis sie so geändert wird, wie es unter [So ändern sich die Regeln](#so-ändern-sich-die-regeln) steht. Und sie sind lebendig: Wer bei der Arbeit etwas lernt, schlägt eine neue Regel vor, und jede Änderung steht im [Änderungsprotokoll](#änderungsprotokoll).

**Prüfung** sagt, wie eine Regel durchgesetzt wird: **Test** heißt, `tests/run.py` prüft sie, **Durchsicht** heißt, wer den Pull Request durchsieht, prüft sie.


### So ändern sich die Regeln

1. **Anlass.** Du stößt auf etwas, das wieder passieren kann: einen Fehler, den eine Regel verhindert hätte, eine Regel, die im Weg steht, eine neue Spiel-API.
2. **Vorschlag.** Schreib die neue oder geänderte Regel mit Grund und Beispiel in deinen Pull Request unter „Rule proposals“. Setz sie nicht still selbst durch.
3. **Eigener Pull Request.** Eine Regeländerung ist ein eigener Pull Request, der nur diese Datei und den passenden Test ändert. So bleibt sichtbar, wann welche Regel kam.
4. **Freigabe.** Regeländerungen folgen V4: Vorschläge von außerhalb des Projekts brauchen die Freigabe des Maintainers.
5. **Protokoll.** „Stand“ oben aktualisieren und eine Zeile ins Änderungsprotokoll schreiben: Datum, Kennung, Änderung, Grund.
6. **Automatisch prüfen.** Lässt sich eine Regel maschinell prüfen, bringt derselbe Pull Request einen Test mit, und die Regel bekommt die Prüfung **Test**.
7. **Bestand.** Verstößt vorhandener Code gegen die neue Regel, behebt ein Folge-Pull-Request das. Bis dahin steht bei der Regel „bekannte Abweichung: …“.

Vier Grundsätze:

- **Kennungen bleiben.** Eine Regel behält ihre Kennung (etwa T1), auch wenn sich ihr Text ändert. Eine gestrichene Regel bleibt als „aufgehoben am …“ stehen, ihre Kennung wird nie neu vergeben. So stimmen Verweise in alten Pull Requests.
- **Ausnahmen sind sichtbar.** Wer bewusst abweicht, schreibt einen Kommentar mit Kennung und Grund, etwa `-- rule F1: long prompt text`. Die Tests erkennen dieses Muster.
- **Vor der Arbeit lesen.** Lies diese Regeln, bevor du anfängst, und schreib in deinen Pull Request, ob du eine Regel vorschlägst.
- **Vor jeder Nebenversion** (etwa 1.1.0) durchsehen, ob eine Regel veraltet ist, zum Beispiel nach einem Forever-Patch.

### A · Aufbau

| Kennung | Regel | Prüfung |
| --- | --- | --- |
| A1 | Ein Modul je Datei: `local _, ns = ...`, dann `local X = {}` und `ns.X = X`. Oben 1–3 Kommentarzeilen, was die Datei tut. | Test |
| A2 | `Core/` hält die Logik, `UI/` die Fenster. Logik, die ohne Spiel testbar ist, steht in reinen Funktionen (Vorbild: `Advisor.Classify`). | Durchsicht |
| A3 | Die Ladereihenfolge steht nur in der TOC. Ein Modul nutzt beim Laden nur Module, die vor ihm stehen. | Test |
| A4 | Klassen-Guides und Daten sind LoadOnDemand-Module, werden erst bei Bedarf geladen und nie im Kampf. | Durchsicht |
| A5 | Wer eine Schnittstelle zwischen Kern und Modulen ändert, ändert [`docs/mentor/schnittstellen.md`](mentor/schnittstellen.md#deutsch) im selben Pull Request. | Durchsicht |

### W · Ein Wert, ein Ort

| Kennung | Regel | Prüfung |
| --- | --- | --- |
| W1 | Jede Regel und jeder feste Wert steht an genau einer Stelle, alle anderen rufen sie auf. Beispiel: was „fällig“ heißt, ist `Tasks.IsDue`. | Durchsicht |
| W2 | Spielversion und Build stehen nur in `tools/guides/gamedata.json` oder kommen zur Laufzeit aus `GetBuildInfo()`, nie fest in Texten. | Test |
| W3 | Die Addon-Version ist in allen TOCs, `Core/Init.lua`, `tools/guides/build_guides.py` und im CHANGELOG gleich. | Test |
| W4 | Erzeugte Dateien nie von Hand ändern (Sprachdateien, Klassen-Guides außer Jäger, `PetAbilities.lua`, `Families.lua`). Ihr Kopf nennt den Generator, ein Test prüft, dass sie zu ihm passen. | Test |

### N · Namen

| Kennung | Regel | Prüfung |
| --- | --- | --- |
| N1 | Bezeichner auf Englisch. Module und öffentliche Funktionen in PascalCase (`Tasks.Build`), lokale Namen in camelCase, Konstanten in UPPER_SNAKE_CASE. Lua-Dateien in PascalCase, Python-Dateien in snake_case. | Durchsicht |
| N2 | Alles Globale beginnt mit `MentorForever` (Tabellen, Fenster, Mixins, Vorlagen). | Test |
| N3 | Text-Schlüssel in UPPER_SNAKE_CASE mit dem Bereich vorn (`WINDOW_`, `TRAINER_` …). | Test |
| N4 | Guide-Kennungen klein mit Bindestrichen: eingebaute Guides `<klasse>-<spec>-standard`, importierte `<klasse>-<spec>-<autor>`. Wer eine Kennung umbenennt, übernimmt die gespeicherte Auswahl. | Test |

### G · Spiel-API und Kampf

| Kennung | Regel | Prüfung |
| --- | --- | --- |
| G1 | Nur die aktuelle API von WoW Forever (Interface 16001), `C_`-Funktionen bevorzugt, keine veralteten Funktionen. | Test |
| G2 | Vor einer neuen API-Funktion prüfen, dass Forever sie hat (Spieldokumentation des Forever-Clients), und die Quelle im Pull Request nennen. | Durchsicht |
| G3 | Alles `local`. Globale Namen nur aus der erlaubten Liste in `tests/run.py`. | Test |
| G4 | Geschütztes nur außerhalb des Kampfes: Makros anlegen, Module laden, beim Lehrer kaufen. Sonst auf `PLAYER_REGEN_ENABLED` warten. | Durchsicht |
| G5 | Blizzard-Fenster nur ergänzen (`hooksecurefunc`, eigene Texturen und Tooltipzeilen). Nie ihre Funktionen ersetzen oder Felder überschreiben (Taint). | Durchsicht |
| G6 | Geheime Werte (`issecretvalue`) nie auswerten; dann tut Mentor nichts. | Durchsicht |
| G7 | Andere Addons (etwa TomTom) sind ein Zusatz: prüfen, ob sie da sind, sonst die Mittel des Spiels nutzen. | Durchsicht |

### T · Texte und Sprachen

| Kennung | Regel | Prüfung |
| --- | --- | --- |
| T1 | Jeder sichtbare Text läuft über `ns.L` mit Schlüssel, auch Fehlermeldungen. Ausnahme: Die Fehlersuch-Ausgabe von `/mentor debug` und der Infoblock von `/mentor feedback` bleiben englisch, damit jede Meldung lesbar ist. | Test (grob) |
| T2 | Texte nur in `tools/locales/texts.py` pflegen, immer in allen sieben Sprachen. Unbelegtes bekommt `check=[...]`. | Test |
| T3 | Keine Spielnamen in Code oder Sprachdateien: Zauber, Talente, Gegenstände, Klassen, Zonen und NPCs per ID aus dem Spiel. | Durchsicht |
| T4 | Offizielle Begriffe aus Blizzards GlobalStrings des Forever-Clients. Nie Wort für Wort übersetzen, nie Texte aus anderen Addons übernehmen. | Durchsicht |
| T5 | Platzhalter (`%s`, `%d`) in jeder Sprache wie im Deutschen, nie ein einzelnes `|`. | Test |

### D · Daten

| Kennung | Regel | Prüfung |
| --- | --- | --- |
| D1 | Nichts erfinden: Jeder Wert hat eine Quelle (`src`), Unbelegtes trägt `check = true` oder „zu prüfen“. | Test |
| D2 | Fremde Daten, Texte und Grafiken nur mit GPLv3-verträglicher Lizenz und Nennung in `LICENSE.txt`. | Durchsicht |
| D3 | Daten entstehen über Werkzeuge in `tools/`. Wo es keins gibt, sagt der Dateikopf „von Hand gepflegt“. | Durchsicht |

### S · Gespeicherte Daten der Spieler

| Kennung | Regel | Prüfung |
| --- | --- | --- |
| S1 | Nur `MentorForeverDB` (Konto) und `MentorForeverCharDB` (Charakter). Eine neue Einstellung bedeutet bei `nil` den Standard, damit alte Speicherstände gültig bleiben. | Durchsicht |
| S2 | Wer gespeicherte Schlüssel umbenennt oder umbaut, schreibt eine Übernahme (Migration) über die Speicherstand-Nummer `schema`. Nie still Daten verlieren. | Test |
| S3 | Was dem Spieler gehört (eigene Makros, importierte Guides), wird nie ohne Rückfrage überschrieben oder gelöscht. | Durchsicht |

### P · Leistung

| Kennung | Regel | Prüfung |
| --- | --- | --- |
| P1 | Ereignisse statt Dauerschleifen. `OnUpdate` nur gedrosselt und nur, solange es gebraucht wird. | Durchsicht |
| P2 | Teure Abfragen (Talentbaum, Zauberbuch) einmal je Anlass lesen und zwischenspeichern, beim passenden Ereignis verwerfen. | Durchsicht |

### K · Kommentare und Doku

| Kennung | Regel | Prüfung |
| --- | --- | --- |
| K1 | Kommentare auf Englisch. Sie sagen, warum etwas so ist, nicht was die Zeile tut. | Durchsicht |
| K2 | Englisch ist die Hauptsprache des Repositorys, Deutsch die Zweitsprache. Code, Kommentare, Commits, Titel von Pull Requests und Antworten auf GitHub sind englisch; öffentliche Doku, CHANGELOG, Vorlagen und Beschreibungen von Pull Requests stehen zuerst auf Englisch, dann auf Deutsch. Interne Arbeitsnotizen, Testpläne und Namen von Personen gehören nicht ins Repository. | Durchsicht |
| K3 | Jede Änderung, die Spieler bemerken, steht im CHANGELOG unter „Unreleased“ oder der neuen Version, Englisch zuerst, aus Sicht der Spieler. | Durchsicht |

### Q · Tests

| Kennung | Regel | Prüfung |
| --- | --- | --- |
| Q1 | Vor jedem Zusammenführen laufen alle Tests lokal grün, das Ergebnis steht im Pull Request. GitHub Actions führen nur den Release-Workflow `.github/workflows/release.yml` aus: ein Probe-Bau ohne Upload bei Pushes auf `main`, Paket und Upload bei Versions-Tags (V6). Keine anderen Workflows. | Durchsicht |
| Q2 | Geänderte Logik bekommt einen Test. Ein behobener Fehler bekommt einen Test, der ohne die Behebung scheitert. | Durchsicht |
| Q3 | `tests/requirements.txt` nennt, was die Tests brauchen; ein Befehl (`python3 tests/run.py`) startet alle Tests. | Test |
| Q4 | Python in `tools/` und `tests/` besteht `ruff check` mit den Einstellungen im Repository. | Test |

### F · Form

| Kennung | Regel | Prüfung |
| --- | --- | --- |
| F1 | Lua mit 2 Leerzeichen eingerückt, keine Tabs, keine Leerzeichen am Zeilenende, Zeilen höchstens 120 Zeichen (ausgenommen lange Texte, Datentabellen wie `MentorForever_Data` und Guides sowie erzeugte Dateien). UTF-8, Zeilenende LF. | Test |
| F2 | Python nach PEP 8 mit 4 Leerzeichen, Zeilen höchstens 120 Zeichen. | Test (Ruff) |

### V · Zweige, Pull Requests und Versionen

| Kennung | Regel | Prüfung |
| --- | --- | --- |
| V1 | Ein Pull Request, ein Thema. Regeländerungen, Schnittstellen und Datenpflege kommen getrennt. Commits und Titel von Pull Requests kurz auf Englisch: was und warum. | Durchsicht |
| V2 | Vor dem Zusammenführen den aktuellen `main` in den eigenen Zweig einmischen (merge, kein rebase), Konflikte ohne Verlust lösen, Tests erneut laufen lassen. | Durchsicht |
| V3 | Versionen nach SemVer: Fehlerbehebung 1.0.Z, neue Funktion 1.Y.0. Jedes Testpaket hat seine eigene Version. | Test (über W3) |
| V4 | Pull Requests von Mitwirkenden außerhalb des Projekts werden erst nach Freigabe des Maintainers zusammengeführt. Eigene Pull Requests des Projekts führt ihr Autor zusammen, sobald alle Tests lokal grün sind (Q1, V2). | Durchsicht |
| V5 | Jede Beschreibung eines Pull Requests folgt der Vorlage [`.github/pull_request_template.md`](../.github/pull_request_template.md): alle Abschnitte, in derselben Reihenfolge, ausgefüllt, zuerst Englisch, dann Deutsch. Vor dem Anlegen des Pull Requests (und vor jeder späteren Änderung der Beschreibung) wird die Beschreibung mit `python3 tests/test_pr.py --text beschreibung.md` geprüft; Maintainer setzen `MENTOR_PRIVATE_TERMS` auf die Datei mit den privaten Begriffen. Die Prüfung lehnt einen Klarnamen statt des GitHub-Logins in der Zeile „Requested by“, private E-Mail-Adressen (nur Noreply-Adressen) und interne Inhalte ab (Leck-Schutz aus `tests/test_public.py`). Eine Beschreibung, die durchfällt, wird nicht abgeschickt. | Test |
| V6 | Releases entstehen nur aus einem Versions-Tag `vX.Y.Z` auf `main`. Der Tag muss zu `## Version` in jeder TOC passen, und der CHANGELOG hat einen Abschnitt `## [X.Y.Z] - JJJJ-MM-TT`, aus dem die Versionshinweise für GitHub und CurseForge geschnitten werden; `python3 tests/test_release.py --tag vX.Y.Z` prüft das (ohne `--tag` läuft es in `tests/run.py`). Nur der Maintainer setzt einen Tag oder gibt ihn schriftlich frei. | Test |

### Änderungsprotokoll

| Datum | Regel | Änderung | Grund |
| --- | --- | --- | --- |
| 2026-12-02 | Q1, V6 | GitHub Actions nur für den Release-Workflow erlaubt; neue Regel V6 für Versions-Tags. | Entscheidung des Maintainers: automatische Releases auf GitHub und CurseForge. Das Repository ist öffentlich, die Standard-Runner kosten daher keine Actions-Minuten. |
| 2026-12-02 | V5 | Die Beschreibung wird vor dem Anlegen des Pull Requests geprüft; `tests/test_pr.py --text` lehnt jetzt auch Klarnamen, private E-Mail-Adressen und interne Inhalte ab. | Ein Klarname ist dreimal in Beschreibungen von Pull Requests gelandet. |
| 2026-12-02 | V4 | Eigene Pull Requests werden zusammengeführt, sobald alle Tests grün sind; nur fremde Pull Requests warten auf Freigabe. | Entscheidung des Maintainers. |
| 2026-12-02 | V5 | Neu: festes Schema für Beschreibungen von Pull Requests, geprüft von `tests/test_pr.py`. | Jeder Pull Request beantwortet dieselben Fragen. |
| 2026-12-02 | K2 | Englisch ist Hauptsprache, Deutsch Zweitsprache für alles Öffentliche im Repository. | Entscheidung des Maintainers. |
| 2026-12-02 | T1 | Ausnahme für `/mentor debug` und den Feedback-Infoblock: bleiben englisch. | Fehlermeldungen müssen für Maintainer in jeder Sprache lesbar sein. |
| 2026-12-02 | F1 | Klargestellt: Datentabellen und Guides zählen als lange Texte. Tests für A1, W2, W3, W4, N4, S2, T1, Q3, Q4, F1, F2 in `tests/test_rules.py` (Version 1.0.2). | Datensätze stehen je einer pro Zeile, wie Texte. |
| 2026-12-02 | alle | Erste Fassung: Regeln aus CONTRIBUTING, Schnittstellen und Sprachen-README gesammelt, ergänzt um die Prüfung von 1.0.0. | Feste Regeln, auf die sich jeder Beitrag verlassen kann. |
