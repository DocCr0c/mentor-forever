# Releases

[English](#english) · [Deutsch](#deutsch)

<a id="english"></a>

## English

Mentor Forever is released by a GitHub Action with the [BigWigs packager](https://github.com/BigWigsMods/packager). One version tag builds the zip, creates the GitHub release and uploads the file to [CurseForge](https://www.curseforge.com/wow/addons/mentor-forever-guide).

### What is in this folder

| File | Use |
| --- | --- |
| `curseforge-description.md` | Project description on CurseForge (field "Description", Markdown), English first, then German |
| `logo-400.png` | Project logo, 400 × 400. Rendered from `tools/media/logo/logo.svg`, our own vector drawing; no Blizzard art |
| `notes.md` | Not in the repository: the release workflow cuts it from the CHANGELOG for every build (`tools/release_notes.py`) |

The CurseForge summary (one line, English): *Your levelling guide inside the game: what to do at each level, trainer spells, talents and macros.*

### How it works

- **Push to `main`:** dry build. The packager builds the zip and checks the layout, nothing is uploaded.
- **Tag `vX.Y.Z`:** `tests/test_release.py --tag` checks the tag against every TOC and the CHANGELOG (rule V6). Then the packager builds `MentorForever-vX.Y.Z-forever.zip`, creates the GitHub release with the release notes and uploads the file to CurseForge as a release for WoW Forever 1.60.1.
- **Game version:** the packager reads `## Interface: 16001` from `addon/MentorForever/MentorForever.toc` and maps it to WoW Forever (game version 1.60.1). No `-g` override is needed. The TOC files keep their plain names (`MentorForever.toc`); a client suffix is not needed because there is only one game flavour.
- **Release notes:** everything in the CHANGELOG since the previous tag (for the first tag: since 1.0.0, the last version uploaded by hand), English and German.

### Release checklist

1. All changes of the version are in `main`, `python3 tests/run.py` passes.
2. The version is the same everywhere (TOCs, `Core/Init.lua`, `tools/guides/build_guides.py`); the tests check it.
3. In `addon/MentorForever/CHANGELOG.md`, `## [Unreleased]` became `## [X.Y.Z] - YYYY-MM-DD`, with a new empty `## [Unreleased]` above.
4. Preview the notes: `python3 tools/release_notes.py X.Y.Z --since <previous version>`.
5. If features changed: update `curseforge-description.md` and the description on CurseForge.
6. The maintainer sets the tag on `main` and pushes it: `git tag vX.Y.Z && git push origin vX.Y.Z`. Only the maintainer sets a tag or approves one in writing (rule V6).
7. Check the run under [Actions](https://github.com/DocCr0c/mentor-forever/actions), then the [GitHub release](https://github.com/DocCr0c/mentor-forever/releases) and the file on CurseForge (it goes through CurseForge's review first).

### Setting up the secrets (once)

The upload needs two repository secrets. They are only read by the release job, which runs only for tags pushed to this repository; forks and pull requests never see them, and the workflow never prints them.

| Secret | Value | Where to get it |
| --- | --- | --- |
| `CF_API_KEY` | CurseForge API token | [authors.curseforge.com › Author Settings › API Tokens](https://authors.curseforge.com/#/settings/api-tokens): enter a name, *Generate Token*, copy it once |
| `CF_PROJECT_ID` | `1845286` | Project page on CurseForge, box *About Project* › *Project ID* |

Enter both at [Settings › Secrets and variables › Actions](https://github.com/DocCr0c/mentor-forever/settings/secrets/actions) with *New repository secret*. If Actions are switched off for the repository, switch them on first under [Settings › Actions › General](https://github.com/DocCr0c/mentor-forever/settings/actions).

### Building locally

`python3 tools/package.py` builds the same zip without the packager. With the packager: `bash release.sh -d` (dry, no upload).

---

<a id="deutsch"></a>

## Deutsch

Mentor Forever wird über eine GitHub Action mit dem [BigWigs-Packager](https://github.com/BigWigsMods/packager) veröffentlicht. Ein Versions-Tag baut das ZIP, legt das GitHub-Release an und lädt die Datei zu [CurseForge](https://www.curseforge.com/wow/addons/mentor-forever-guide) hoch.

### Was in diesem Ordner liegt

| Datei | Wofür |
| --- | --- |
| `curseforge-description.md` | Projektbeschreibung auf CurseForge (Feld „Description“, Markdown), erst Englisch, dann Deutsch |
| `logo-400.png` | Projektbild, 400 × 400. Gerendert aus `tools/media/logo/logo.svg`, unserer eigenen Vektorzeichnung; keine Blizzard-Grafik |
| `notes.md` | Nicht im Repository: der Release-Workflow schneidet sie bei jedem Bau aus dem CHANGELOG (`tools/release_notes.py`) |

Die Kurzbeschreibung auf CurseForge (eine Zeile, Englisch): *Your levelling guide inside the game: what to do at each level, trainer spells, talents and macros.*

### So läuft es

- **Push auf `main`:** Probe-Bau. Der Packager baut das ZIP und prüft den Aufbau, hochgeladen wird nichts.
- **Tag `vX.Y.Z`:** `tests/test_release.py --tag` prüft den Tag gegen jede TOC und den CHANGELOG (Regel V6). Dann baut der Packager `MentorForever-vX.Y.Z-forever.zip`, legt das GitHub-Release mit den Versionshinweisen an und lädt die Datei als Release für WoW Forever 1.60.1 zu CurseForge hoch.
- **Spielversion:** Der Packager liest `## Interface: 16001` aus `addon/MentorForever/MentorForever.toc` und ordnet das WoW Forever zu (Spielversion 1.60.1). Ein `-g` ist nicht nötig. Die TOC-Dateien behalten ihre einfachen Namen (`MentorForever.toc`); eine Client-Endung braucht es nicht, weil es nur eine Spielvariante gibt.
- **Versionshinweise:** alles aus dem CHANGELOG seit dem vorigen Tag (beim ersten Tag: seit 1.0.0, der letzten von Hand hochgeladenen Version), Englisch und Deutsch.

### Release-Checkliste

1. Alle Änderungen der Version sind in `main`, `python3 tests/run.py` ist grün.
2. Die Version ist überall gleich (TOCs, `Core/Init.lua`, `tools/guides/build_guides.py`); die Tests prüfen das.
3. In `addon/MentorForever/CHANGELOG.md` wurde aus `## [Unreleased]` ein `## [X.Y.Z] - JJJJ-MM-TT`, darüber ein neues leeres `## [Unreleased]`.
4. Hinweise ansehen: `python3 tools/release_notes.py X.Y.Z --since <vorige Version>`.
5. Wenn sich Funktionen geändert haben: `curseforge-description.md` und die Beschreibung auf CurseForge anpassen.
6. Der Maintainer setzt den Tag auf `main` und pusht ihn: `git tag vX.Y.Z && git push origin vX.Y.Z`. Nur der Maintainer setzt einen Tag oder gibt ihn schriftlich frei (Regel V6).
7. Den Lauf unter [Actions](https://github.com/DocCr0c/mentor-forever/actions) prüfen, dann das [GitHub-Release](https://github.com/DocCr0c/mentor-forever/releases) und die Datei auf CurseForge (sie läuft dort zuerst durch die Prüfung).

### Secrets einrichten (einmalig)

Der Upload braucht zwei Repository-Secrets. Nur der Release-Job liest sie, und der läuft nur für Tags, die in dieses Repository gepusht werden; Forks und Pull Requests sehen sie nie, und der Workflow gibt sie nie aus.

| Secret | Wert | Woher |
| --- | --- | --- |
| `CF_API_KEY` | CurseForge-API-Token | [authors.curseforge.com › Author Settings › API Tokens](https://authors.curseforge.com/#/settings/api-tokens): Namen eingeben, *Generate Token*, einmal kopieren |
| `CF_PROJECT_ID` | `1845286` | Projektseite auf CurseForge, Kasten *About Project* › *Project ID* |

Beide unter [Settings › Secrets and variables › Actions](https://github.com/DocCr0c/mentor-forever/settings/secrets/actions) mit *New repository secret* eintragen. Sind Actions für das Repository ausgeschaltet, zuerst unter [Settings › Actions › General](https://github.com/DocCr0c/mentor-forever/settings/actions) einschalten.

### Lokal bauen

`python3 tools/package.py` baut dasselbe ZIP ohne Packager. Mit dem Packager: `bash release.sh -d` (Probe, ohne Upload).
