#!/usr/bin/env python3
"""Hält interne Unterlagen aus dem öffentlichen Repository fern.

Aufruf:
  python3 tests/test_public.py                 prüft alle Dateien, die git verwaltet (sonst alle Dateien)
  python3 tests/test_public.py --text DATEI    prüft einen Text, z. B. eine PR- oder Issue-Beschreibung
                                               vor dem Absenden ("-" liest von stdin)

Läuft auch in tests/run.py und vor tools/package.py.

Ins Repo gehört nur, was Spieler und Mitwirkende brauchen: Addon, Werkzeuge, Tests, öffentliche Doku.
Nicht ins Repo gehören Testpläne, Screenshot-Listen, Upload- und Veröffentlichungshilfen,
Arbeitsanweisungen, Unterlagen für CurseForge (außer Bildern in docs/images/), Spiel-Einstellungen,
Pakete und Verweise auf private Ablagen.

Private Begriffe (Namen, Rechnernamen, Adressen) stehen nie im Repo, auch nicht in dieser Datei.
Sie kommen aus einer Datei außerhalb des Repos: Pfad in der Umgebungsvariablen MENTOR_PRIVATE_TERMS
oder ~/.config/mentor-forever/private-terms.txt. Ein regulärer Ausdruck je Zeile, Groß- und
Kleinschreibung zählt, Zeilen mit # sind Kommentare.
"""
import os
import pathlib
import re
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SELF = pathlib.Path(__file__).resolve().relative_to(ROOT).as_posix()

# Verbotene Pfade (Groß-/Kleinschreibung egal), geprüft am Pfad relativ zum Repo
FORBIDDEN_PATHS = [
    (r"(^|/)curseforge/", "Ordner curseforge/ (Unterlagen für CurseForge sind intern; Bilder nach docs/images/)"),
    (r"(^|/)(intern|internal)/", "Ordner intern/"),
    (r"(^|/)dist/", "Paket-Ausgabe dist/"),
    (r"test-?plan", "Testplan"),
    (r"screenshots?\.md$|screenshot-?(liste|list|anleitung|anweisung)", "Screenshot-Liste oder -Anleitung"),
    (r"upload", "Upload-Hilfe"),
    (r"ver(oe|ö)ffentlichung|release-?checklist", "Veröffentlichungshilfe"),
    (r"github-?pflege", "Pflege-Checkliste"),
    (r"anleitung|anweisung|instructions", "Anleitung oder Arbeitsanweisung"),
    (r"(^|/)[^/]*thread[^/]*$", "Thread-Unterlage"),
    (r"\.(wtf|patch|zip)$", "Spiel-Einstellungen, Patch oder Paket"),
]

# Verbotene Textstellen (Groß-/Kleinschreibung egal)
FORBIDDEN_TEXT = [
    (r"/mnt/", "Pfad /mnt/ (private Ablage)"),
    (r"project-files|projektdateien", "Verweis auf private Projektdateien"),
    (r"mentor-forever-(intern|alt)\b", "Verweis auf das private Archiv-Repo"),
    (r"web-?guide", "Verweis auf den Web-Guide"),
    (r"/home/[a-z]", "privater Pfad /home/…"),
    (r"\b[a-z]:\\+(users|battle\.net)", "privater Windows-Pfad"),
    (r"drive\.google\.com|docs\.google\.com/(document|spreadsheets|presentation)", "Link auf private Google-Dateien"),
    (r"claude\.ai/(public/)?artifacts?/", "Link auf ein privates Artefakt"),
    (r"(?<![\w./-])curseforge/", "Verweis auf den internen Ordner curseforge/"),
    (r"test-?plan", "Testplan"),
    (r"screenshot-?(liste|list|anleitung|anweisung)|screenshot instructions", "Screenshot-Anleitung"),
    (r"upload-?(anleitung|hilfe)|upload instructions", "Upload-Anleitung"),
    (r"arbeitsanweisung|thread-?anweisung", "Arbeitsanweisung"),
]


def private_terms():
    path = os.environ.get("MENTOR_PRIVATE_TERMS") or os.path.expanduser("~/.config/mentor-forever/private-terms.txt")
    p = pathlib.Path(path)
    if not p.is_file():
        return None
    terms = []
    for line in p.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if line and not line.startswith("#"):
            terms.append((re.compile(line), "privater Begriff"))
    return terms


def tracked_files():
    try:
        out = subprocess.run(["git", "ls-files", "-z"], cwd=ROOT, capture_output=True, check=True).stdout
        names = [n for n in out.decode("utf-8").split("\0") if n]
    except (OSError, subprocess.CalledProcessError):
        names = [p.relative_to(ROOT).as_posix() for p in ROOT.rglob("*")
                 if p.is_file() and ".git" not in p.relative_to(ROOT).parts]
    return [n for n in names if (ROOT / n).is_file()]


def read_text(path):
    data = path.read_bytes()
    if b"\0" in data[:8192]:
        return None  # Binärdatei
    return data.decode("utf-8", errors="replace")


def scan_text(text, where, patterns):
    found = []
    for no, line in enumerate(text.splitlines(), 1):
        for rx, why in patterns:
            m = rx.search(line)
            if m:
                found.append("%s:%d: %s („%s“)" % (where, no, why, m.group(0)))
    return found


def compiled(rules):
    return [(re.compile(rx, re.I), why) for rx, why in rules]


def scan_repo(extra):
    found = []
    paths = compiled(FORBIDDEN_PATHS)
    texts = compiled(FORBIDDEN_TEXT) + (extra or [])
    for name in tracked_files():
        for rx, why in paths:
            if rx.search(name):
                found.append("%s: %s" % (name, why))
        if name == SELF:
            continue  # die Muster selbst
        text = read_text(ROOT / name)
        if text is not None:
            found += scan_text(text, name, texts)
    return found


def main_part(check):
    """Einbindung in tests/run.py."""
    extra = private_terms()
    found = scan_repo(extra)
    for f in found:
        print("  intern:", f)
    check(not found, "Interne Inhalte im Repo: %d Fundstelle(n), siehe oben" % len(found))
    if extra is None:
        print("  Hinweis: private Begriffe nicht geprüft (MENTOR_PRIVATE_TERMS nicht gesetzt).")


def main():
    args = sys.argv[1:]
    extra = private_terms()
    if args[:1] == ["--text"]:
        src = args[1] if len(args) > 1 else "-"
        text = sys.stdin.read() if src == "-" else pathlib.Path(src).read_text(encoding="utf-8")
        found = scan_text(text, "text" if src == "-" else src, compiled(FORBIDDEN_TEXT) + (extra or []))
    else:
        found = scan_repo(extra)
    for f in found:
        print(f)
    if extra is None:
        print("Hinweis: private Begriffe nicht geprüft (MENTOR_PRIVATE_TERMS nicht gesetzt).")
    if found:
        print("%d Fundstelle(n). Interne Inhalte gehören nicht ins öffentliche Repo." % len(found))
        sys.exit(1)
    print("Keine internen Inhalte gefunden.")


if __name__ == "__main__":
    main()
