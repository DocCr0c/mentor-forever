-- Mentor Forever: Oberflächentexte Englisch (enUS)
-- ERZEUGT von tools/locales/build_locales.py aus tools/locales/texts.py.
-- Nicht von Hand ändern, sondern texts.py anpassen und neu erzeugen.
-- Spielbegriffe: Blizzard GlobalStrings, WoW Forever 1.60.1.71139 (wago.tools).
-- Zauber-, Talent-, Gegenstands-, Klassen- und Zonennamen kommen zur Laufzeit aus dem Spiel.

local _, ns = ...
local L = ns.NewLocale("enUS")

-- Allgemein
L.ADDON_NAME = "Mentor Forever"
L.ADDON_NOTES = "Your guide in the game: level, trainers, talents and macros"  -- Begriffe: TUTORIAL_TITLE14, TALENTS, MACROS
L.ADDON_LOADED = "Mentor Forever %s loaded. Open the guide with /mentor or /mf."
L.UNKNOWN = "Unknown"  -- GlobalStrings UNKNOWN
L.YES = "Yes"  -- GlobalStrings YES
L.NO = "No"  -- GlobalStrings NO
L.NONE = "None"  -- GlobalStrings NONE
L.ALL = "All"  -- GlobalStrings ALL

-- Befehle
L.SLASH_UNKNOWN = "Unknown command: %s"  -- Begriffe: UNKNOWN, COMMAND
L.DEBUG_ON = "Diagnostic messages are on."
L.DEBUG_OFF = "Diagnostic messages are off."
L.DEBUG_MISSING_TEXTS = "Missing texts in %s: %d"

-- Kampf und Module
L.COMBAT_BLOCKED = "You can't do that while in combat"  -- GlobalStrings ERR_NOT_IN_COMBAT
L.COMBAT_BANNER = "In combat: the display stays, buttons are locked until combat ends."  -- Begriffe: COMBAT
L.COMBAT_QUEUED = "Will be done after combat."  -- Begriffe: COMBAT
L.MODULE_MISSING = "The module %s is missing. Please reinstall Mentor Forever."  -- Begriffe: ADDON_MISSING
L.MODULE_LOAD_FAILED = "The module %s could not be loaded (%s)."

-- Guide-Fenster
L.WINDOW_MOVE_HINT = "Drag the title bar to move"  -- Begriffe: DRAG_MODEL
L.WINDOW_RESIZE_HINT = "Drag to resize"  -- Begriffe: DRAG_MODEL
L.TAB_ROTATION = "Rotation"
L.TAB_RAID = "Raid"  -- GlobalStrings RAID
L.TAB_GUIDES = "Guides"

-- Stufe und Stufen-Karte
L.LEVEL_REQUIRES = "Requires Level %d"  -- GlobalStrings ITEM_MIN_LEVEL
L.LEVEL_RANGE = "Level %d to %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.LEVEL_NEXT = "Next level: %s"
L.ROW_TALENT = "Talent"  -- GlobalStrings TALENT
L.ROW_TRAINER = "Trainer"  -- Begriffe: TUTORIAL_TITLE14, MINIMAP_TRACKING_TRAINER_CLASS
L.ROW_MACROS = "Macros"  -- GlobalStrings MACROS

-- Knöpfe
L.BTN_SET_POINT = "Spend point"  -- Begriffe: BONUS_TALENTS
L.BTN_SET_DUE = "Spend due points (%d)"  -- Begriffe: BONUS_TALENTS
L.BTN_VIEW = "View"
L.BTN_FIND_TRAINER = "Find trainer"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.BTN_FIND_PET_TRAINER = "Find pet trainer"  -- Begriffe: PETS
L.BTN_LEARN_RECOMMENDED = "Learn recommended"  -- Begriffe: LEARN, VIDEO_OPTIONS_RECOMMENDED
L.BTN_IMPORT = "Import"  -- GlobalStrings HUD_EDIT_MODE_IMPORT_LAYOUT
L.BTN_CANCEL = "Cancel"  -- GlobalStrings CANCEL
L.BTN_RESET = "Reset"  -- GlobalStrings RESET

-- Status (Rahmenfarben)
L.STATUS_LEARNED = "Learned"  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.STATUS_NEXT_STEP = "Next step"
L.STATUS_CATCHUP = "Catch up"
L.STATUS_OPTIONAL = "Optional"  -- Begriffe: OPTIONAL
L.STATUS_SKIP = "Skip"  -- GlobalStrings RENOWN_LEVEL_UP_SKIP_BUTTON
L.STATUS_UNAVAILABLE = "Unavailable"  -- Begriffe: UNAVAILABLE
L.STATUS_DONE = "Done"  -- Begriffe: DONE
L.STATUS_DETECTED = "detected"
L.STATUS_CHECK_INGAME = "check in game"
L.STATUS_OTHER_CLASS = "other class"  -- Begriffe: CLASS

-- Nachholen
L.CATCHUP_SUMMARY = "Up to level %d: %d open, %d done"
L.CATCHUP_OLDEST_FIRST = "oldest first"
L.CATCHUP_NOT_IN_SPELLBOOK = "missing from spellbook"  -- Begriffe: SPELLBOOK
L.CATCHUP_MARK = "Check off"
L.CATCHUP_UNMARK = "Uncheck"

-- Talente
L.TALENT_RANK = "Rank %d/%d"  -- GlobalStrings TOOLTIP_TALENT_RANK
L.TALENT_UNSPENT = "Unspent Talents: %s"  -- GlobalStrings UNSPENT_TALENT_POINTS
L.TALENT_POINTS = "Talent Points"  -- GlobalStrings BONUS_TALENTS
L.TALENT_DUE = "Due: %s"
L.TALENT_PLAN_LEVELING = "Leveling"  -- Begriffe: PLAYER_LEVEL_UP
L.TALENT_PLAN_RAID = "Raid"  -- GlobalStrings RAID
L.TALENT_CONFIRM_HINT = "Then confirm the points in the talent window."  -- Begriffe: TALENTS
L.TALENT_RESPEC_HINT = "You can only unlearn talents at your class trainer."  -- Begriffe: CONFIRM_TALENT_WIPE_1, MINIMAP_TRACKING_TRAINER_CLASS
L.TALENT_DUAL_SPEC = "Dual Specialization"  -- GlobalStrings LEVEL_UP_DUALSPEC
L.TALENT_SPEC_PRIMARY = "Primary"  -- GlobalStrings DUAL_SPEC_PRIMARY
L.TALENT_SPEC_SECONDARY = "Secondary"  -- GlobalStrings DUAL_SPEC_SECONDARY

-- Lehrer
L.TRAINER_CLASS = "Class Trainer"  -- GlobalStrings MINIMAP_TRACKING_TRAINER_CLASS
L.TRAINER_PET = "Pet Trainer"  -- Begriffe: PETS, TRAINING_POINTS_LABEL
L.TRAINER_STABLE = "Stable Master"  -- GlobalStrings MINIMAP_TRACKING_STABLEMASTER
L.TRAINER_NOTHING = "Nothing new at the trainer."  -- Begriffe: TUTORIAL_TITLE14
L.TRAINER_ONLY_OPTIONAL = "Only optional ranks at the trainer."  -- Begriffe: TUTORIAL_TITLE14, TOOLTIP_TALENT_RANK, OPTIONAL
L.TRAINER_WAYPOINT_SET = "Waypoint set: %s"  -- Begriffe: MAP_PIN
L.TRAINER_NONE_ON_CONTINENT = "No matching trainer is known on this continent. The nearest one is in %s."  -- Begriffe: CONTINENT
L.TRAINER_NONE_KNOWN = "No trainer is known yet for your class and faction."  -- Begriffe: CLASS, FACTION
L.TRAINER_SAVED = "Trainer saved: %s"
L.TRAINER_UNVERIFIED = "Location not yet confirmed in game"
L.TRAINER_FIND_LEFT = "Left-click: mark the nearest class trainer on the map"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS, MAP_PIN
L.TRAINER_FIND_RIGHT = "Right-click: mark the nearest pet trainer"
L.TRAINER_FOUND = "Nearest trainer: %s, %s, %d yards away."
L.TALENT_WORD_NEXT = "Next"
L.TALENT_TIP_NEXT = "Next by the guide: rank %d of %d."
L.TALENT_TIP_CATCHUP = "Due by the guide since level %d: rank %d of %d."
L.TALENT_TIP_LATER = "By the guide, rank %d from level %d (%d in total)."
L.TALENT_TIP_DONE = "Done by the guide (%d ranks)."
L.TALENT_TIP_NOT_IN_GUIDE = "Not part of your guide."
L.ROUTE_FOUND = "Nearest trainer: %s, %s."
L.ROUTE_HEADER = "How to get there (the waypoint always points to the next step):"  -- Begriffe: MAP_PIN
L.ROUTE_BOAT = "%s: take the boat to %s."
L.ROUTE_ZEPPELIN = "%s: take the zeppelin to %s."
L.ROUTE_SKYCUTTER = "%s: take the skycutter to %s."
L.ROUTE_TRAM = "%s: take the Deeprun Tram to %s."
L.ROUTE_PORTAL = "%s: go into the great tree and take the glowing portal to %s."
L.ROUTE_LAST = "Walk to the trainer: %s"
L.ROUTE_NEXT = "Next step: %s"
L.TRAINER_NONE_PET = "No pet trainer is known yet for your faction."  -- Begriffe: FACTION
L.TRAINER_PET_ONLY_HUNTER = "Pet trainers are only for hunters."
L.TRAINER_ERR_COMBAT = "Mentor Forever cannot look for trainers in combat. Try again afterwards."  -- Begriffe: COMBAT
L.TRAINER_ERR_DATA = "The trainer data is missing. Is the addon \"Mentor Forever – Data\" installed and enabled?"  -- Begriffe: ADDON_LIST
L.TRAINER_LEARNED_COUNT = "Learned: %d"  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.TRAINER_NOT_ENOUGH_MONEY = "Not enough money for everything recommended. You need %s more."  -- Begriffe: ERR_NOT_ENOUGH_MONEY, VIDEO_OPTIONS_RECOMMENDED
L.TRAINER_LEVEL_SHORT = "level %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_LEARN = "The guide says: learn at level %d."  -- Begriffe: LEARN, UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_CATCHUP = "Catch up: the guide has this at level %d."  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_OPTIONAL = "Optional from level %d if you have money to spare."  -- Begriffe: OPTIONAL, UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_SKIP = "The guide leaves this out."  -- Begriffe: RENOWN_LEVEL_UP_SKIP_BUTTON
L.TRAINER_TIP_LEARNED = "Already learned."  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.TRAINER_TIP_LOCKED = "Not available yet. The guide says: %s from level %d."  -- Begriffe: UNAVAILABLE, UNIT_LEVEL_TEMPLATE
L.TRAINER_LEARN_RECOMMENDED_HINT = "Learns everything the guide recommends up to your level, as far as your money or training points allow. Optional and skipped entries are left out."  -- Begriffe: LEARN, VIDEO_OPTIONS_RECOMMENDED, TRAINING_POINTS_LABEL
L.TRAINER_COST = "Cost:"  -- GlobalStrings COSTS_LABEL
L.TRAINER_POINTS_AMOUNT = "%s TP"  -- GlobalStrings TRAINING_POINTS_ABBREV
L.TRAINER_NOT_ENOUGH_POINTS = "Not enough training points for everything recommended. You need %s more."  -- Begriffe: SPELL_FAILED_TRAINING_POINTS, TRAINING_POINTS_LABEL, VIDEO_OPTIONS_RECOMMENDED
L.TRAINER_BUYING = "Learning: %s"  -- Begriffe: LEARN

-- Makros
L.MACRO_UPDATED = "Macro updated: %s"  -- Begriffe: MACRO
L.MACRO_SLOTS = "Used: %d of %d character macros"  -- Begriffe: CHARACTER_SPECIFIC_MACROS, MACROS
L.MACRO_REPLACES = "replaces %s"  -- Begriffe: REPLACE

-- Import
L.IMPORT_TITLE = "Import guide"  -- Begriffe: HUD_EDIT_MODE_IMPORT_LAYOUT
L.IMPORT_CHECK = "Check"
L.IMPORT_DELETE_CONFIRM = "Really delete the guide %s? Your progress for it will be lost."  -- Begriffe: DELETE

-- Guide-Liste
L.GUIDES_AUTO_SELECTED = "chosen automatically for %s"
L.GUIDE_BY = "by %s"
L.GUIDE_UPDATED = "Updated: %s"

-- Optionen
L.SETTINGS_LANGUAGE = "Language"  -- GlobalStrings LANGUAGE
L.SETTINGS_LANGUAGE_AUTO = "Automatic (game language)"  -- Begriffe: LANGUAGE
L.SETTINGS_LANGUAGE_NOTE = "Names of spells, talents and items always appear in your game's language."  -- Begriffe: SPELLS, TALENTS
L.SETTINGS_MINIMAP = "Show minimap button"  -- Begriffe: MINIMAP_LABEL, SHOW
L.SETTINGS_LEVEL_CARD = "Show level card on level up"  -- Begriffe: PLAYER_LEVEL_UP, SHOW
L.SETTINGS_TALENT_HIGHLIGHT = "Highlight the next talent point in the talent window"  -- Begriffe: BONUS_TALENTS
L.SETTINGS_TRAINER_COLORS = "Color the trainer window by the guide"  -- Begriffe: TUTORIAL_TITLE14
L.SETTINGS_TALENT_COLORS = "Mark the talent window by the guide"  -- Begriffe: TALENTS
L.SETTINGS_TOMTOM = "Use TomTom for waypoints if installed"
L.SETTINGS_MAP_TAMING = "Show taming spots on the map (Hunter)"  -- Begriffe: WORLD_MAP, NOT_TAMEABLE

-- Karte und Zähm-Orte
L.MAP_PIN_TAMEABLE = "Tameable: %s"  -- Begriffe: NOT_TAMEABLE, PET_SPELLS_TEMPLATE
L.MAP_PIN_ABILITIES = "|cffffd200Tamed Abilities:|r %s"  -- GlobalStrings PET_SPELLS_TEMPLATE
L.MAP_PIN_LEVEL = "Level %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.MAP_PIN_TOO_HIGH = "Can be tamed from level %d"  -- Begriffe: NOT_TAMEABLE, UNIT_LEVEL_TEMPLATE
L.MAP_PIN_WAYPOINT_FAILED = "The waypoint could not be set."  -- Begriffe: MAP_PIN
L.MAP_PIN_TRAINER = "Trainer: %s"  -- Begriffe: TUTORIAL_TITLE14
L.MAP_FILTER_TAMING = "Taming spots"  -- Begriffe: TAMEABLE
L.MAP_PIN_CLICK = "Click to set as waypoint"
L.MAP_PIN_FAILED = "A map pin cannot be placed on this map."  -- Begriffe: MAP_PIN

-- Zähmen: besondere Tiere (Reiter im Fenster, nur Jäger)
L.WINDOW_TAB_TAMING = "Taming"  -- Begriffe: TAMEABLE
L.TAMING_INTRO = "Special beasts to tame: rare beasts, unusual looks and special abilities. Hover over a beast to see it in 3D. “Set waypoint” marks the nearest spot."  -- Begriffe: TAMEABLE, MAP_LEGEND_RARE, ABILITIES
L.TAMING_VIEW_LEARN = "Learn abilities"  -- Begriffe: ABILITIES, PET_SPELLS_TEMPLATE
L.TAMING_VIEW_SPECIAL = "Special beasts"
L.TAMING_LEARN_INTRO = "Higher ranks of many pet abilities come from taming. For each ability you see the best rank for your level and the next one, each with a beast that teaches it. Hover to see the beast in 3D; “Set waypoint” marks where it lives."  -- Begriffe: PET_SPELLS_TEMPLATE, TAMEABLE
L.PET_LEARN_NOW = "Best rank for your level"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_LEARN_NEXT = "Next rank"  -- Begriffe: NEXT
L.PET_RANK_FROM_LEVEL = "From level %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_BEST_TAMER = "Suggested beast: %s, %s"
L.TAMING_NOW = "Tameable now"  -- Begriffe: TAMEABLE
L.TAMING_LATER = "At a higher level"  -- Begriffe: PETTAME_TOOHIGHLEVEL
L.TAMING_TAG_RARE = "Rare"  -- GlobalStrings MAP_LEGEND_RARE
L.TAMING_TAG_RAREELITE = "Rare Elite"  -- GlobalStrings MAP_LEGEND_RAREELITE
L.TAMING_TAG_ELITE = "Elite"  -- GlobalStrings ELITE
L.TAMING_TAG_EXOTIC = "Tameable (Exotic)"  -- GlobalStrings TAMEABLE_EXOTIC
L.TAMING_TAG_LOOK = "Unusual look"
L.TAMING_TAG_ABILITY = "Special ability"  -- Begriffe: ABILITIES, SPECIAL
L.TAMING_TAG_NEW = "New in Forever"  -- Begriffe: NEW
L.TAMING_EMPTY = "No special beasts are listed for your faction yet."  -- Begriffe: FACTION
L.TAMING_ERR_COMBAT = "Mentor Forever cannot load the taming data in combat. Open the tab again afterwards."
L.TAMING_PREVIEW_WAIT = "The 3D model appears as soon as the game knows this beast."  -- Begriffe: MODEL
L.BTN_WAYPOINT = "Set waypoint"  -- Begriffe: MAP_PIN
L.TAMING_ONLY_HUNTER = "Only hunters can tame beasts."  -- Begriffe: PETTAME_UNITSCANTTAME
L.TAMING_TAB_OFF = "The “Taming” tab is turned off in the Mentor Forever options."
L.SETTINGS_TAMING_TAB = "“Taming” tab with special beasts in the window (Hunter)"

-- Kern: Fenster
L.WINDOW_TITLE = "Mentor Forever"
L.WINDOW_HEADER = "Level %d · %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.WINDOW_TAB_NOW = "Now"
L.WINDOW_TAB_LEVELS = "Levels"  -- Begriffe: GUILD_RECRUITMENT_LEVEL
L.WINDOW_TAB_MACROS = "Macros"  -- GlobalStrings MACROS
L.WINDOW_TAB_TIPS = "Tips"
L.WINDOW_CATCHUP = "Catch up"
L.WINDOW_PET_WAITING = "Waiting for your pet"  -- Begriffe: PETS
L.WINDOW_NEXT = "Up next"  -- Begriffe: NEXT
L.WINDOW_TIP = "Tip"
L.WINDOW_SETTINGS = "Settings"  -- GlobalStrings SETTINGS
L.WINDOW_ALL_DONE = "Everything done up to level %d."
L.WINDOW_NO_GUIDE = "There is no guide for your class yet. In Settings you can import one or have one created."  -- Begriffe: SETTINGS, CLASS
L.WINDOW_MODULE_OFF = "The module %s is disabled. Enable it in the AddOn List and reload the UI."  -- Begriffe: ADDON_LIST, ADDON_DISABLED, RELOADUI
L.WINDOW_UNKNOWN_HINT = "The game provides no information on this. Please check it yourself."
L.CLOSE = "Close"  -- GlobalStrings CLOSE
L.RESET_DONE = "Window size and position reset."  -- Begriffe: RESET
L.COPY_TITLE = "Copy text"  -- Begriffe: MENU_EDIT_COPY
L.COPY_HINT = "The text is selected. Press Ctrl+C to copy it (Cmd+C on Mac)."  -- Begriffe: MENU_EDIT_COPY
L.DEBUG_TITLE = "Mentor Forever – Troubleshooting"
L.SPELL_LOADING = "Spell %d (loading)"  -- Begriffe: SPELLS
L.SLASH_HELP = "Commands: /mentor (window), /mentor import, /mentor options, /mentor talents, /mentor trainer, /mentor pettrainer, /mentor tame, /mentor feedback, /mentor debug, /mentor reset. Short form: /mf"  -- Begriffe: COMMAND

-- Kern: Stufe und Aufgaben
L.LEVEL_HEADER = "Level %d"  -- GlobalStrings UNIT_LEVEL_TEMPLATE
L.LEVEL_CURRENT = "your level"
L.LEVEL_TALENT = "Talent: %s %d/%d"  -- Begriffe: TALENT, TOOLTIP_TALENT_RANK
L.LEVELUP_SUMMARY = "Level %d: %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.LEVELUP_TALENT = "talent point in %s"  -- Begriffe: BONUS_TALENTS
L.LEVELUP_TRAINER = "at the trainer: %s"  -- Begriffe: TUTORIAL_TITLE14
L.LEVELUP_MACRO = "macro %s"  -- Begriffe: MACRO
L.LEVELUP_NOTHING = "nothing new"
L.TASK_TALENT = "Talent point: %s %d/%d"  -- Begriffe: BONUS_TALENTS
L.TASK_TRAINER = "Learn at the trainer"  -- Begriffe: LEARN, TUTORIAL_TITLE14
L.TASK_PET = "Learn at the pet trainer"  -- Begriffe: LEARN, PETS
L.WINDOW_PET_UNKNOWN_HINT = "At the pet trainer you pay with money. Mentor recognises there what you have already bought, also from the requirements of higher ranks."  -- Begriffe: PETS, ERR_NOT_ENOUGH_MONEY
L.TASK_PET_TEACH = "Teach your pet"  -- Begriffe: PETS
L.PET_TEACH_HINT = "Bought. Open Beast Training in your spellbook and teach it to your pet; that costs its training points."  -- Begriffe: TRAINING_POINTS_LABEL, PETS; zu prüfen
L.PET_PREFIX = "Pet ability"  -- Begriffe: PET_SPELLS_TEMPLATE, PETS
L.PET_FROM_TRAINER = "From the pet trainer"  -- Begriffe: PETS
L.PET_FROM_TAMING = "By taming: %s"  -- Begriffe: NOT_TAMEABLE
L.PET_TAMER = "%s (%s, level %s)"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_FROM_TAMING_NONE = "By taming (no beast with a known location)"  -- Begriffe: NOT_TAMEABLE
L.PET_LEVEL_TP = "Pet level %d, %d training points"  -- Begriffe: PETS, UNIT_LEVEL_TEMPLATE, TRAINING_POINTS_LABEL
L.PET_WAIT_LEVEL = "From pet level %d. Your pet is level %d."  -- Begriffe: PETS, UNIT_LEVEL_TEMPLATE
L.PET_CALL_HINT = "Call your pet so Mentor can see its level. None yet? Tame a beast first."  -- Begriffe: PETS
L.PET_ONLY_FAMILIES = "Only: %s"
L.PET_NOT_FAMILIES = "All except: %s"
L.PET_CHECK = "Level to be checked: the sources differ"
L.TASK_MACRO = "Create macro: %s"  -- Begriffe: MACRO
L.TASK_MACRO_PLACE = "Place macro on your bar: %s"  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.MACRO_PICKUP = "Drag to bar"  -- Begriffe: ACTIONBARS_LABEL
L.MACRO_PICKUP_HINT = "Click: the macro sticks to your cursor. Drop it on a free slot of your action bar."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.MACRO_NOT_ON_BAR = "Created, but not on any action bar yet."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.STATUS_LEARN = "Learn"  -- GlobalStrings LEARN
L.STATUS_INFO = "Note"
L.STATUS_OPEN = "Open"
L.TALENTS_SCAN_TITLE = "Talent tree from the game"  -- Begriffe: TALENTS
L.TALENTS_SCAN_NONE = "The game is not providing talent data right now. Open the talent window once and try again."  -- Begriffe: TALENTS

-- Kern: Makros
L.MACRO_CREATE = "Create"
L.MACRO_UPDATE = "Update"
L.MACRO_FROM_LEVEL = "from level %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.MACRO_DONE = "Macro \"%s\" has been created. Drag it to your action bar."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.TOOL_HEADER = "Mentor tools"  -- Begriffe: MACROS
L.TOOL_WINDOW = "Open guide window"
L.TOOL_WINDOW_NAME = "Mentor Forever"
L.TOOL_TAME = "Open Taming tab"  -- Begriffe: TAMEABLE
L.TOOL_TAME_NAME = "Taming"  -- Begriffe: TAMEABLE
L.TOOL_TAME_HINT = "Opens the Taming tab: special beasts and which beast teaches which pet ability."  -- Begriffe: TAMEABLE, PETS
L.TOOL_ERR_TAKEN = "You already have your own macro named \"%s\". Mentor won't overwrite it; rename it and try again."  -- Begriffe: MACRO
L.TOOL_WINDOW_HINT = "Opens and closes the guide window."
L.TOOL_TRAINER_NAME = "Trainer"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.TOOL_TRAINER_HINT = "Marks the nearest class trainer of your faction on the map."  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.TOOL_PET_TRAINER_NAME = "Pet trainer"  -- Begriffe: PETS
L.TOOL_PET_TRAINER_HINT = "Marks the nearest pet trainer of your faction on the map."  -- Begriffe: PETS
L.MACRO_DRAG_HINT = "Click or drag: create the macro and drag it to your action bar."  -- Begriffe: ACTIONBARS_LABEL, DRAG_MODEL
L.MACRO_ERR_COMBAT = "Mentor Forever cannot create macros in combat."  -- Begriffe: COMBAT, MACROS
L.MACRO_ERR_FULL = "No room left for macros. Delete an old macro."  -- Begriffe: MACROS, DELETE
L.MACRO_ERR_TOOLONG = "The macro would be longer than 255 characters."  -- Begriffe: MACROFRAME_CHAR_LIMIT
L.MACRO_ERR_LOADING = "Spell names are still loading. Try again in a moment."  -- Begriffe: SPELLS
L.MACRO_ERR_API = "The game does not allow that right now."

-- Kern: Minikarte
L.MINIMAP_LEFT = "Left-click: open or close the window"  -- Begriffe: CLOSE
L.MINIMAP_RIGHT = "Right-click: Settings"  -- Begriffe: SETTINGS, HELPFRAME_REPORT_PLAYER_RIGHT_CLICK
L.MINIMAP_DRAG = "Drag: move the button"  -- Begriffe: DRAG_MODEL
L.MINIMAP_OPEN_COUNT = "Open tasks: %d"

-- Kern: Optionen
L.SETTINGS_GUIDES = "Guides for your class"  -- Begriffe: CLASS
L.SETTINGS_ACTIVE = "active"
L.SETTINGS_BUILTIN = "built in"
L.SETTINGS_IMPORTED = "imported"
L.SETTINGS_USE = "Use"
L.SETTINGS_EXPORT = "As text"
L.SETTINGS_DELETE = "Delete"  -- Begriffe: DELETE
L.SETTINGS_DELETE_CONFIRM = "Delete the guide \"%s\"? This cannot be undone."  -- Begriffe: DELETE
L.SETTINGS_IMPORT = "Import guide …"  -- Begriffe: HUD_EDIT_MODE_IMPORT_LAYOUT
L.SETTINGS_OPEN_ON_LEVEL = "Open the window on level up (never in combat)"  -- Begriffe: PLAYER_LEVEL_UP, COMBAT
L.SETTINGS_CREATE_TITLE = "Create your own guide"
L.SETTINGS_CREATE_HOWTO = "1. Select the text below and copy it with Ctrl+C (Cmd+C on Mac).\n2. Paste it into an AI chat (e.g. Claude) and answer the AI's questions about class, play style and wishes.\n3. At the end the AI outputs an import text starting with !MENTOR1!. Copy all of it.\n4. Click \"Import guide …\" here, paste, check and apply.\nMentor Forever checks every entry against the game and shows errors with line numbers."  -- Begriffe: MENU_EDIT_COPY, APPLY
L.SETTINGS_PROMPT_SELECT = "Select All"  -- GlobalStrings MENU_EDIT_SELECT_ALL
L.SETTINGS_PROMPT_COPY_HINT = "Selected. Now press Ctrl+C (Cmd+C on Mac)."  -- Begriffe: MENU_EDIT_COPY

-- Kern: Import
L.IMPORT_HINT = "Paste the import text (it starts with !MENTOR1!) with Ctrl+V (Cmd+V on Mac), then click \"Check\"."  -- Begriffe: MENU_EDIT_PASTE
L.IMPORT_APPLY = "Apply"  -- GlobalStrings APPLY
L.IMPORT_CLEAR = "Clear"  -- Begriffe: CLEAR
L.IMPORT_REPLACES = "Replaces your existing guide with the same ID."  -- Begriffe: REPLACE
L.IMPORT_REPLACES_BUILTIN = "Replaces the built-in guide (dated %s)."  -- Begriffe: REPLACE
L.IMPORT_OLDER_THAN_BUILTIN = "Not newer than the built-in guide (dated %s). Mentor keeps using the built-in one; give your guide its own ID or a newer date."
L.IMPORT_OK = "Valid: \"%s\" for %s. Talent points: %d, trainer levels: %d, macros: %d."  -- Begriffe: BONUS_TALENTS, TUTORIAL_TITLE14, MACROS
L.IMPORT_SAVED = "Guide \"%s\" is saved and active."
L.IMPORT_ERRORS = "Errors: %d. The guide cannot be imported like this:"
L.IMPORT_WARNINGS = "Notes (%d):"
L.IMPORT_LINE = "Line %d: %s"
L.GUIDE_REJECTED = "The built-in guide %s is faulty and was not loaded. Details: /mentor debug"

-- Kern: Import-Fehler (Core/Format.lua, Core/Json.lua)
L.IMPORT_ERR_empty = "The field is empty."
L.IMPORT_ERR_header = "The !MENTOR1! marker is missing. Copy the whole text."
L.IMPORT_ERR_json_empty = "The content after the marker is missing."
L.IMPORT_ERR_json_toolong = "The text is too long."
L.IMPORT_ERR_json_string = "A quoted text is not closed."
L.IMPORT_ERR_json_newline = "Line break inside a text. Write \\n for a line break."
L.IMPORT_ERR_json_escape = "Invalid character after \\."
L.IMPORT_ERR_json_number = "Invalid number."
L.IMPORT_ERR_json_value = "There is no valid value here."
L.IMPORT_ERR_json_key = "A field name in quotes is expected here (or there is one comma too many)."
L.IMPORT_ERR_json_colon = "A colon is missing after the field name."
L.IMPORT_ERR_json_comma = "A comma or closing bracket is missing here."
L.IMPORT_ERR_json_duplicate = "The field \"%s\" appears twice."
L.IMPORT_ERR_json_depth = "Nested too deeply."
L.IMPORT_ERR_json_eof = "The text ends too early. Was it copied completely?"
L.IMPORT_ERR_json_trailing = "There is more text after the end of the guide."
L.IMPORT_ERR_json_internal = "Unexpected error while reading."
L.IMPORT_ERR_notObject = "The guide must start with {."
L.IMPORT_ERR_format = "\"format\" must be \"mentor-guide\"."
L.IMPORT_ERR_version = "Version %s is not supported (expected: 1)."  -- Begriffe: VERSION
L.IMPORT_ERR_id = "\"id\" is missing or invalid (only lowercase letters, digits and hyphens)."
L.IMPORT_ERR_class = "Unknown class \"%s\"."  -- Begriffe: CLASS, UNKNOWN
L.IMPORT_ERR_otherClass = "This guide is for %s, not for your class. It only appears for matching characters."  -- Begriffe: CLASS
L.IMPORT_ERR_date = "\"%s\" is not a date in the format YYYY-MM-DD."
L.IMPORT_ERR_missing = "\"%s\" is missing."  -- Begriffe: ADDON_MISSING
L.IMPORT_ERR_type = "\"%s\" has the wrong type (expected: %s)."
L.IMPORT_ERR_emptyText = "\"%s\" is empty."
L.IMPORT_ERR_textNotObject = "\"%s\" must contain languages, e.g. { \"de\": \"…\" }."
L.IMPORT_ERR_tooLong = "\"%s\" is too long (at most %s characters)."
L.IMPORT_ERR_tooMany = "\"%s\" has too many entries (at most %s)."
L.IMPORT_ERR_range = "\"%s\" must be between %s and %s."
L.IMPORT_ERR_unknownField = "Unknown field in %s: \"%s\" (ignored)."
L.IMPORT_ERR_unknownLanguage = "Unknown language in %s: \"%s\" (ignored)."  -- Begriffe: LANGUAGE
L.IMPORT_ERR_key = "%s: \"key\" is missing or invalid."
L.IMPORT_ERR_duplicateKey = "%s: the key \"%s\" already exists."
L.IMPORT_ERR_duplicateLevel = "%s: level %s already exists."  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.IMPORT_ERR_sameCell = "%s is on the same slot as \"%s\"."
L.IMPORT_ERR_overMax = "%s: \"%s\" has more points than its %s ranks."  -- Begriffe: TOOLTIP_TALENT_RANK
L.IMPORT_ERR_unknownTalent = "%s: talent \"%s\" is not listed in \"talents\"."  -- Begriffe: TALENT
L.IMPORT_ERR_talentNotFound = "Talent \"%s\" was not found in the talent tree. It will not be checked off automatically."  -- Begriffe: TALENT
L.IMPORT_ERR_do = "%s: \"do\" must be learn, skip, optional or info, not \"%s\"."
L.IMPORT_ERR_needsSpells = "%s: learning or skipping needs spell IDs. Otherwise use \"do\": \"info\" with a text."  -- Begriffe: LEARN, RENOWN_LEVEL_UP_SKIP_BUTTON, SPELLS
L.IMPORT_ERR_spellId = "%s: \"%s\" is not a spell ID."  -- Begriffe: SPELLS
L.IMPORT_ERR_noSuchSpell = "%s: spell ID %s does not exist in the game."  -- Begriffe: SPELLS
L.IMPORT_ERR_token = "%s: placeholder {%s} is invalid. Only {spell:ID} is allowed."
L.IMPORT_ERR_replaces = "%s: replaces a macro that does not exist (\"%s\")."  -- Begriffe: MACRO, REPLACE
L.IMPORT_ERR_icon = "%s: invalid icon (ignored)."
L.IMPORT_HINT_LINK = "Or a talent link from talentsforever.com: it replaces the talents of your guide."
L.LINK_POINTS = "Talents from the link: %d / %d / %d points."
L.LINK_ORDER_GUESSED = "The link has no order. Mentor spends the points tree by tree from top to bottom; check the order on the Levels tab."
L.LINK_ORDER_PARTIAL = "The order in the link is incomplete. Mentor spends the remaining points tree by tree from top to bottom."
L.LINK_BASE = "Trainer, macros, tips and notes stay from \"%s\"."
L.LINK_NO_BASE = "There is no guide for this class. The new guide only has the talents."
L.IMPORT_ERR_link_bad = "This is not a talentsforever.com talent link. Copy the link from the page's address bar."
L.IMPORT_ERR_link_class = "The link does not name a known class."
L.IMPORT_ERR_link_oldVersion = "The link was made for older talent trees. Open it on talentsforever.com, then copy the link again from the address bar."
L.IMPORT_ERR_link_tooMany = "The link spends more than 51 talent points."
L.IMPORT_ERR_link_empty = "The link has no talent points spent."
L.IMPORT_ERR_link_combat = "Mentor cannot load the talent data in combat. Try again after combat."
L.IMPORT_ERR_link_data = "The talent data is missing. Is the addon \"Mentor Forever – Data\" installed and enabled?"  -- Begriffe: ADDON_LIST
L.IMPORT_ERR_link_noTalents = "The data module has no talent trees for this class. Please update Mentor Forever."
L.IMPORT_ERR_race = "%s: unknown race \"%s\" (allowed: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE). The entry is not shown for any race."
L.IMPORT_ERR_wowhead = "\"wowhead\" is not a Wowhead link (ignored)."

-- Kern: Feedback (Core/Feedback.lua, UI/Feedback.lua)
L.FEEDBACK_BUTTON = "Feedback"  -- Begriffe: HELPFRAME_SUGGESTION_BUTTON_DESCRIPTION
L.FEEDBACK_TITLE = "Mentor Forever – Feedback"
L.FEEDBACK_TOOLTIP = "Report a bug, send an idea or praise."  -- Begriffe: BUG_BUTTON, HELPFRAME_BUG_BUTTON_DESCRIPTION
L.FEEDBACK_INTRO = "The game cannot open links. Select a link, copy it with Ctrl+C (Cmd+C on Mac) and paste it into your browser."  -- Begriffe: MENU_EDIT_COPY
L.FEEDBACK_FORM = "Form (no sign-in needed)"
L.FEEDBACK_FORM_MISSING = "The form is not set up yet. Please use GitHub until then."
L.FEEDBACK_GITHUB = "GitHub (with a GitHub account)"
L.FEEDBACK_INFO = "Info block: version, class, level, race, language and guide, no character names"  -- Begriffe: VERSION, CLASS, GUILD_RECRUITMENT_LEVEL, RACE, LANGUAGE
L.FEEDBACK_INFO_PASTE = "If you report a bug, paste it into the form or issue. It helps us reproduce the bug."  -- Begriffe: BUG_BUTTON
L.FEEDBACK_INFO_IN_LINK = "The form link already contains it. For GitHub, select and copy it here."  -- Begriffe: MENU_EDIT_COPY
