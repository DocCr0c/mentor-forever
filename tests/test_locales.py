#!/usr/bin/env python3
"""Prüft die Sprachdateien von Mentor Forever außerhalb des Spiels.

Aufruf (Mac und Windows gleich):  pip install lupa  ;  python3 tests/test_locales.py
Läuft auch über tests/run.py, wenn dieser test_*.py-Dateien einsammelt.

Geprüft wird:
- alle Dateien in Locales/ laden in Lua 5.1 ohne Fehler,
- die erzeugten Dateien passen zu tools/locales/texts.py (nichts von Hand geändert),
- jede Sprache hat genau die Schlüssel von Deutsch, kein Text ist leer,
- Platzhalter (%s, %d) stimmen in Art und Reihenfolge mit Deutsch überein,
- kein einzelnes "|" (Steuerzeichen des Spiels) außer Farbcodes aus GlobalStrings,
- Begriffe mit gs= stimmen mit dem GlobalStrings-Auszug überein, uses= existieren dort,
- Rückfall: aktive Sprache -> Englisch (außer bei Deutsch) -> Deutsch -> ns.LDefaults
  -> (bei Deutsch) Englisch -> Schlüssel,
- Sprachwahl "auto" nach GetLocale(), Umschalten und Rückruf.
"""
import json
import os
import re
import subprocess
import sys
import unittest

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LOC_DIR = os.path.join(ROOT, "addon", "MentorForever", "Locales")
TOOLS = os.path.join(ROOT, "tools", "locales")
sys.path.insert(0, TOOLS)
import texts  # noqa: E402

try:
    from lupa.lua51 import LuaRuntime
except ImportError:  # pragma: no cover
    print("lupa fehlt: pip install lupa")
    raise

FILES = ["Locales.lua"] + [l + ".lua" for l in texts.LANGS]
SPEC = re.compile(r"%(%|[-+ #0]*\d*(?:\.\d+)?[sdifgxXc])")


def read(name):
    with open(os.path.join(LOC_DIR, name), encoding="utf-8") as f:
        return f.read()


def load_addon(client_locale="deDE"):
    """Lädt die Dateien wie das Spiel: jede bekommt (Addonname, Namensraum) als ...)."""
    lua = LuaRuntime(unpack_returned_tuples=True)
    lua.execute('function GetLocale() return %s end' % json.dumps(client_locale))
    ns = lua.table()
    for name in FILES:
        chunk = lua.eval('function(src, name) return assert(loadstring(src, "@" .. name)) end')(read(name), name)
        chunk("MentorForever", ns)
    return lua, ns


def specs(s):
    return [m for m in SPEC.findall(s) if m != "%"]


class LocaleFiles(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.lua, cls.ns = load_addon()
        cls.tables = {l: dict(cls.ns.Locales[l].items()) for l in texts.LANGS}
        with open(os.path.join(TOOLS, "globalstrings.json"), encoding="utf-8") as f:
            cls.gs = json.load(f)

    def test_generated_files_are_current(self):
        r = subprocess.run([sys.executable, os.path.join(TOOLS, "build_locales.py"), "--check"],
                           capture_output=True, text=True)
        self.assertEqual(r.returncode, 0, r.stdout + r.stderr)

    def test_same_keys_everywhere(self):
        base = set(self.tables["deDE"])
        self.assertGreater(len(base), 50)
        for lang in texts.LANGS:
            with self.subTest(lang=lang):
                self.assertEqual(set(self.tables[lang]), base)

    def test_no_empty_texts(self):
        for lang, t in self.tables.items():
            for key, value in t.items():
                with self.subTest(lang=lang, key=key):
                    self.assertTrue(isinstance(value, str) and value.strip(), "leer")

    def test_placeholders_match_german(self):
        for lang in texts.LANGS:
            for key, de in self.tables["deDE"].items():
                with self.subTest(lang=lang, key=key):
                    self.assertEqual(specs(self.tables[lang][key]), specs(de))

    def test_placeholders_work_in_lua(self):
        fmt = self.lua.eval("function(s, ...) return string.format(s, ...) end")
        for lang in texts.LANGS:
            for key, value in self.tables[lang].items():
                args = [7 if s.endswith("d") else "X" for s in specs(value)]
                with self.subTest(lang=lang, key=key):
                    fmt(value, *args)

    def test_no_stray_pipes(self):
        gs_keys = {e["key"] for _, es in texts.SECTIONS for e in es if e["gs"]}
        for lang, t in self.tables.items():
            for key, value in t.items():
                if key in gs_keys:
                    continue
                with self.subTest(lang=lang, key=key):
                    self.assertNotIn("|", value)

    def test_globalstrings_terms(self):
        strings = self.gs["strings"]
        self.assertEqual(self.gs["build"], texts.BUILD)
        for _, entries in texts.SECTIONS:
            for e in entries:
                for k in ([e["gs"]] if e["gs"] else []) + e["uses"]:
                    with self.subTest(key=e["key"], gs=k):
                        self.assertIn(k, strings)
                        self.assertEqual(set(strings[k]), set(texts.LANGS))
                if e["gs"]:
                    for lang in texts.LANGS:
                        with self.subTest(key=e["key"], lang=lang):
                            self.assertEqual(self.tables[lang][e["key"]], strings[e["gs"]][lang])

    def test_keys_are_upper_snake(self):
        for key in self.tables["deDE"]:
            with self.subTest(key=key):
                self.assertRegex(key, r"^[A-Z][A-Za-z0-9_]*$")


class Fallback(unittest.TestCase):
    def setUp(self):
        self.lua, self.ns = load_addon("deDE")
        # Testeintrag nur in bestimmten Sprachen, um die Kette sichtbar zu machen
        L = self.ns.Locales
        L.deDE["T_DE"] = "de"
        L.enUS["T_EN"] = "en"
        L.deDE["T_BOTH"] = "de"
        L.enUS["T_BOTH"] = "en"

    def get(self, key):
        return self.ns.L[key]

    def test_auto_uses_client_language(self):
        for client, expected in [("deDE", "deDE"), ("enUS", "enUS"), ("enGB", "enUS"),
                                 ("frFR", "frFR"), ("esMX", "esMX"), ("ptPT", "ptBR"),
                                 ("ruRU", "ruRU"), ("koKR", "enUS"), ("itIT", "enUS")]:
            with self.subTest(client=client):
                _, ns = load_addon(client)
                self.assertEqual(ns.GetLanguage(), expected)
                self.assertEqual(ns.GetLanguageSetting(), "auto")

    def test_german_falls_back_to_german_not_english(self):
        self.ns.SetLanguage("deDE")
        self.assertEqual(self.get("T_BOTH"), "de")
        # LDefaults (deutsch) kommt vor Englisch; Englisch nur noch vor dem nackten Schlüssel
        self.ns.LDefaults = self.lua.table_from({"T_BOTH": "kern", "T_EN": "kern"})
        self.assertEqual(self.get("T_BOTH"), "de")
        self.assertEqual(self.get("T_EN"), "kern")
        self.ns.LDefaults = None
        self.assertEqual(self.get("T_EN"), "en")

    def test_other_language_falls_back_to_english_then_german(self):
        self.ns.SetLanguage("frFR")
        self.assertEqual(self.get("T_BOTH"), "en")
        self.assertEqual(self.get("T_DE"), "de")
        self.assertEqual(self.get("ADDON_NAME"), "Mentor Forever")

    def test_ldefaults_read_at_runtime_then_key(self):
        self.ns.SetLanguage("frFR")
        self.assertEqual(self.get("T_NEW"), "T_NEW")
        self.ns.LDefaults = self.lua.table_from({"T_NEW": "neu"})
        self.assertEqual(self.get("T_NEW"), "neu")
        missing = list(self.ns.GetMissingTexts().values())
        self.assertIn("T_NEW", missing)

    def test_switch_and_callback(self):
        seen = []
        wrap = self.lua.eval("function(f) return function(code) f(code) end end")
        self.ns.OnLanguageChanged(wrap(lambda code: seen.append(code)))
        self.assertEqual(self.ns.SetLanguage("ruRU"), "ruRU")
        self.assertEqual(self.get("WINDOW_TAB_MACROS"), "Макросы")
        self.ns.SetLanguage("ruRU")  # keine Änderung, kein zweiter Rückruf
        self.assertEqual(self.ns.SetLanguage("auto"), "deDE")
        self.assertEqual(self.get("WINDOW_TAB_MACROS"), "Makros")
        self.assertEqual(self.ns.SetLanguage("xxXX"), "deDE")
        self.assertEqual(self.ns.GetLanguageSetting(), "auto")
        self.assertEqual(seen, ["ruRU", "deDE"])

    def test_language_list(self):
        langs = [dict(v.items()) for v in self.ns.GetLanguages().values()]
        self.assertEqual([x["code"] for x in langs], texts.LANGS)
        self.assertTrue(all(x["name"] for x in langs))

    def test_l_is_read_only(self):
        with self.assertRaises(Exception):
            self.lua.eval("function(L) L.FOO = 1 end")(self.ns.L)


if __name__ == "__main__":
    unittest.main(verbosity=1)
