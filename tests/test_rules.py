#!/usr/bin/env python3
"""Checks the coding guidelines (docs/coding-guidelines.md) that a program can check.

Run:  python3 tests/test_rules.py   (also runs as part of tests/run.py)
Needs: pip install -r tests/requirements.txt

Each check names its rule ID. A line may opt out of a rule with a comment naming the rule and the reason,
e.g. `-- rule F1: long prompt text` (Lua) or `# rule F1: ...` (Python).
"""
import pathlib
import re
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
ADDON = ROOT / "addon"
CORE = ADDON / "MentorForever"

# Files written by a generator (rule W4). Value: the generator that must be named in the file header.
GENERATED = {
    "MentorForever_Data/Families.lua": "tools/data/build_families.py",
    "MentorForever_Data/PetAbilities.lua": "tools/data/build_pet_abilities.py",
    "MentorForever_Data/TamingSpecial.lua": "tools/data/build_taming_special.py",
    "MentorForever_Data/Talents.lua": "tools/guides/build_guides.py",
    "MentorForever/Media/Ready.lua": "tools/media/build_media.py",
    **{f"MentorForever/Locales/{lang}.lua": "tools/locales/build_locales.py"
       for lang in ("deDE", "enUS", "frFR", "esES", "esMX", "ptBR", "ruRU")},
    **{f"MentorForever_{cls}/Guide.lua": "tools/guides/build_guides.py"
       for cls in ("Warrior", "Paladin", "Priest", "Rogue", "Mage", "Warlock", "Shaman", "Druid")},
}

# Data tables and text tables: one record or one text per line, never wrapped (rule F1 exception).
F1_DATA = ("addon/MentorForever_Data/", "addon/MentorForever_Archive/", "addon/MentorForever/Core/LocaleDefaults.lua")

# Built-in guides, hand-written or generated (rule N4).
GUIDE_ID = re.compile(r"^[a-z]+-[a-z]+-standard$")

# A game version such as 1.60.1 or 1.60.1.71139 (rule W2).
GAME_VERSION = re.compile(r"(?<![\w.])1\.\d{2}\.\d+(?:\.\d+)?(?![\w.])")

FAILS = []
COUNT = 0


def check(cond, msg):
    global COUNT
    COUNT += 1
    if not cond:
        FAILS.append(msg)
        print("  FAIL " + msg)


def rel(p):
    return p.relative_to(ROOT).as_posix()


def opted_out(line, rule):
    return re.search(r"(--|#)\s*rule\s+" + rule + r"\b", line) is not None


def lua_files():
    return sorted(ADDON.rglob("*.lua"))


def strip_lua_comments(code):
    """Removes Lua comments but keeps strings, so string literals can still be checked."""
    out, i, n = [], 0, len(code)
    while i < n:
        c = code[i]
        if code.startswith("--", i):
            m = re.match(r"--\[(=*)\[", code[i:])
            if m:
                end = code.find("]" + m.group(1) + "]", i)
                end = n if end < 0 else end + len(m.group(1)) + 2
                out.append("\n" * code.count("\n", i, end))
                i = end
            else:
                end = code.find("\n", i)
                i = n if end < 0 else end
            continue
        m = re.match(r"\[(=*)\[", code[i:])
        if m:
            end = code.find("]" + m.group(1) + "]", i)
            end = n if end < 0 else end + len(m.group(1)) + 2
            out.append(code[i:end])
            i = end
            continue
        if c in "\"'":
            j = i + 1
            while j < n and code[j] != c and code[j] != "\n":
                j += 2 if code[j] == "\\" else 1
            out.append(code[i:j + 1])
            i = j + 1
            continue
        out.append(c)
        i += 1
    return "".join(out)


def long_string_lines(code):
    """Line numbers (1-based) that lie inside a Lua long string [[ ... ]]."""
    inside = set()
    for m in re.finditer(r"\[(=*)\[.*?\]\1\]", strip_comments_only(code), flags=re.S):
        first = code.count("\n", 0, m.start()) + 1
        last = code.count("\n", 0, m.end()) + 1
        inside.update(range(first, last + 1))
    return inside


def strip_comments_only(code):
    """Blanks out comments (keeping line count and offsets), so long strings can be found reliably."""
    def blank(m):
        return re.sub(r"[^\n]", " ", m.group(0))
    code = re.sub(r"--\[(=*)\[.*?\]\1\]", blank, code, flags=re.S)
    return re.sub(r"--(?!\[=*\[)[^\n]*", blank, code)


# A · Structure ---------------------------------------------------------------------------------------------

def test_a1_file_header():
    """A1: every hand-written Lua file starts with a comment, and core files take the addon namespace."""
    print("A1 file header and namespace")
    for p in lua_files():
        r = rel(p).removeprefix("addon/")
        text = p.read_text(encoding="utf-8")
        check(text.lstrip("\ufeff").startswith("--"), "A1 %s: no header comment on the first line" % rel(p))
        if r.startswith("MentorForever/") and r not in GENERATED:
            check(re.search(r"^local\s+\w+,\s*ns\s*=\s*\.\.\.", text, flags=re.M) is not None,
                  "A1 %s: no `local _, ns = ...`" % rel(p))


# W · One value, one place ----------------------------------------------------------------------------------

def test_w2_game_version():
    """W2: no game version hard-coded in addon code (comments and the data module's source list are fine)."""
    print("W2 game version")
    m = re.search(r'ns\.VERSION\s*=\s*"([^"]+)"', (CORE / "Core" / "Init.lua").read_text(encoding="utf-8"))
    addon_version = m.group(1) if m else None
    for p in lua_files():
        if rel(p).startswith("addon/MentorForever_Data/"):
            continue
        lines = p.read_text(encoding="utf-8").splitlines()
        code = strip_lua_comments("\n".join(lines)).splitlines()
        for no, line in enumerate(code, 1):
            # The addon's own version (from 1.10.0 on it looks like a game version) is not a game version.
            hits = [v for v in GAME_VERSION.findall(line) if v != addon_version]
            if hits and not opted_out(lines[no - 1], "W2"):
                check(False, "W2 %s:%d: game version hard-coded" % (rel(p), no))


def versions():
    found = {}
    for toc in sorted(ADDON.glob("*/*.toc")):
        m = re.search(r"^## Version:\s*(\S+)", toc.read_text(encoding="utf-8"), flags=re.M)
        found[rel(toc)] = m.group(1) if m else None
    m = re.search(r'ns\.VERSION\s*=\s*"([^"]+)"', (CORE / "Core" / "Init.lua").read_text(encoding="utf-8"))
    found["addon/MentorForever/Core/Init.lua"] = m.group(1) if m else None
    m = re.search(r'^VERSION\s*=\s*"([^"]+)"', (ROOT / "tools/guides/build_guides.py").read_text(encoding="utf-8"),
                  flags=re.M)
    found["tools/guides/build_guides.py"] = m.group(1) if m else None
    m = re.search(r"^## \[(\d+\.\d+\.\d+)\] - \d{4}-\d{2}-\d{2}$", (CORE / "CHANGELOG.md").read_text(encoding="utf-8"),
                  flags=re.M)
    found["addon/MentorForever/CHANGELOG.md"] = m.group(1) if m else None
    return found


def test_w3_version():
    """W3, V3: the addon version is the same everywhere and looks like SemVer."""
    print("W3 version")
    found = versions()
    want = found["addon/MentorForever/MentorForever.toc"]
    check(want is not None and re.fullmatch(r"\d+\.\d+\.\d+", want) is not None, "V3 core TOC: no SemVer version")
    for where, v in found.items():
        check(v == want, "W3 %s: version %s, core TOC says %s" % (where, v, want))
    print("  version %s in %d places" % (want, len(found)))


def test_w4_generated_headers():
    """W4: generated files name their generator in the header. (Whether they match it: test_locales, test_guides.)"""
    print("W4 generated files")
    for r, tool in GENERATED.items():
        p = ADDON / r
        check(p.exists(), "W4 %s is missing" % r)
        if p.exists():
            head = "\n".join(p.read_text(encoding="utf-8").splitlines()[:5])
            check(tool in head, "W4 %s: header does not name %s" % (r, tool))
        check((ROOT / tool).exists(), "W4 generator %s is missing" % tool)
    for p in sorted(ADDON.glob("MentorForever_Archive/*.lua")):  # archived guide editions
        head = "\n".join(p.read_text(encoding="utf-8").splitlines()[:5])
        check("tools/guides/archive_guide.py" in head, "W4 %s: header does not name the archive tool" % rel(p))


# N · Names -------------------------------------------------------------------------------------------------

def test_n4_guide_ids():
    """N4: built-in guide IDs follow <class>-<spec>-standard."""
    print("N4 guide IDs")
    for p in sorted(ADDON.glob("MentorForever_*/Guide.lua")):
        m = re.search(r'^\s*id\s*=\s*"([^"]+)"', p.read_text(encoding="utf-8"), flags=re.M)
        check(m is not None, "N4 %s: no id" % rel(p))
        if m:
            check(GUIDE_ID.match(m.group(1)) is not None,
                  "N4 %s: id %r does not match <class>-<spec>-standard" % (rel(p), m.group(1)))


# T · Texts -------------------------------------------------------------------------------------------------

GERMAN = re.compile(r"[äöüÄÖÜß]|\b(?:der|die|das|und|nicht|kein|keine|ist|wird|für|mit|noch|Stufe|Lehrer|"
                    r"Begleiter|Fehler|zu prüfen)\b")
# Files whose German strings are intended: German default texts, the per-language AI prompts, language files.
T1_EXEMPT = ("addon/MentorForever/Core/LocaleDefaults.lua", "addon/MentorForever/Core/Prompt.lua")


def test_t1_hardcoded_texts():
    """T1 (rough): no German string literals in core code; visible texts go through ns.L."""
    print("T1 hard-coded texts")
    for p in sorted(list((CORE / "Core").glob("*.lua")) + list((CORE / "UI").glob("*.lua"))):
        if rel(p) in T1_EXEMPT:
            continue
        lines = p.read_text(encoding="utf-8").splitlines()
        code = strip_lua_comments("\n".join(lines)).splitlines()
        for no, line in enumerate(code, 1):
            for lit in re.findall(r'"((?:\\.|[^"\\])*)"|\'((?:\\.|[^\'\\])*)\'', line):
                s = lit[0] or lit[1]
                if GERMAN.search(s) and not opted_out(lines[no - 1], "T1"):
                    check(False, "T1 %s:%d: German text %r outside ns.L" % (rel(p), no, s[:40]))


# Q · Tests -------------------------------------------------------------------------------------------------

def test_q3_one_command():
    """Q3: requirements file exists, and tests/run.py runs every test file."""
    print("Q3 requirements and one command")
    req = ROOT / "tests" / "requirements.txt"
    check(req.exists(), "Q3 tests/requirements.txt is missing")
    if req.exists():
        names = {re.split(r"[=<>~ ]", line.strip())[0].lower() for line in req.read_text().splitlines()
                 if line.strip() and not line.startswith("#")}
        for need in ("lupa", "ruff"):
            check(need in names, "Q3 tests/requirements.txt does not list %s" % need)
    run = (ROOT / "tests" / "run.py").read_text(encoding="utf-8")
    for p in sorted((ROOT / "tests").glob("test_*.py")):
        check(re.search(r"\b%s\b" % p.stem, run) is not None, "Q3 tests/run.py does not run %s" % p.name)


def test_q4_ruff():
    """Q4, F2: Python in tools/ and tests/ passes ruff with the settings in ruff.toml."""
    print("Q4 ruff")
    exe = shutil.which("ruff")
    check(exe is not None, "Q4 ruff is not installed: pip install -r tests/requirements.txt")
    if exe:
        res = subprocess.run([exe, "check", "--quiet", "tools", "tests"], cwd=ROOT, capture_output=True, text=True,
                             check=False)
        check(res.returncode == 0, "Q4 ruff check failed:\n" + (res.stdout + res.stderr).strip()[:2000])


# F · Form --------------------------------------------------------------------------------------------------

def test_f1_lua_form():
    """F1: Lua with spaces, no trailing spaces, at most 120 characters, UTF-8 without BOM, LF line endings."""
    print("F1 Lua form")
    for p in lua_files():
        raw = p.read_bytes()
        r = rel(p)
        check(not raw.startswith(b"\xef\xbb\xbf"), "F1 %s: byte order mark" % r)
        check(b"\r" not in raw, "F1 %s: CR line endings" % r)
        try:
            text = raw.decode("utf-8")
        except UnicodeDecodeError:
            check(False, "F1 %s: not UTF-8" % r)
            continue
        generated = r.removeprefix("addon/") in GENERATED
        data = r.startswith(F1_DATA) or r.endswith("/Guide.lua")
        in_long = long_string_lines(text)
        for no, line in enumerate(text.split("\n"), 1):
            if "\t" in line and no not in in_long:
                check(False, "F1 %s:%d: tab" % (r, no))
            if line != line.rstrip() and no not in in_long:
                check(False, "F1 %s:%d: trailing spaces" % (r, no))
            if len(line) > 120 and not generated and not data and no not in in_long and not opted_out(line, "F1"):
                check(False, "F1 %s:%d: %d characters" % (r, no, len(line)))


def main_part(chk=None):
    """Entry point for tests/run.py: runs all checks and reports each failure through run.py's check()."""
    global check
    if chk is not None:
        check = chk  # noqa: F811
    test_a1_file_header()
    test_w2_game_version()
    test_w3_version()
    test_w4_generated_headers()
    test_n4_guide_ids()
    test_t1_hardcoded_texts()
    test_q3_one_command()
    test_q4_ruff()
    test_f1_lua_form()


if __name__ == "__main__":
    main_part()
    print()
    if FAILS:
        print("%d of %d rule checks failed." % (len(FAILS), COUNT))
        sys.exit(1)
    print("All %d rule checks passed." % COUNT)
