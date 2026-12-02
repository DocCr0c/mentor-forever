#!/usr/bin/env python3
"""Cuts the release notes for one version out of the CHANGELOG (rule V6).

Usage:   python3 tools/release_notes.py 1.10.3 [--since 1.0.0] [--out release/notes.md]
Result:  Markdown with every CHANGELOG section newer than --since up to and including the version, English and
         German as written. Without --since only the version itself. The release workflow passes the previous
         release tag as --since, so GitHub and CurseForge show everything players get with this download.
"""
import argparse
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
CHANGELOG = ROOT / "addon" / "MentorForever" / "CHANGELOG.md"
HEADING = re.compile(r"^## \[(\d+\.\d+\.\d+)\] - (\d{4}-\d{2}-\d{2})$", re.M)
REPO = "https://github.com/DocCr0c/mentor-forever"


def key(version):
    return tuple(int(x) for x in version.split("."))


def sections(text):
    """[(version, date, body)] in file order, body without the heading. Ignores HTML comments."""
    text = re.sub(r"<!--.*?-->", "", text, flags=re.S)
    found = list(HEADING.finditer(text))
    out = []
    for i, m in enumerate(found):
        end = found[i + 1].start() if i + 1 < len(found) else len(text)
        # the next "## [Unreleased]" or other level-2 heading also ends a section
        nxt = re.search(r"^## ", text[m.end():end], re.M)
        if nxt:
            end = m.end() + nxt.start()
        out.append((m.group(1), m.group(2), text[m.end():end].strip()))
    return out


def notes(version, since=None, text=None):
    """Release notes as Markdown, or None if the CHANGELOG has no section for the version."""
    secs = sections(text if text is not None else CHANGELOG.read_text(encoding="utf-8"))
    if version not in [v for v, _, _ in secs]:
        return None
    low = key(since) if since else key(version)
    picked = [(v, d, b) for v, d, b in secs
              if key(v) <= key(version) and (key(v) > low or (not since and v == version))]
    parts = ["# Mentor Forever %s" % version, ""]
    if len(picked) > 1:
        parts += ["Changes since %s. / Änderungen seit %s." % (since, since), ""]
    for v, d, b in picked:
        # one level down, so the notes keep their own title
        b = re.sub(r"^(#{2,5}) ", lambda m: "#" + m.group(1) + " ", b, flags=re.M)
        parts += ["## %s (%s)" % (v, d), "", b, ""]
    parts += ["Full changelog / Alle Änderungen: %s/blob/main/addon/MentorForever/CHANGELOG.md" % REPO, ""]
    return "\n".join(parts)


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("version")
    ap.add_argument("--since", help="previous released version (exclusive)")
    ap.add_argument("--out", help="write to this file instead of stdout")
    a = ap.parse_args()
    version = a.version.lstrip("v")
    since = a.since.lstrip("v") if a.since else None
    text = notes(version, since)
    if text is None:
        sys.exit("CHANGELOG has no section '## [%s] - YYYY-MM-DD'" % version)
    if a.out:
        out = pathlib.Path(a.out)
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text(text, encoding="utf-8")
        print("Release notes for %s written to %s" % (version, out))
    else:
        sys.stdout.write(text)


if __name__ == "__main__":
    main()
