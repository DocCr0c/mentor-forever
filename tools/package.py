#!/usr/bin/env python3
"""Builds the ZIP file for CurseForge without any other tools.

Usage:   python3 tools/package.py
Result:  dist/MentorForever-<version>.zip with the core MentorForever, all class modules
(MentorForever_<Class>) and MentorForever_Data, laid out as they belong in Interface/AddOns.
The version comes from the core's TOC.

Test build:  python3 tools/package.py --test
packs even if MentorForever_Data is still missing (only for trying it in the game, do not upload).
"""
import pathlib
import re
import sys
import zipfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
# core and data are fixed; class modules are all addon/MentorForever_<Class> folders with their own TOC
CORE = ["MentorForever", "MentorForever_Data"]
FOLDERS = CORE[:1] + sorted(p.name for p in (ROOT / "addon").glob("MentorForever_*")
                            if p.name not in CORE and (p / (p.name + ".toc")).exists()) + CORE[1:]
SKIP = {".DS_Store", "Thumbs.db"}


def check_public():
    """No package while internal notes are in the repository (tests/test_public.py)."""
    sys.path.insert(0, str(ROOT / "tests"))
    import test_public
    found = test_public.scan_repo(test_public.private_terms())
    if found:
        print("\n".join(found))
        sys.exit(f"Stopped: {len(found)} internal finding(s) in the repository, see tests/test_public.py.")


def main():
    check_public()
    toc = (ROOT / "addon" / "MentorForever" / "MentorForever.toc").read_text(encoding="utf-8")
    m = re.search(r"^## Version:\s*(\S+)", toc, re.M)
    if not m:
        sys.exit("No version in MentorForever.toc")
    version = m.group(1)
    test = "--test" in sys.argv[1:]
    folders = []
    for name in FOLDERS:
        folder = ROOT / "addon" / name
        if (folder / (name + ".toc")).exists():
            folders.append(name)
        elif test and name == "MentorForever_Data":
            print("Note: %s is still missing, test build without this folder." % name)
        else:
            sys.exit("Missing %s/%s.toc" % (name, name))
    out = ROOT / "dist" / ("MentorForever-%s%s.zip" % (version, "-test" if test else ""))
    out.parent.mkdir(exist_ok=True)
    count = 0
    with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
        for name in folders:
            folder = ROOT / "addon" / name
            for f in sorted(folder.rglob("*")):
                if f.is_file() and f.name not in SKIP:
                    z.write(f, pathlib.Path(name) / f.relative_to(folder))
                    count += 1
    print("%s (%d files)" % (out.relative_to(ROOT), count))


if __name__ == "__main__":
    main()
