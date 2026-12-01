#!/usr/bin/env python3
"""Erzeugt addon/MentorForever/Locales/<Sprache>.lua aus tools/locales/texts.py.

Aufruf (Mac und Windows gleich, Python 3.9+, ohne Internet):
    python3 tools/locales/build_locales.py           # Dateien schreiben
    python3 tools/locales/build_locales.py --check   # nur prüfen, ob sie aktuell sind
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
OUT_DIR = os.path.join(ROOT, "addon", "MentorForever", "Locales")
sys.path.insert(0, HERE)
import texts  # noqa: E402

LANG_NAMES = {
    "deDE": "Deutsch", "enUS": "Englisch", "frFR": "Französisch", "esES": "Spanisch (Spanien)",
    "esMX": "Spanisch (Lateinamerika)", "ptBR": "Portugiesisch (Brasilien)", "ruRU": "Russisch",
}


def load_gs():
    with open(os.path.join(HERE, "globalstrings.json"), encoding="utf-8") as f:
        return json.load(f)


def lua_string(s):
    out = ['"']
    for ch in s:
        if ch == "\\":
            out.append("\\\\")
        elif ch == '"':
            out.append('\\"')
        elif ch == "\n":
            out.append("\\n")
        elif ch == "\r":
            out.append("\\r")
        else:
            out.append(ch)
    out.append('"')
    return "".join(out)


def value_for(entry, lang, gs):
    if entry["gs"]:
        return gs["strings"][entry["gs"]][lang]
    return entry["texts"][lang]


def comment_for(entry, lang):
    parts = []
    if entry["gs"]:
        parts.append("GlobalStrings " + entry["gs"])
    elif entry["uses"]:
        parts.append("Begriffe: " + ", ".join(entry["uses"]))
    if lang in entry["check"]:
        parts.append("zu prüfen")
    return ("  -- " + "; ".join(parts)) if parts else ""


def render(lang, gs):
    lines = [
        "-- Mentor Forever: Oberflächentexte %s (%s)" % (LANG_NAMES[lang], lang),
        "-- ERZEUGT von tools/locales/build_locales.py aus tools/locales/texts.py.",
        "-- Nicht von Hand ändern, sondern texts.py anpassen und neu erzeugen.",
        "-- Spielbegriffe: Blizzard GlobalStrings, WoW Forever %s (wago.tools)." % gs["build"],
        "-- Zauber-, Talent-, Gegenstands-, Klassen- und Zonennamen kommen zur Laufzeit aus dem Spiel.",
        "",
        "local _, ns = ...",
        'local L = ns.NewLocale("%s")' % lang,
    ]
    for title, entries in texts.SECTIONS:
        lines.append("")
        lines.append("-- " + title)
        for e in entries:
            lines.append("L.%s = %s%s" % (e["key"], lua_string(value_for(e, lang, gs)), comment_for(e, lang)))
    lines.append("")
    return "\n".join(lines)


def main():
    check = "--check" in sys.argv
    gs = load_gs()
    stale = []
    for lang in texts.LANGS:
        path = os.path.join(OUT_DIR, lang + ".lua")
        content = render(lang, gs)
        old = None
        if os.path.exists(path):
            with open(path, encoding="utf-8") as f:
                old = f.read()
        if old != content:
            stale.append(lang)
            if not check:
                os.makedirs(OUT_DIR, exist_ok=True)
                with open(path, "w", encoding="utf-8", newline="\n") as f:
                    f.write(content)
    if check:
        if stale:
            print("Veraltet, bitte build_locales.py ausführen: " + ", ".join(stale))
            return 1
        print("Alle Sprachdateien sind aktuell.")
        return 0
    print("Geschrieben: " + (", ".join(stale) if stale else "nichts, alles aktuell"))
    return 0


if __name__ == "__main__":
    sys.exit(main())
