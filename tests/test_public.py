#!/usr/bin/env python3
"""Keeps internal notes out of the public repository.

Usage:
  python3 tests/test_public.py                 checks every file tracked by git (all files without git)
  python3 tests/test_public.py --text FILE     checks a text, e.g. a PR or issue description before
                                               sending it ("-" reads stdin)

Also runs in tests/run.py and before tools/package.py.

The repository holds what players and contributors need: addon, tools, tests, public docs. It does
not hold test plans, screenshot lists, upload or release notes, working instructions, CurseForge
material (images go to docs/images/), game settings, packages or links to private storage.

Private terms (names, computer names, addresses) never appear in the repository, not even here.
They come from a file outside it: the path in MENTOR_PRIVATE_TERMS, or
~/.config/mentor-forever/private-terms.txt. One regular expression per line, case-sensitive,
lines starting with # are comments.
"""
import os
import pathlib
import re
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SELF = pathlib.Path(__file__).resolve().relative_to(ROOT).as_posix()

# Forbidden paths (case-insensitive), matched against the path relative to the repository
FORBIDDEN_PATHS = [
    (r"(^|/)curseforge/", "folder curseforge/ (CurseForge material is internal; images go to docs/images/)"),
    (r"(^|/)(intern|internal)/", "folder intern/"),
    (r"(^|/)dist/", "package output dist/"),
    (r"test-?plan", "test plan"),
    (r"screenshots?\.md$|screenshot-?(liste|list|anleitung|anweisung)", "screenshot list or instructions"),
    (r"upload", "upload notes"),
    (r"ver(oe|ö)ffentlichung|release-?checklist", "release notes for publishing"),
    (r"github-?pflege", "maintenance checklist"),
    (r"anleitung|anweisung|instructions", "working instructions"),
    (r"(^|/)[^/]*thread[^/]*$", "thread notes"),
    (r"\.(wtf|patch|zip)$", "game settings, patch or package"),
]

# Forbidden text (case-insensitive)
FORBIDDEN_TEXT = [
    (r"/mnt/", "path /mnt/ (private storage)"),
    (r"project-files|projektdateien", "reference to private project files"),
    (r"mentor-forever-(intern|alt)\b", "reference to the private archive repository"),
    (r"web-?guide", "reference to the web guide"),
    (r"/home/[a-z]", "private path /home/…"),
    (r"\b[a-z]:\\+(users|battle\.net)", "private Windows path"),
    (r"drive\.google\.com|docs\.google\.com/(document|spreadsheets|presentation)", "link to private Google files"),
    (r"claude\.ai/(public/)?artifacts?/", "link to a private artifact"),
    (r"(?<![\w./-])curseforge/", "reference to the internal folder curseforge/"),
    (r"test-?plan", "test plan"),
    (r"screenshot-?(liste|list|anleitung|anweisung)|screenshot instructions", "screenshot instructions"),
    (r"upload-?(anleitung|hilfe)|upload instructions", "upload instructions"),
    (r"arbeitsanweisung|thread-?anweisung", "working instructions"),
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
            terms.append((re.compile(line), "private term"))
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
        return None  # binary file
    return data.decode("utf-8", errors="replace")


def scan_text(text, where, patterns):
    found = []
    for no, line in enumerate(text.splitlines(), 1):
        for rx, why in patterns:
            m = rx.search(line)
            if m:
                found.append(f'{where}:{no}: {why} ("{m.group(0)}")')
    return found


def compiled(rules):
    return [(re.compile(rx, re.IGNORECASE), why) for rx, why in rules]


def scan_repo(extra):
    found = []
    paths = compiled(FORBIDDEN_PATHS)
    texts = compiled(FORBIDDEN_TEXT) + (extra or [])
    for name in tracked_files():
        for rx, why in paths:
            if rx.search(name):
                found.append(f"{name}: {why}")
        if name == SELF:
            continue  # holds the patterns themselves
        text = read_text(ROOT / name)
        if text is not None:
            found += scan_text(text, name, texts)
    return found


def main_part(check):
    """Hook for tests/run.py."""
    extra = private_terms()
    found = scan_repo(extra)
    for f in found:
        print("  internal:", f)
    check(not found, f"Internal content in the repository: {len(found)} finding(s), see above")
    if extra is None:
        print("  Note: private terms not checked (MENTOR_PRIVATE_TERMS not set).")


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
        print("Note: private terms not checked (MENTOR_PRIVATE_TERMS not set).")
    if found:
        print(f"{len(found)} finding(s). Internal content does not belong in the public repository.")
        sys.exit(1)
    print("No internal content found.")


if __name__ == "__main__":
    main()
