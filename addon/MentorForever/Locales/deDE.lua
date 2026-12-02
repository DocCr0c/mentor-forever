-- Mentor Forever: Oberflächentexte Deutsch (deDE)
-- ERZEUGT von tools/locales/build_locales.py aus tools/locales/texts.py.
-- Nicht von Hand ändern, sondern texts.py anpassen und neu erzeugen.
-- Spielbegriffe: Blizzard GlobalStrings, WoW Forever 1.60.1.71139 (wago.tools).
-- Zauber-, Talent-, Gegenstands-, Klassen- und Zonennamen kommen zur Laufzeit aus dem Spiel.

local _, ns = ...
local L = ns.NewLocale("deDE")

-- Allgemein
L.ADDON_NAME = "Mentor Forever"
L.ADDON_NOTES = "Dein Guide im Spiel: Stufe, Lehrer, Talente und Makros"  -- Begriffe: TUTORIAL_TITLE14, TALENTS, MACROS
L.ADDON_LOADED = "Mentor Forever %s ist geladen. Öffne den Guide mit /mentor oder /mf."
L.UNKNOWN = "Unbekannt"  -- GlobalStrings UNKNOWN
L.YES = "Ja"  -- GlobalStrings YES
L.NO = "Nein"  -- GlobalStrings NO
L.NONE = "Nichts"  -- GlobalStrings NONE
L.ALL = "Alle"  -- GlobalStrings ALL

-- Befehle
L.SLASH_UNKNOWN = "Unbekannter Befehl: %s"  -- Begriffe: UNKNOWN, COMMAND
L.DEBUG_ON = "Prüfmeldungen sind an."
L.DEBUG_OFF = "Prüfmeldungen sind aus."
L.DEBUG_MISSING_TEXTS = "Fehlende Texte in %s: %d"

-- Kampf und Module
L.COMBAT_BLOCKED = "Während eines Kampfes ist das nicht möglich!"  -- GlobalStrings ERR_NOT_IN_COMBAT
L.COMBAT_BANNER = "Im Kampf: Die Anzeige bleibt, Knöpfe sind bis zum Kampfende gesperrt."  -- Begriffe: COMBAT
L.COMBAT_QUEUED = "Wird nach dem Kampf ausgeführt."  -- Begriffe: COMBAT
L.MODULE_MISSING = "Das Modul %s fehlt. Installiere Mentor Forever bitte neu."  -- Begriffe: ADDON_MISSING
L.MODULE_LOAD_FAILED = "Das Modul %s ließ sich nicht laden (%s)."

-- Guide-Fenster
L.WINDOW_MOVE_HINT = "Zum Verschieben am Titel ziehen"  -- Begriffe: DRAG_MODEL
L.WINDOW_RESIZE_HINT = "Ziehen, um die Größe zu ändern"  -- Begriffe: DRAG_MODEL
L.TAB_ROTATION = "Rotation"
L.TAB_RAID = "Schlachtzug"  -- GlobalStrings RAID
L.TAB_GUIDES = "Guides"

-- Stufe und Stufen-Karte
L.LEVEL_REQUIRES = "Benötigt Stufe %d"  -- GlobalStrings ITEM_MIN_LEVEL
L.LEVEL_RANGE = "Stufe %d bis %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.LEVEL_NEXT = "Nächste Stufe: %s"
L.ROW_TALENT = "Talent"  -- GlobalStrings TALENT
L.ROW_TRAINER = "Lehrer"  -- Begriffe: TUTORIAL_TITLE14, MINIMAP_TRACKING_TRAINER_CLASS
L.ROW_MACROS = "Makros"  -- GlobalStrings MACROS

-- Knöpfe
L.BTN_SET_POINT = "Punkt setzen"  -- Begriffe: BONUS_TALENTS
L.BTN_SET_DUE = "Fällige Punkte setzen (%d)"  -- Begriffe: BONUS_TALENTS
L.BTN_VIEW = "Ansehen"
L.BTN_FIND_TRAINER = "Lehrer finden"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.BTN_FIND_PET_TRAINER = "Tierausbilder finden"  -- Begriffe: PETS; zu prüfen
L.BTN_LEARN_RECOMMENDED = "Empfohlenes erlernen"  -- Begriffe: LEARN, VIDEO_OPTIONS_RECOMMENDED
L.BTN_IMPORT = "Importieren"  -- GlobalStrings HUD_EDIT_MODE_IMPORT_LAYOUT
L.BTN_CANCEL = "Abbrechen"  -- GlobalStrings CANCEL
L.BTN_RESET = "Zurücksetzen"  -- GlobalStrings RESET

-- Status (Rahmenfarben)
L.STATUS_LEARNED = "Erlernt"  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.STATUS_NEXT_STEP = "Nächster Schritt"
L.STATUS_CATCHUP = "Nachholen"
L.STATUS_OPTIONAL = "Optional"  -- Begriffe: OPTIONAL
L.STATUS_SKIP = "Überspringen"  -- GlobalStrings RENOWN_LEVEL_UP_SKIP_BUTTON
L.STATUS_UNAVAILABLE = "Nicht verfügbar"  -- Begriffe: UNAVAILABLE
L.STATUS_DONE = "Erledigt"  -- Begriffe: DONE
L.STATUS_DETECTED = "erkannt"
L.STATUS_CHECK_INGAME = "im Spiel prüfen"
L.STATUS_OTHER_CLASS = "andere Klasse"  -- Begriffe: CLASS

-- Nachholen
L.CATCHUP_SUMMARY = "Bis Stufe %d: %d offen, %d erledigt"
L.CATCHUP_OLDEST_FIRST = "älteste zuerst"
L.CATCHUP_NOT_IN_SPELLBOOK = "fehlt im Zauberbuch"  -- Begriffe: SPELLBOOK
L.CATCHUP_MARK = "Abhaken"
L.CATCHUP_UNMARK = "Haken entfernen"

-- Talente
L.TALENT_RANK = "Rang %d/%d"  -- GlobalStrings TOOLTIP_TALENT_RANK
L.TALENT_UNSPENT = "Unverteilte Talentpunkte: %s"  -- GlobalStrings UNSPENT_TALENT_POINTS
L.TALENT_POINTS = "Talentpunkte"  -- GlobalStrings BONUS_TALENTS
L.TALENT_DUE = "Fällig: %s"
L.TALENT_PLAN_LEVELING = "Leveln"  -- Begriffe: PLAYER_LEVEL_UP
L.TALENT_PLAN_RAID = "Schlachtzug"  -- GlobalStrings RAID
L.TALENT_CONFIRM_HINT = "Bestätige die Punkte danach im Talentfenster."  -- Begriffe: TALENTS
L.TALENT_RESPEC_HINT = "Talente verlernen geht nur beim Lehrer deiner Klasse."  -- Begriffe: CONFIRM_TALENT_WIPE_1, MINIMAP_TRACKING_TRAINER_CLASS
L.TALENT_DUAL_SPEC = "Duale Spezialisierung"  -- GlobalStrings LEVEL_UP_DUALSPEC
L.TALENT_SPEC_PRIMARY = "Primär"  -- GlobalStrings DUAL_SPEC_PRIMARY
L.TALENT_SPEC_SECONDARY = "Sekundär"  -- GlobalStrings DUAL_SPEC_SECONDARY

-- Lehrer
L.TRAINER_CLASS = "Lehrer für eine Klasse"  -- GlobalStrings MINIMAP_TRACKING_TRAINER_CLASS
L.TRAINER_PET = "Tierausbilder"  -- Begriffe: PETS, TRAINING_POINTS_LABEL; zu prüfen
L.TRAINER_STABLE = "Stallmeister"  -- GlobalStrings MINIMAP_TRACKING_STABLEMASTER
L.TRAINER_NOTHING = "Beim Lehrer gibt es nichts Neues."  -- Begriffe: TUTORIAL_TITLE14
L.TRAINER_ONLY_OPTIONAL = "Beim Lehrer ist nur Optionales dabei."  -- Begriffe: TUTORIAL_TITLE14, TOOLTIP_TALENT_RANK, OPTIONAL
L.TRAINER_WAYPOINT_SET = "Ziel gesetzt: %s"  -- Begriffe: MAP_PIN
L.TRAINER_NONE_ON_CONTINENT = "Auf diesem Kontinent ist kein passender Lehrer bekannt. Der nächste ist in %s."  -- Begriffe: CONTINENT
L.TRAINER_NONE_KNOWN = "Für deine Klasse und Fraktion ist noch kein Lehrer bekannt."  -- Begriffe: CLASS, FACTION
L.TRAINER_SAVED = "Lehrer gemerkt: %s"
L.TRAINER_UNVERIFIED = "Ort noch nicht im Spiel bestätigt"
L.TRAINER_FIND_LEFT = "Linksklick: nächsten Klassenlehrer auf der Karte markieren"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS, MAP_PIN
L.TRAINER_FIND_RIGHT = "Rechtsklick: nächsten Tierausbilder markieren"  -- zu prüfen
L.TRAINER_FOUND = "Nächster Lehrer: %s, %s, %d Meter entfernt."
L.TALENT_WORD_NEXT = "Jetzt"
L.TALENT_TIP_NEXT = "Laut Guide als Nächstes: Rang %d von %d."
L.TALENT_TIP_CATCHUP = "Laut Guide fällig seit Stufe %d: Rang %d von %d."
L.TALENT_TIP_LATER = "Laut Guide Rang %d ab Stufe %d (insgesamt %d)."
L.TALENT_TIP_DONE = "Laut Guide fertig (%d Ränge)."
L.TALENT_TIP_NOT_IN_GUIDE = "Kommt in deinem Guide nicht vor."
L.ROUTE_FOUND = "Nächster Lehrer: %s, %s."
L.ROUTE_HEADER = "So kommst du hin (die Markierung zeigt immer auf den nächsten Schritt):"  -- Begriffe: MAP_PIN
L.ROUTE_BOAT = "%s: Schiff nach %s nehmen."
L.ROUTE_ZEPPELIN = "%s: Zeppelin nach %s nehmen."
L.ROUTE_SKYCUTTER = "%s: mit dem Luftschiff nach %s fliegen."  -- zu prüfen
L.ROUTE_TRAM = "%s: Tiefenbahn nach %s nehmen."
L.ROUTE_PORTAL = "%s: in den großen Baum gehen und das leuchtende Portal nach %s nehmen."
L.ROUTE_LAST = "Zum Lehrer gehen: %s"
L.ROUTE_NEXT = "Nächster Schritt: %s"
L.TRAINER_NONE_PET = "Für deine Fraktion ist noch kein Tierausbilder bekannt."  -- Begriffe: FACTION; zu prüfen
L.TRAINER_PET_ONLY_HUNTER = "Tierausbilder gibt es nur für Jäger."  -- zu prüfen
L.TRAINER_ERR_COMBAT = "Im Kampf kann Mentor Forever keine Lehrer suchen. Versuch es danach noch einmal."  -- Begriffe: COMBAT
L.TRAINER_ERR_DATA = "Die Lehrerdaten fehlen. Ist das Addon „Mentor Forever – Daten“ installiert und aktiv?"  -- Begriffe: ADDON_LIST
L.TRAINER_LEARNED_COUNT = "Erlernt: %d"  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.TRAINER_NOT_ENOUGH_MONEY = "Nicht genug Geld für alles Empfohlene. Es fehlen %s."  -- Begriffe: ERR_NOT_ENOUGH_MONEY, VIDEO_OPTIONS_RECOMMENDED
L.TRAINER_LEVEL_SHORT = "Stufe %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_LEARN = "Laut Guide auf Stufe %d erlernen."  -- Begriffe: LEARN, UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_CATCHUP = "Nachholen: Laut Guide schon auf Stufe %d."  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_OPTIONAL = "Optional ab Stufe %d, wenn Geld übrig ist."  -- Begriffe: OPTIONAL, UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_SKIP = "Der Guide lässt das aus."  -- Begriffe: RENOWN_LEVEL_UP_SKIP_BUTTON
L.TRAINER_TIP_LEARNED = "Schon erlernt."  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.TRAINER_TIP_LOCKED = "Noch gesperrt. Laut Guide: %s ab Stufe %d."  -- Begriffe: UNAVAILABLE, UNIT_LEVEL_TEMPLATE
L.TRAINER_LEARN_RECOMMENDED_HINT = "Erlernt alles, was der Guide bis zu deiner Stufe empfiehlt, soweit Geld oder Ausbildungspunkte reichen. Optionales und Übersprungenes bleibt liegen."  -- Begriffe: LEARN, VIDEO_OPTIONS_RECOMMENDED, TRAINING_POINTS_LABEL
L.TRAINER_COST = "Kosten:"  -- GlobalStrings COSTS_LABEL
L.TRAINER_POINTS_AMOUNT = "%s TP"  -- GlobalStrings TRAINING_POINTS_ABBREV
L.TRAINER_NOT_ENOUGH_POINTS = "Nicht genug Ausbildungspunkte für alles Empfohlene. Es fehlen %s."  -- Begriffe: SPELL_FAILED_TRAINING_POINTS, TRAINING_POINTS_LABEL, VIDEO_OPTIONS_RECOMMENDED
L.TRAINER_BUYING = "Wird erlernt: %s"  -- Begriffe: LEARN

-- Makros
L.MACRO_UPDATED = "Makro aktualisiert: %s"  -- Begriffe: MACRO
L.MACRO_SLOTS = "Belegt: %d von %d Charakter-Makros"  -- Begriffe: CHARACTER_SPECIFIC_MACROS, MACROS
L.MACRO_REPLACES = "ersetzt %s"  -- Begriffe: REPLACE

-- Import
L.IMPORT_TITLE = "Guide importieren"  -- Begriffe: HUD_EDIT_MODE_IMPORT_LAYOUT
L.IMPORT_CHECK = "Prüfen"
L.IMPORT_DELETE_CONFIRM = "Guide %s wirklich löschen? Dein Fortschritt dazu geht verloren."  -- Begriffe: DELETE

-- Guide-Liste
L.GUIDES_AUTO_SELECTED = "automatisch gewählt für %s"
L.GUIDE_BY = "von %s"
L.GUIDE_UPDATED = "Stand: %s"

-- Optionen
L.SETTINGS_LANGUAGE = "Sprache"  -- GlobalStrings LANGUAGE
L.SETTINGS_LANGUAGE_AUTO = "Automatisch (Spielsprache)"  -- Begriffe: LANGUAGE
L.SETTINGS_LANGUAGE_NOTE = "Namen von Zaubern, Talenten und Gegenständen erscheinen immer in der Sprache deines Spiels."  -- Begriffe: SPELLS, TALENTS
L.SETTINGS_MINIMAP = "Knopf an der Minikarte anzeigen"  -- Begriffe: MINIMAP_LABEL, SHOW
L.SETTINGS_LEVEL_CARD = "Stufen-Karte beim Aufstieg zeigen"  -- Begriffe: PLAYER_LEVEL_UP, SHOW
L.SETTINGS_TALENT_HIGHLIGHT = "Nächsten Talentpunkt im Talentfenster hervorheben"  -- Begriffe: BONUS_TALENTS
L.SETTINGS_TRAINER_COLORS = "Lehrerfenster nach dem Guide einfärben"  -- Begriffe: TUTORIAL_TITLE14
L.SETTINGS_TALENT_COLORS = "Talentfenster nach dem Guide markieren"  -- Begriffe: TALENTS
L.SETTINGS_TOMTOM = "TomTom für Wegpunkte nutzen, wenn installiert"
L.SETTINGS_MAP_TAMING = "Zähm-Orte auf der Weltkarte zeigen (Jäger)"  -- Begriffe: WORLD_MAP, NOT_TAMEABLE

-- Karte und Zähm-Orte
L.MAP_PIN_TAMEABLE = "Zähmbar: %s"  -- Begriffe: NOT_TAMEABLE, PET_SPELLS_TEMPLATE
L.MAP_PIN_ABILITIES = "|cffffd200Begleiterfähigkeiten:|r %s"  -- GlobalStrings PET_SPELLS_TEMPLATE
L.MAP_PIN_LEVEL = "Stufe %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.MAP_PIN_TOO_HIGH = "Zähmbar ab Stufe %d"  -- Begriffe: NOT_TAMEABLE, UNIT_LEVEL_TEMPLATE
L.MAP_PIN_WAYPOINT_FAILED = "Das Ziel ließ sich nicht setzen."  -- Begriffe: MAP_PIN
L.MAP_PIN_TRAINER = "Lehrer: %s"  -- Begriffe: TUTORIAL_TITLE14
L.MAP_FILTER_TAMING = "Zähm-Orte"  -- Begriffe: TAMEABLE
L.MAP_PIN_CLICK = "Klicken setzt das Ziel"
L.MAP_PIN_FAILED = "Auf dieser Karte lässt sich keine Kartenmarkierung setzen."  -- Begriffe: MAP_PIN

-- Zähmen: besondere Tiere (Reiter im Fenster, nur Jäger)
L.WINDOW_TAB_TAMING = "Zähmen"  -- Begriffe: TAMEABLE
L.TAMING_INTRO = "Besondere Tiere zum Zähmen: seltene Tiere, ungewöhnliches Aussehen und besondere Fähigkeiten. Fahre mit der Maus über ein Tier, um es in 3D zu sehen. „Ziel setzen“ markiert den nächsten Ort."  -- Begriffe: TAMEABLE, MAP_LEGEND_RARE, ABILITIES
L.TAMING_VIEW_LEARN = "Fähigkeiten lernen"  -- Begriffe: ABILITIES, PET_SPELLS_TEMPLATE
L.TAMING_VIEW_SPECIAL = "Besondere Tiere"
L.TAMING_LEARN_INTRO = "Höhere Ränge vieler Begleiter-Fähigkeiten gibt es durch Zähmen. Hier steht je Fähigkeit der beste Rang für deine Stufe und der nächste, jeweils mit einem Tier, das ihn beibringt. Fahre mit der Maus darüber, um das Tier in 3D zu sehen; „Ziel setzen“ markiert seinen Ort."  -- Begriffe: PET_SPELLS_TEMPLATE, TAMEABLE
L.PET_LEARN_NOW = "Bester Rang für deine Stufe"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_LEARN_NEXT = "Nächster Rang"  -- Begriffe: NEXT
L.PET_RANK_FROM_LEVEL = "Ab Stufe %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_BEST_TAMER = "Empfohlenes Tier: %s, %s"
L.TAMING_NOW = "Jetzt zähmbar"  -- Begriffe: TAMEABLE
L.TAMING_LATER = "Ab höherer Stufe"  -- Begriffe: PETTAME_TOOHIGHLEVEL
L.TAMING_TAG_RARE = "Selten"  -- GlobalStrings MAP_LEGEND_RARE
L.TAMING_TAG_RAREELITE = "Selten - Elite"  -- GlobalStrings MAP_LEGEND_RAREELITE
L.TAMING_TAG_ELITE = "Elite"  -- GlobalStrings ELITE
L.TAMING_TAG_EXOTIC = "Zähmbar (Exotisch)"  -- GlobalStrings TAMEABLE_EXOTIC
L.TAMING_TAG_LOOK = "Besonderes Aussehen"
L.TAMING_TAG_ABILITY = "Besondere Fähigkeit"  -- Begriffe: ABILITIES, SPECIAL
L.TAMING_TAG_NEW = "Neu in Forever"  -- Begriffe: NEW
L.TAMING_EMPTY = "Für deine Fraktion sind noch keine besonderen Tiere eingetragen."  -- Begriffe: FACTION
L.TAMING_ERR_COMBAT = "Im Kampf kann Mentor Forever die Zähm-Daten nicht laden. Öffne den Reiter danach noch einmal."
L.TAMING_PREVIEW_WAIT = "Das 3D-Modell erscheint, sobald das Spiel das Tier kennt."  -- Begriffe: MODEL
L.BTN_WAYPOINT = "Ziel setzen"  -- Begriffe: MAP_PIN
L.TAMING_ONLY_HUNTER = "Zähmen können nur Jäger."  -- Begriffe: PETTAME_UNITSCANTTAME
L.TAMING_TAB_OFF = "Der Reiter „Zähmen“ ist in den Optionen von Mentor Forever ausgeschaltet."
L.SETTINGS_TAMING_TAB = "Reiter „Zähmen“ mit besonderen Tieren im Fenster (Jäger)"

-- Kern: Fenster
L.WINDOW_TITLE = "Mentor Forever"
L.WINDOW_HEADER = "Stufe %d · %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.WINDOW_TAB_NOW = "Jetzt"
L.WINDOW_TAB_LEVELS = "Stufen"  -- Begriffe: GUILD_RECRUITMENT_LEVEL
L.WINDOW_TAB_MACROS = "Makros"  -- GlobalStrings MACROS
L.WINDOW_TAB_TIPS = "Tipps"
L.WINDOW_CATCHUP = "Nachholen"
L.WINDOW_PET_WAITING = "Wartet auf deinen Begleiter"  -- Begriffe: PETS
L.WINDOW_NEXT = "Als Nächstes"  -- Begriffe: NEXT
L.WINDOW_TIP = "Tipp"
L.WINDOW_SETTINGS = "Optionen"  -- GlobalStrings SETTINGS
L.WINDOW_ALL_DONE = "Alles erledigt bis Stufe %d."
L.WINDOW_NO_GUIDE = "Für deine Klasse gibt es noch keinen Guide. In den Optionen kannst du einen importieren oder dir einen erstellen lassen."  -- Begriffe: SETTINGS, CLASS
L.WINDOW_MODULE_OFF = "Das Modul %s ist ausgeschaltet. Schalte es in der Addon-Liste ein und lade die Oberfläche neu."  -- Begriffe: ADDON_LIST, ADDON_DISABLED, RELOADUI
L.WINDOW_UNKNOWN_HINT = "Das Spiel gibt dazu keine Auskunft. Prüfe es selbst."
L.CLOSE = "Schließen"  -- GlobalStrings CLOSE
L.RESET_DONE = "Fenstergröße und -position zurückgesetzt."  -- Begriffe: RESET
L.COPY_TITLE = "Text kopieren"  -- Begriffe: MENU_EDIT_COPY
L.COPY_HINT = "Der Text ist markiert. Strg+C kopiert ihn (am Mac Cmd+C)."  -- Begriffe: MENU_EDIT_COPY
L.DEBUG_TITLE = "Mentor Forever – Fehlersuche"
L.SPELL_LOADING = "Zauber %d (lädt)"  -- Begriffe: SPELLS
L.SLASH_HELP = "Befehle: /mentor (Fenster), /mentor import, /mentor optionen, /mentor talente, /mentor lehrer, /mentor tierlehrer, /mentor zaehmen, /mentor feedback, /mentor debug, /mentor reset. Kurzform: /mf"  -- Begriffe: COMMAND

-- Kern: Stufe und Aufgaben
L.LEVEL_HEADER = "Stufe %d"  -- GlobalStrings UNIT_LEVEL_TEMPLATE
L.LEVEL_CURRENT = "deine Stufe"
L.LEVEL_TALENT = "Talent: %s %d/%d"  -- Begriffe: TALENT, TOOLTIP_TALENT_RANK
L.LEVELUP_SUMMARY = "Stufe %d: %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.LEVELUP_TALENT = "Talentpunkt in %s"  -- Begriffe: BONUS_TALENTS
L.LEVELUP_TRAINER = "beim Lehrer %s"  -- Begriffe: TUTORIAL_TITLE14
L.LEVELUP_MACRO = "Makro %s"  -- Begriffe: MACRO
L.LEVELUP_NOTHING = "nichts Neues"
L.TASK_TALENT = "Talentpunkt: %s %d/%d"  -- Begriffe: BONUS_TALENTS
L.TASK_TRAINER = "Beim Lehrer erlernen"  -- Begriffe: LEARN, TUTORIAL_TITLE14
L.TASK_PET = "Beim Tierausbilder erlernen"  -- Begriffe: LEARN, PETS; zu prüfen
L.WINDOW_PET_UNKNOWN_HINT = "Beim Tierausbilder zahlst du mit Geld. Was du schon gekauft hast, erkennt Mentor dort, auch an den Voraussetzungen höherer Ränge."  -- Begriffe: PETS, ERR_NOT_ENOUGH_MONEY; zu prüfen
L.TASK_PET_TEACH = "Dem Begleiter beibringen"  -- Begriffe: PETS
L.PET_TEACH_HINT = "Gekauft. Öffne im Zauberbuch die Wildtierausbildung und bring es deinem Begleiter bei; das kostet seine Ausbildungspunkte."  -- Begriffe: TRAINING_POINTS_LABEL, PETS; zu prüfen
L.PET_PREFIX = "Begleiterfähigkeit"  -- Begriffe: PET_SPELLS_TEMPLATE, PETS
L.PET_FROM_TRAINER = "Beim Tierausbilder"  -- Begriffe: PETS; zu prüfen
L.PET_FROM_TAMING = "Durch Zähmen: %s"  -- Begriffe: NOT_TAMEABLE
L.PET_TAMER = "%s (%s, Stufe %s)"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_FROM_TAMING_NONE = "Durch Zähmen (kein Tier mit bekanntem Ort)"  -- Begriffe: NOT_TAMEABLE
L.PET_LEVEL_TP = "Begleiter ab Stufe %d, %d Ausbildungspunkte"  -- Begriffe: PETS, UNIT_LEVEL_TEMPLATE, TRAINING_POINTS_LABEL
L.PET_WAIT_LEVEL = "Ab Begleiterstufe %d. Dein Begleiter ist Stufe %d."  -- Begriffe: PETS, UNIT_LEVEL_TEMPLATE
L.PET_CALL_HINT = "Ruf deinen Begleiter, damit Mentor seine Stufe sieht. Noch keiner? Dann zähm zuerst ein Tier."  -- Begriffe: PETS
L.PET_ONLY_FAMILIES = "Nur: %s"
L.PET_NOT_FAMILIES = "Alle außer: %s"
L.PET_CHECK = "Stufe zu prüfen: die Quellen weichen ab"
L.TASK_MACRO = "Makro anlegen: %s"  -- Begriffe: MACRO
L.TASK_MACRO_PLACE = "Makro auf die Leiste legen: %s"  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.MACRO_PICKUP = "Auf Leiste ziehen"  -- Begriffe: ACTIONBARS_LABEL
L.MACRO_PICKUP_HINT = "Klicken: Das Makro hängt am Mauszeiger. Leg es auf einen freien Platz deiner Aktionsleiste."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.MACRO_NOT_ON_BAR = "Angelegt, aber noch auf keiner Aktionsleiste."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.STATUS_LEARN = "Erlernen"  -- GlobalStrings LEARN
L.STATUS_INFO = "Hinweis"
L.STATUS_OPEN = "Offen"
L.TALENTS_SCAN_TITLE = "Talentbaum aus dem Spiel"  -- Begriffe: TALENTS
L.TALENTS_SCAN_NONE = "Das Spiel liefert gerade keine Talentdaten. Öffne einmal das Talentfenster und versuch es erneut."  -- Begriffe: TALENTS

-- Kern: Makros
L.MACRO_CREATE = "Anlegen"
L.MACRO_UPDATE = "Aktualisieren"
L.MACRO_FROM_LEVEL = "ab Stufe %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.MACRO_DONE = "Makro „%s“ ist angelegt. Zieh es in deine Aktionsleiste."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.TOOL_HEADER = "Mentor-Werkzeuge"  -- Begriffe: MACROS
L.TOOL_WINDOW = "Guide-Fenster öffnen"
L.TOOL_WINDOW_NAME = "Mentor Forever"
L.TOOL_TAME = "Reiter Zähmen öffnen"  -- Begriffe: TAMEABLE
L.TOOL_TAME_NAME = "Zähmen"  -- Begriffe: TAMEABLE
L.TOOL_TAME_HINT = "Öffnet den Reiter Zähmen: besondere Tiere und welches Tier welche Begleiter-Fähigkeit lehrt."  -- Begriffe: TAMEABLE, PETS
L.TOOL_ERR_TAKEN = "Es gibt schon ein eigenes Makro namens „%s“. Mentor überschreibt es nicht; benenne es um und versuch es noch einmal."  -- Begriffe: MACRO
L.TOOL_WINDOW_HINT = "Öffnet und schließt das Guide-Fenster."
L.TOOL_TRAINER_NAME = "Lehrer"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.TOOL_TRAINER_HINT = "Markiert den nächsten Klassenlehrer deiner Fraktion auf der Karte."  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.TOOL_PET_TRAINER_NAME = "Tierausbilder"  -- Begriffe: PETS; zu prüfen
L.TOOL_PET_TRAINER_HINT = "Markiert den nächsten Tierausbilder deiner Fraktion auf der Karte."  -- Begriffe: PETS; zu prüfen
L.MACRO_DRAG_HINT = "Klicken oder ziehen: Makro anlegen und in die Aktionsleiste ziehen."  -- Begriffe: ACTIONBARS_LABEL, DRAG_MODEL
L.MACRO_ERR_COMBAT = "Im Kampf kann Mentor Forever keine Makros anlegen."  -- Begriffe: COMBAT, MACROS
L.MACRO_ERR_FULL = "Kein Platz mehr für Makros. Lösche ein altes Makro."  -- Begriffe: MACROS, DELETE
L.MACRO_ERR_TOOLONG = "Das Makro wäre länger als 255 Zeichen."  -- Begriffe: MACROFRAME_CHAR_LIMIT
L.MACRO_ERR_LOADING = "Die Zaubernamen werden noch geladen. Versuch es gleich noch einmal."  -- Begriffe: SPELLS
L.MACRO_ERR_API = "Das Spiel erlaubt das gerade nicht."

-- Kern: Minikarte
L.MINIMAP_LEFT = "Linksklick: Fenster öffnen oder schließen"  -- Begriffe: CLOSE
L.MINIMAP_RIGHT = "Rechtsklick: Optionen"  -- Begriffe: SETTINGS, HELPFRAME_REPORT_PLAYER_RIGHT_CLICK
L.MINIMAP_DRAG = "Ziehen: Knopf verschieben"  -- Begriffe: DRAG_MODEL
L.MINIMAP_OPEN_COUNT = "%d offene Aufgaben"

-- Kern: Optionen
L.SETTINGS_GUIDES = "Guides für deine Klasse"  -- Begriffe: CLASS
L.SETTINGS_ACTIVE = "aktiv"
L.SETTINGS_BUILTIN = "eingebaut"
L.SETTINGS_IMPORTED = "importiert"
L.SETTINGS_USE = "Verwenden"
L.SETTINGS_EXPORT = "Als Text"
L.SETTINGS_DELETE = "Löschen"  -- Begriffe: DELETE
L.SETTINGS_DELETE_CONFIRM = "Guide „%s“ löschen? Das lässt sich nicht rückgängig machen."  -- Begriffe: DELETE
L.SETTINGS_IMPORT = "Guide importieren …"  -- Begriffe: HUD_EDIT_MODE_IMPORT_LAYOUT
L.SETTINGS_OPEN_ON_LEVEL = "Fenster beim Stufenaufstieg öffnen (nie im Kampf)"  -- Begriffe: PLAYER_LEVEL_UP, COMBAT
L.SETTINGS_CREATE_TITLE = "Eigenen Guide erstellen"
L.SETTINGS_CREATE_HOWTO = "1. Markiere den Text unten und kopiere ihn mit Strg+C (am Mac Cmd+C).\n2. Füge ihn in einen KI-Chat ein (z. B. Claude) und beantworte die Fragen der KI zu Klasse, Spielweise und Wünschen.\n3. Die KI gibt am Ende einen Import-Text aus, der mit !MENTOR1! beginnt. Kopiere ihn ganz.\n4. Hier auf „Guide importieren …“ klicken, einfügen, prüfen, übernehmen.\nMentor Forever prüft jeden Eintrag gegen das Spiel und zeigt Fehler mit Zeilennummer."  -- Begriffe: MENU_EDIT_COPY, APPLY
L.SETTINGS_PROMPT_SELECT = "Alles markieren"  -- GlobalStrings MENU_EDIT_SELECT_ALL
L.SETTINGS_PROMPT_COPY_HINT = "Markiert. Jetzt Strg+C drücken (am Mac Cmd+C)."  -- Begriffe: MENU_EDIT_COPY

-- Kern: Import
L.IMPORT_HINT = "Füge den Import-Text ein (er beginnt mit !MENTOR1!). Einfügen mit Strg+V (am Mac Cmd+V), dann „Prüfen“."  -- Begriffe: MENU_EDIT_PASTE
L.IMPORT_APPLY = "Übernehmen"  -- GlobalStrings APPLY
L.IMPORT_CLEAR = "Leeren"  -- Begriffe: CLEAR
L.IMPORT_REPLACES = "Ersetzt deinen bisherigen Guide mit derselben Kennung."  -- Begriffe: REPLACE
L.IMPORT_REPLACES_BUILTIN = "Ersetzt den eingebauten Guide (Stand %s)."  -- Begriffe: REPLACE
L.IMPORT_OLDER_THAN_BUILTIN = "Nicht neuer als der eingebaute Guide (Stand %s). Mentor verwendet weiter den eingebauten; gib deinem Guide eine eigene Kennung oder ein neueres Datum."
L.IMPORT_OK = "Gültig: „%s“ für %s. %d Talentpunkte, %d Lehrer-Stufen, %d Makros."  -- Begriffe: BONUS_TALENTS, TUTORIAL_TITLE14, MACROS
L.IMPORT_SAVED = "Guide „%s“ ist gespeichert und aktiv."
L.IMPORT_ERRORS = "%d Fehler. So wird der Guide nicht übernommen:"
L.IMPORT_WARNINGS = "%d Hinweise:"
L.IMPORT_LINE = "Zeile %d: %s"
L.GUIDE_REJECTED = "Der eingebaute Guide %s ist fehlerhaft und wurde nicht geladen. Details: /mentor debug"

-- Kern: Import-Fehler (Core/Format.lua, Core/Json.lua)
L.IMPORT_ERR_empty = "Das Feld ist leer."
L.IMPORT_ERR_header = "Die Kennung !MENTOR1! fehlt. Kopiere den ganzen Text."
L.IMPORT_ERR_json_empty = "Nach der Kennung fehlt der Inhalt."
L.IMPORT_ERR_json_toolong = "Der Text ist zu lang."
L.IMPORT_ERR_json_string = "Ein Text in Anführungszeichen ist nicht geschlossen."
L.IMPORT_ERR_json_newline = "Zeilenumbruch mitten in einem Text. Für einen Umbruch \\n schreiben."
L.IMPORT_ERR_json_escape = "Ungültiges Zeichen nach \\."
L.IMPORT_ERR_json_number = "Ungültige Zahl."
L.IMPORT_ERR_json_value = "Hier steht kein gültiger Wert."
L.IMPORT_ERR_json_key = "Hier wird ein Feldname in Anführungszeichen erwartet (oder ein Komma zu viel)."
L.IMPORT_ERR_json_colon = "Nach dem Feldnamen fehlt der Doppelpunkt."
L.IMPORT_ERR_json_comma = "Hier fehlt ein Komma oder eine schließende Klammer."
L.IMPORT_ERR_json_duplicate = "Das Feld „%s“ steht doppelt."
L.IMPORT_ERR_json_depth = "Zu tief verschachtelt."
L.IMPORT_ERR_json_eof = "Der Text endet zu früh. Ist er vollständig kopiert?"
L.IMPORT_ERR_json_trailing = "Nach dem Ende des Guides steht noch Text."
L.IMPORT_ERR_json_internal = "Unerwarteter Fehler beim Lesen."
L.IMPORT_ERR_notObject = "Der Guide muss mit { beginnen."
L.IMPORT_ERR_format = "„format“ muss \"mentor-guide\" sein."
L.IMPORT_ERR_version = "Version %s wird nicht unterstützt (erwartet: 1)."  -- Begriffe: VERSION
L.IMPORT_ERR_id = "„id“ fehlt oder ist ungültig (nur Kleinbuchstaben, Ziffern und Bindestriche)."
L.IMPORT_ERR_class = "Unbekannte Klasse „%s“."  -- Begriffe: CLASS, UNKNOWN
L.IMPORT_ERR_otherClass = "Der Guide ist für %s, nicht für deine Klasse. Er erscheint nur bei passenden Charakteren."  -- Begriffe: CLASS
L.IMPORT_ERR_date = "„%s“ ist kein Datum im Format JJJJ-MM-TT."
L.IMPORT_ERR_missing = "„%s“ fehlt."  -- Begriffe: ADDON_MISSING
L.IMPORT_ERR_type = "„%s“ hat den falschen Typ (erwartet: %s)."
L.IMPORT_ERR_emptyText = "„%s“ ist leer."
L.IMPORT_ERR_textNotObject = "„%s“ muss Sprachen enthalten, z. B. { \"de\": \"…\" }."
L.IMPORT_ERR_tooLong = "„%s“ ist zu lang (höchstens %s Zeichen)."
L.IMPORT_ERR_tooMany = "„%s“ hat zu viele Einträge (höchstens %s)."
L.IMPORT_ERR_range = "„%s“ muss zwischen %s und %s liegen."
L.IMPORT_ERR_unknownField = "Unbekanntes Feld in %s: „%s“ (wird ignoriert)."
L.IMPORT_ERR_unknownLanguage = "Unbekannte Sprache in %s: „%s“ (wird ignoriert)."  -- Begriffe: LANGUAGE
L.IMPORT_ERR_key = "%s: „key“ fehlt oder ist ungültig."
L.IMPORT_ERR_duplicateKey = "%s: Kennung „%s“ gibt es schon."
L.IMPORT_ERR_duplicateLevel = "%s: Stufe %s gibt es schon."  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.IMPORT_ERR_sameCell = "%s liegt auf demselben Feld wie „%s“."
L.IMPORT_ERR_overMax = "%s: „%s“ hat mehr Punkte als %s Ränge."  -- Begriffe: TOOLTIP_TALENT_RANK
L.IMPORT_ERR_unknownTalent = "%s: Talent „%s“ steht nicht in „talents“."  -- Begriffe: TALENT
L.IMPORT_ERR_talentNotFound = "Talent „%s“ wurde im Talentbaum nicht gefunden. Es wird nicht automatisch abgehakt."  -- Begriffe: TALENT
L.IMPORT_ERR_do = "%s: „do“ muss learn, skip, optional oder info sein, nicht „%s“."
L.IMPORT_ERR_needsSpells = "%s: Zum Lernen oder Überspringen braucht es Zauber-IDs. Sonst „do“: \"info\" mit Text."  -- Begriffe: LEARN, RENOWN_LEVEL_UP_SKIP_BUTTON, SPELLS
L.IMPORT_ERR_spellId = "%s: „%s“ ist keine Zauber-ID."  -- Begriffe: SPELLS
L.IMPORT_ERR_noSuchSpell = "%s: Zauber-ID %s gibt es im Spiel nicht."  -- Begriffe: SPELLS
L.IMPORT_ERR_token = "%s: Platzhalter {%s} ist ungültig. Erlaubt ist nur {spell:ID}."
L.IMPORT_ERR_replaces = "%s: ersetzt ein Makro, das es nicht gibt („%s“)."  -- Begriffe: MACRO, REPLACE
L.IMPORT_ERR_icon = "%s: Symbol ungültig (wird ignoriert)."
L.IMPORT_HINT_LINK = "Oder einen Talent-Link von talentsforever.com: Er ersetzt die Talente deines Guides."
L.LINK_POINTS = "Talente aus dem Link: %d / %d / %d Punkte."
L.LINK_ORDER_GUESSED = "Der Link enthält keine Reihenfolge. Mentor verteilt die Punkte Baum für Baum von oben nach unten; prüfe die Reihenfolge im Reiter Stufen."
L.LINK_ORDER_PARTIAL = "Die Reihenfolge im Link ist unvollständig. Die restlichen Punkte verteilt Mentor Baum für Baum von oben nach unten."
L.LINK_BASE = "Lehrer, Makros, Tipps und Notizen bleiben aus „%s“."
L.LINK_NO_BASE = "Für diese Klasse gibt es keinen Guide. Der neue Guide enthält nur die Talente."
L.IMPORT_ERR_link_bad = "Das ist kein Talent-Link von talentsforever.com. Kopiere den Link aus der Adresszeile der Seite."
L.IMPORT_ERR_link_class = "Der Link nennt keine bekannte Klasse."
L.IMPORT_ERR_link_oldVersion = "Der Link stammt von älteren Talentbäumen. Öffne ihn auf talentsforever.com und kopiere den Link danach neu aus der Adresszeile."
L.IMPORT_ERR_link_tooMany = "Der Link verteilt mehr als 51 Talentpunkte."
L.IMPORT_ERR_link_empty = "Im Link ist kein Talentpunkt verteilt."
L.IMPORT_ERR_link_combat = "Im Kampf kann Mentor die Talentdaten nicht laden. Versuch es nach dem Kampf noch einmal."
L.IMPORT_ERR_link_data = "Die Talentdaten fehlen. Ist das Addon „Mentor Forever – Daten“ installiert und aktiv?"  -- Begriffe: ADDON_LIST
L.IMPORT_ERR_link_noTalents = "Für diese Klasse fehlen im Datenmodul die Talentbäume. Bitte Mentor Forever aktualisieren."
L.IMPORT_ERR_race = "%s: unbekanntes Volk „%s“ (erlaubt: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE). Der Eintrag wird bei keinem Volk gezeigt."
L.IMPORT_ERR_wowhead = "„wowhead“ ist kein Wowhead-Link (wird ignoriert)."

-- Kern: Feedback (Core/Feedback.lua, UI/Feedback.lua)
L.FEEDBACK_BUTTON = "Feedback"  -- Begriffe: HELPFRAME_SUGGESTION_BUTTON_DESCRIPTION
L.FEEDBACK_TITLE = "Mentor Forever – Feedback"
L.FEEDBACK_TOOLTIP = "Fehler melden, Ideen oder Lob schicken."  -- Begriffe: BUG_BUTTON, HELPFRAME_BUG_BUTTON_DESCRIPTION
L.FEEDBACK_INTRO = "Das Spiel kann keine Links öffnen. Markiere einen Link, kopiere ihn mit Strg+C (am Mac Cmd+C) und füge ihn im Browser ein."  -- Begriffe: MENU_EDIT_COPY
L.FEEDBACK_FORM = "Formular (ohne Anmeldung)"
L.FEEDBACK_FORM_MISSING = "Das Formular ist noch nicht eingerichtet. Nutze bis dahin bitte GitHub."
L.FEEDBACK_GITHUB = "GitHub (mit GitHub-Konto)"
L.FEEDBACK_INFO = "Infoblock: Version, Klasse, Stufe, Volk, Sprache und Guide, keine Charakternamen"  -- Begriffe: VERSION, CLASS, GUILD_RECRUITMENT_LEVEL, RACE, LANGUAGE
L.FEEDBACK_INFO_PASTE = "Füge ihn bei einem Fehler ins Formular oder Issue ein. So können wir den Fehler nachvollziehen."  -- Begriffe: BUG_BUTTON
L.FEEDBACK_INFO_IN_LINK = "Im Formular-Link steckt er schon. Für GitHub markiere und kopiere ihn hier."  -- Begriffe: MENU_EDIT_COPY
