#!/usr/bin/env python3
"""Keeps the current edition of a built-in guide before you publish a new edition.

Usage:  python3 tools/guides/archive_guide.py hunter      (or warrior, paladin, priest, rogue, ...)

Older editions must stay selectable (players keep the edition they set up until they switch). Run this
BEFORE you raise `edition` in the guide's source and change its content:
1. It copies addon/MentorForever_<Class>/Guide.lua as it is now into the LoadOnDemand module
   addon/MentorForever_Archive/<id>-e<edition>.lua, registered with MentorForever.RegisterArchivedGuide.
2. It writes the module's TOC (all archived files) and adds the folder to .pkgmeta.
Then raise `edition` (and `updated`) in the source, rebuild with build_guides.py and run python3 tests/run.py.
The tests check that every edition below the current one is archived.
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import build_guides  # noqa: E402  (same folder; version and icon come from one place, rule W3)

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
ADDON = os.path.join(ROOT, "addon")
ARCHIVE = "MentorForever_Archive"


def read_stamp(text):
    """ID and edition of a Guide.lua (edition 1 if the field is missing)."""
    gid = re.search(r'^  id = "([^"]+)",', text, flags=re.M)
    ed = re.search(r"^  edition = (\d+),", text, flags=re.M)
    if not gid:
        raise SystemExit("No id found in Guide.lua")
    return gid.group(1), int(ed.group(1)) if ed else 1


def archive_text(text, module):
    """ID, edition and the archive file's content for the Guide.lua text of a class module."""
    gid, edition = read_stamp(text)
    body = text[text.index("MentorForever.RegisterGuide("):].replace(
        "MentorForever.RegisterGuide(", "MentorForever.RegisterArchivedGuide(", 1)
    header = ("-- Mentor Forever: edition %d of the built-in guide %s, kept so players can stay on it.\n"
              "-- Written by tools/guides/archive_guide.py from MentorForever_%s/Guide.lua; do not edit by hand.\n"
              % (edition, gid, module))
    return gid, edition, header + body


def archived_files(folder):
    return sorted(f for f in os.listdir(folder) if f.endswith(".lua")) if os.path.isdir(folder) else []


def write_toc(folder):
    files = archived_files(folder)
    toc = ["## Interface: 16001",
           "## Title: Mentor Forever – Archive",
           "## Notes: Older editions of the built-in guides. Loaded only when you choose one.",
           "## Notes-deDE: Ältere Fassungen der eingebauten Guides. Wird nur geladen, wenn du eine wählst.",
           "## Author: DocCr0c",
           "## X-License: GPL-3.0-only",
           "## Version: " + build_guides.VERSION,
           "## IconTexture: " + build_guides.ICON_TEXTURE,
           "## Dependencies: MentorForever",
           "## LoadOnDemand: 1",
           ""] + files + [""]
    with open(os.path.join(folder, ARCHIVE + ".toc"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(toc))


def add_to_pkgmeta():
    path = os.path.join(ROOT, ".pkgmeta")
    text = open(path, encoding="utf-8").read()
    line = "  MentorForever/addon/%s: %s\n" % (ARCHIVE, ARCHIVE)
    if line in text:
        return
    text = text.replace("move-folders:\n", "move-folders:\n" + line, 1)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)


def main():
    if len(sys.argv) != 2:
        raise SystemExit(__doc__)
    name = sys.argv[1].lower()
    module = build_guides.MODULE.get(name.upper(), name.capitalize())
    src = os.path.join(ADDON, "MentorForever_" + module, "Guide.lua")
    if not os.path.exists(src):
        raise SystemExit("Not found: " + src)
    gid, edition, content = archive_text(open(src, encoding="utf-8").read(), module)
    folder = os.path.join(ADDON, ARCHIVE)
    os.makedirs(folder, exist_ok=True)
    out = os.path.join(folder, "%s-e%d.lua" % (gid, edition))
    if os.path.exists(out):
        raise SystemExit("Already archived: %s (raise the edition before changing the guide)" % out)
    with open(out, "w", encoding="utf-8", newline="\n") as f:
        f.write(content)
    write_toc(folder)
    add_to_pkgmeta()
    print("Archived edition %d of %s -> %s" % (edition, gid, os.path.relpath(out, ROOT)))
    print("Now raise `edition` to %d and `updated` in the source, rebuild and run python3 tests/run.py."
          % (edition + 1))


if __name__ == "__main__":
    main()
