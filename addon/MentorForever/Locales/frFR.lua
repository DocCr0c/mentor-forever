-- Mentor Forever: Oberflächentexte Französisch (frFR)
-- ERZEUGT von tools/locales/build_locales.py aus tools/locales/texts.py.
-- Nicht von Hand ändern, sondern texts.py anpassen und neu erzeugen.
-- Spielbegriffe: Blizzard GlobalStrings, WoW Forever 1.60.1.71139 (wago.tools).
-- Zauber-, Talent-, Gegenstands-, Klassen- und Zonennamen kommen zur Laufzeit aus dem Spiel.

local _, ns = ...
local L = ns.NewLocale("frFR")

-- Allgemein
L.ADDON_NAME = "Mentor Forever"
L.ADDON_NOTES = "Votre guide en jeu : niveau, maîtres, talents et macros"  -- Begriffe: TUTORIAL_TITLE14, TALENTS, MACROS
L.ADDON_LOADED = "Mentor Forever %s est chargé. Ouvrez le guide avec /mentor ou /mf."
L.UNKNOWN = "Inconnu"  -- GlobalStrings UNKNOWN
L.YES = "Oui"  -- GlobalStrings YES
L.NO = "Non"  -- GlobalStrings NO
L.NONE = "Aucun"  -- GlobalStrings NONE
L.ALL = "Tous"  -- GlobalStrings ALL

-- Befehle
L.SLASH_UNKNOWN = "Commande inconnue : %s"  -- Begriffe: UNKNOWN, COMMAND
L.DEBUG_ON = "Les messages de diagnostic sont activés."
L.DEBUG_OFF = "Les messages de diagnostic sont désactivés."
L.DEBUG_MISSING_TEXTS = "Textes manquants en %s : %d"

-- Kampf und Module
L.COMBAT_BLOCKED = "Impossible de faire ceci tout en combattant."  -- GlobalStrings ERR_NOT_IN_COMBAT
L.COMBAT_BANNER = "En combat : l’affichage reste visible, les boutons sont verrouillés jusqu’à la fin du combat."  -- Begriffe: COMBAT
L.COMBAT_QUEUED = "Sera effectué après le combat."  -- Begriffe: COMBAT
L.MODULE_MISSING = "Le module %s est manquant. Veuillez réinstaller Mentor Forever."  -- Begriffe: ADDON_MISSING
L.MODULE_LOAD_FAILED = "Impossible de charger le module %s (%s)."

-- Guide-Fenster
L.WINDOW_MOVE_HINT = "Faites glisser la barre de titre pour déplacer"  -- Begriffe: DRAG_MODEL
L.WINDOW_RESIZE_HINT = "Faites glisser pour redimensionner"  -- Begriffe: DRAG_MODEL
L.TAB_ROTATION = "Rotation"
L.TAB_RAID = "Raid"  -- GlobalStrings RAID
L.TAB_GUIDES = "Guides"

-- Stufe und Stufen-Karte
L.LEVEL_REQUIRES = "Niveau %d requis"  -- GlobalStrings ITEM_MIN_LEVEL
L.LEVEL_RANGE = "Niveau %d à %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.LEVEL_NEXT = "Niveau suivant : %s"
L.ROW_TALENT = "Talent"  -- GlobalStrings TALENT
L.ROW_TRAINER = "Maître"  -- Begriffe: TUTORIAL_TITLE14, MINIMAP_TRACKING_TRAINER_CLASS
L.ROW_MACROS = "Macros"  -- GlobalStrings MACROS

-- Knöpfe
L.BTN_SET_POINT = "Placer le point"  -- Begriffe: BONUS_TALENTS
L.BTN_SET_DUE = "Placer les points prévus (%d)"  -- Begriffe: BONUS_TALENTS
L.BTN_VIEW = "Voir"
L.BTN_FIND_TRAINER = "Trouver un maître"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.BTN_FIND_PET_TRAINER = "Trouver un dresseur de familiers"  -- Begriffe: PETS; zu prüfen
L.BTN_LEARN_RECOMMENDED = "Apprendre ce qui est recommandé"  -- Begriffe: LEARN, VIDEO_OPTIONS_RECOMMENDED
L.BTN_IMPORT = "Importer"  -- GlobalStrings HUD_EDIT_MODE_IMPORT_LAYOUT
L.BTN_CANCEL = "Annuler"  -- GlobalStrings CANCEL
L.BTN_RESET = "Réinitialiser"  -- GlobalStrings RESET

-- Status (Rahmenfarben)
L.STATUS_LEARNED = "Appris"  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.STATUS_NEXT_STEP = "Prochaine étape"
L.STATUS_CATCHUP = "À rattraper"
L.STATUS_OPTIONAL = "Optionnel"  -- Begriffe: OPTIONAL
L.STATUS_SKIP = "Passer"  -- GlobalStrings RENOWN_LEVEL_UP_SKIP_BUTTON
L.STATUS_UNAVAILABLE = "Indisponible"  -- Begriffe: UNAVAILABLE
L.STATUS_DONE = "Terminé"  -- Begriffe: DONE
L.STATUS_DETECTED = "détecté"
L.STATUS_CHECK_INGAME = "à vérifier en jeu"
L.STATUS_OTHER_CLASS = "autre classe"  -- Begriffe: CLASS

-- Nachholen
L.CATCHUP_SUMMARY = "Jusqu’au niveau %d : %d en attente, %d terminés"
L.CATCHUP_OLDEST_FIRST = "les plus anciens d’abord"
L.CATCHUP_NOT_IN_SPELLBOOK = "absent du grimoire"  -- Begriffe: SPELLBOOK
L.CATCHUP_MARK = "Cocher"
L.CATCHUP_UNMARK = "Décocher"

-- Talente
L.TALENT_RANK = "Rang %d/%d"  -- GlobalStrings TOOLTIP_TALENT_RANK
L.TALENT_UNSPENT = "Talents restants : %s"  -- GlobalStrings UNSPENT_TALENT_POINTS
L.TALENT_POINTS = "Points de talent"  -- GlobalStrings BONUS_TALENTS
L.TALENT_DUE = "À placer : %s"
L.TALENT_PLAN_LEVELING = "Montée en niveau"  -- Begriffe: PLAYER_LEVEL_UP
L.TALENT_PLAN_RAID = "Raid"  -- GlobalStrings RAID
L.TALENT_CONFIRM_HINT = "Confirmez ensuite les points dans la fenêtre des talents."  -- Begriffe: TALENTS
L.TALENT_RESPEC_HINT = "Vous ne pouvez oublier vos talents qu’auprès de votre maître de classe."  -- Begriffe: CONFIRM_TALENT_WIPE_1, MINIMAP_TRACKING_TRAINER_CLASS
L.TALENT_DUAL_SPEC = "Double spécialisation"  -- GlobalStrings LEVEL_UP_DUALSPEC
L.TALENT_SPEC_PRIMARY = "Principale"  -- GlobalStrings DUAL_SPEC_PRIMARY
L.TALENT_SPEC_SECONDARY = "Secondaire"  -- GlobalStrings DUAL_SPEC_SECONDARY

-- Lehrer
L.TRAINER_CLASS = "Maître de classe"  -- GlobalStrings MINIMAP_TRACKING_TRAINER_CLASS
L.TRAINER_PET = "Dresseur de familiers"  -- Begriffe: PETS, TRAINING_POINTS_LABEL; zu prüfen
L.TRAINER_STABLE = "Maître des écuries"  -- GlobalStrings MINIMAP_TRACKING_STABLEMASTER
L.TRAINER_NOTHING = "Rien de nouveau chez le maître."  -- Begriffe: TUTORIAL_TITLE14
L.TRAINER_ONLY_OPTIONAL = "Uniquement des rangs facultatifs chez le maître."  -- Begriffe: TUTORIAL_TITLE14, TOOLTIP_TALENT_RANK, OPTIONAL
L.TRAINER_WAYPOINT_SET = "Destination définie : %s"  -- Begriffe: MAP_PIN
L.TRAINER_NONE_ON_CONTINENT = "Aucun maître correspondant n’est connu sur ce continent. Le plus proche se trouve à %s."  -- Begriffe: CONTINENT
L.TRAINER_NONE_KNOWN = "Aucun maître n’est encore connu pour votre classe et votre faction."  -- Begriffe: CLASS, FACTION
L.TRAINER_SAVED = "Maître enregistré : %s"
L.TRAINER_UNVERIFIED = "Emplacement pas encore confirmé en jeu"
L.TRAINER_FIND_LEFT = "Clic gauche : marquer le maître de classe le plus proche sur la carte"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS, MAP_PIN
L.TRAINER_FIND_RIGHT = "Clic droit : marquer le dresseur de familiers le plus proche"  -- zu prüfen
L.TRAINER_FOUND = "Maître le plus proche : %s, %s, à %d mètres."
L.TALENT_WORD_NEXT = "Suivant"
L.TALENT_TIP_NEXT = "Suivant selon le guide : rang %d sur %d."
L.TALENT_TIP_CATCHUP = "À faire selon le guide depuis le niveau %d : rang %d sur %d."
L.TALENT_TIP_LATER = "Selon le guide, rang %d à partir du niveau %d (%d au total)."
L.TALENT_TIP_DONE = "Terminé selon le guide (%d rangs)."
L.TALENT_TIP_NOT_IN_GUIDE = "Ne fait pas partie de votre guide."
L.ROUTE_FOUND = "Maître le plus proche : %s, %s."
L.ROUTE_HEADER = "Comment y aller (le repère indique toujours l’étape suivante) :"  -- Begriffe: MAP_PIN
L.ROUTE_BOAT = "%s : prendre le bateau pour %s."
L.ROUTE_ZEPPELIN = "%s : prendre le zeppelin pour %s."
L.ROUTE_SKYCUTTER = "%s : prendre l’aéronef pour %s."  -- zu prüfen
L.ROUTE_TRAM = "%s : prendre le tram des profondeurs pour %s."  -- zu prüfen
L.ROUTE_PORTAL = "%s : entrer dans le grand arbre et prendre le portail lumineux pour %s."
L.ROUTE_LAST = "Rejoindre le maître : %s"
L.ROUTE_NEXT = "Étape suivante : %s"
L.TRAINER_NONE_PET = "Aucun dresseur de familiers n’est encore connu pour votre faction."  -- Begriffe: FACTION; zu prüfen
L.TRAINER_PET_ONLY_HUNTER = "Les dresseurs de familiers ne servent qu’aux chasseurs."  -- zu prüfen
L.TRAINER_ERR_COMBAT = "Mentor Forever ne peut pas chercher de maître en combat. Réessayez ensuite."  -- Begriffe: COMBAT
L.TRAINER_ERR_DATA = "Les données des maîtres sont absentes. L’addon « Mentor Forever – Data » est-il installé et activé ?"  -- Begriffe: ADDON_LIST
L.TRAINER_LEARNED_COUNT = "Appris : %d"  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.TRAINER_NOT_ENOUGH_MONEY = "Pas assez d’argent pour tout ce qui est recommandé. Il vous manque %s."  -- Begriffe: ERR_NOT_ENOUGH_MONEY, VIDEO_OPTIONS_RECOMMENDED
L.TRAINER_LEVEL_SHORT = "niv. %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_LEARN = "Selon le guide : à apprendre au niveau %d."  -- Begriffe: LEARN, UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_CATCHUP = "À rattraper : le guide le prévoit au niveau %d."  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_OPTIONAL = "Facultatif à partir du niveau %d, s’il vous reste de l’argent."  -- Begriffe: OPTIONAL, UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_SKIP = "Le guide fait l’impasse dessus."  -- Begriffe: RENOWN_LEVEL_UP_SKIP_BUTTON
L.TRAINER_TIP_LEARNED = "Déjà appris."  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.TRAINER_TIP_LOCKED = "Pas encore disponible. Selon le guide : %s à partir du niveau %d."  -- Begriffe: UNAVAILABLE, UNIT_LEVEL_TEMPLATE
L.TRAINER_LEARN_RECOMMENDED_HINT = "Apprend tout ce que le guide recommande jusqu’à votre niveau, dans la limite de votre argent ou de vos points d’entraînement. Les éléments facultatifs ou à passer sont ignorés."  -- Begriffe: LEARN, VIDEO_OPTIONS_RECOMMENDED, TRAINING_POINTS_LABEL
L.TRAINER_COST = "Coût :"  -- GlobalStrings COSTS_LABEL
L.TRAINER_POINTS_AMOUNT = "%s PE"  -- GlobalStrings TRAINING_POINTS_ABBREV
L.TRAINER_NOT_ENOUGH_POINTS = "Pas assez de points d’entraînement pour tout ce qui est recommandé. Il vous en manque %s."  -- Begriffe: SPELL_FAILED_TRAINING_POINTS, TRAINING_POINTS_LABEL, VIDEO_OPTIONS_RECOMMENDED
L.TRAINER_BUYING = "Apprentissage : %s"  -- Begriffe: LEARN

-- Makros
L.MACRO_UPDATED = "Macro mise à jour : %s"  -- Begriffe: MACRO
L.MACRO_SLOTS = "Utilisées : %d sur %d macros du personnage"  -- Begriffe: CHARACTER_SPECIFIC_MACROS, MACROS
L.MACRO_REPLACES = "remplace %s"  -- Begriffe: REPLACE

-- Import
L.IMPORT_TITLE = "Importer un guide"  -- Begriffe: HUD_EDIT_MODE_IMPORT_LAYOUT
L.IMPORT_CHECK = "Vérifier"
L.IMPORT_DELETE_CONFIRM = "Supprimer vraiment le guide %s ? Votre progression associée sera perdue."  -- Begriffe: DELETE

-- Guide-Liste
L.GUIDES_AUTO_SELECTED = "choisi automatiquement pour %s"
L.GUIDE_BY = "par %s"
L.GUIDE_UPDATED = "Mis à jour : %s"

-- Optionen
L.SETTINGS_LANGUAGE = "Langue"  -- GlobalStrings LANGUAGE
L.SETTINGS_LANGUAGE_AUTO = "Automatique (langue du jeu)"  -- Begriffe: LANGUAGE
L.SETTINGS_LANGUAGE_NOTE = "Les noms des sorts, talents et objets s’affichent toujours dans la langue de votre jeu."  -- Begriffe: SPELLS, TALENTS
L.SETTINGS_MINIMAP = "Afficher le bouton de la minicarte"  -- Begriffe: MINIMAP_LABEL, SHOW
L.SETTINGS_LEVEL_CARD = "Afficher la carte de niveau lors d’une montée de niveau"  -- Begriffe: PLAYER_LEVEL_UP, SHOW
L.SETTINGS_TALENT_HIGHLIGHT = "Mettre en évidence le prochain point de talent dans la fenêtre des talents"  -- Begriffe: BONUS_TALENTS
L.SETTINGS_TRAINER_COLORS = "Colorer la fenêtre du maître selon le guide"  -- Begriffe: TUTORIAL_TITLE14
L.SETTINGS_TALENT_COLORS = "Marquer la fenêtre des talents selon le guide"  -- Begriffe: TALENTS
L.SETTINGS_TOMTOM = "Utiliser TomTom pour les points de passage s’il est installé"
L.SETTINGS_MAP_TAMING = "Afficher les lieux de domptage sur la carte (Chasseur)"  -- Begriffe: WORLD_MAP, NOT_TAMEABLE

-- Karte und Zähm-Orte
L.MAP_PIN_TAMEABLE = "Domptable : %s"  -- Begriffe: NOT_TAMEABLE, PET_SPELLS_TEMPLATE
L.MAP_PIN_ABILITIES = "|cffffd200Techniques quand dressé(e) : |r%s"  -- GlobalStrings PET_SPELLS_TEMPLATE
L.MAP_PIN_LEVEL = "Niveau %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.MAP_PIN_TOO_HIGH = "Domptable à partir du niveau %d"  -- Begriffe: NOT_TAMEABLE, UNIT_LEVEL_TEMPLATE
L.MAP_PIN_WAYPOINT_FAILED = "Impossible de définir la destination."  -- Begriffe: MAP_PIN
L.MAP_PIN_TRAINER = "Maître : %s"  -- Begriffe: TUTORIAL_TITLE14
L.MAP_FILTER_TAMING = "Lieux de domptage"  -- Begriffe: TAMEABLE
L.MAP_PIN_CLICK = "Cliquez pour en faire votre destination"
L.MAP_PIN_FAILED = "Impossible de placer un repère cartographique sur cette carte."  -- Begriffe: MAP_PIN

-- Zähmen: besondere Tiere (Reiter im Fenster, nur Jäger)
L.WINDOW_TAB_TAMING = "Domptage"  -- Begriffe: TAMEABLE
L.TAMING_INTRO = "Bêtes particulières à dompter : bêtes rares, apparences inhabituelles et capacités particulières. Survolez une bête pour la voir en 3D. « Destination » marque l’endroit le plus proche."  -- Begriffe: TAMEABLE, MAP_LEGEND_RARE, ABILITIES
L.TAMING_VIEW_LEARN = "Apprendre des techniques"  -- Begriffe: ABILITIES, PET_SPELLS_TEMPLATE
L.TAMING_VIEW_SPECIAL = "Bêtes particulières"
L.TAMING_LEARN_INTRO = "Les rangs supérieurs de nombreuses techniques de familier s’obtiennent en domptant. Pour chaque technique, vous voyez le meilleur rang pour votre niveau et le suivant, chacun avec une bête qui l’enseigne. Survolez pour voir la bête en 3D ; « Destination » marque l’endroit où elle vit."  -- Begriffe: PET_SPELLS_TEMPLATE, TAMEABLE
L.PET_LEARN_NOW = "Meilleur rang pour votre niveau"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_LEARN_NEXT = "Rang suivant"  -- Begriffe: NEXT
L.PET_RANK_FROM_LEVEL = "À partir du niveau %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_BEST_TAMER = "Bête conseillée : %s, %s"
L.TAMING_NOW = "Domptable maintenant"  -- Begriffe: TAMEABLE
L.TAMING_LATER = "À un niveau supérieur"  -- Begriffe: PETTAME_TOOHIGHLEVEL
L.TAMING_TAG_RARE = "Rare"  -- GlobalStrings MAP_LEGEND_RARE
L.TAMING_TAG_RAREELITE = "Élite rare"  -- GlobalStrings MAP_LEGEND_RAREELITE
L.TAMING_TAG_ELITE = "Élite"  -- GlobalStrings ELITE
L.TAMING_TAG_EXOTIC = "Domptable (exotique)"  -- GlobalStrings TAMEABLE_EXOTIC
L.TAMING_TAG_LOOK = "Apparence inhabituelle"
L.TAMING_TAG_ABILITY = "Capacité particulière"  -- Begriffe: ABILITIES, SPECIAL
L.TAMING_TAG_NEW = "Nouveau dans Forever"  -- Begriffe: NEW
L.TAMING_EMPTY = "Aucune bête particulière n’est encore répertoriée pour votre faction."  -- Begriffe: FACTION
L.TAMING_ERR_COMBAT = "Mentor Forever ne peut pas charger les données de domptage en combat. Rouvrez l’onglet ensuite."
L.TAMING_PREVIEW_WAIT = "Le modèle 3D apparaît dès que le jeu connaît cette bête."  -- Begriffe: MODEL
L.BTN_WAYPOINT = "Destination"  -- Begriffe: MAP_PIN
L.TAMING_ONLY_HUNTER = "Seuls les chasseurs peuvent dompter des bêtes."  -- Begriffe: PETTAME_UNITSCANTTAME
L.TAMING_TAB_OFF = "L’onglet « Domptage » est désactivé dans les options de Mentor Forever."
L.SETTINGS_TAMING_TAB = "Onglet « Domptage » avec des bêtes particulières dans la fenêtre (Chasseur)"

-- Kern: Fenster
L.WINDOW_TITLE = "Mentor Forever"
L.WINDOW_HEADER = "Niveau %d · %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.WINDOW_TAB_NOW = "Maintenant"
L.WINDOW_TAB_LEVELS = "Niveaux"  -- Begriffe: GUILD_RECRUITMENT_LEVEL
L.WINDOW_TAB_MACROS = "Macros"  -- GlobalStrings MACROS
L.WINDOW_TAB_TIPS = "Conseils"
L.WINDOW_CATCHUP = "Rattrapage"
L.WINDOW_PET_WAITING = "En attente de votre familier"  -- Begriffe: PETS
L.WINDOW_NEXT = "Ensuite"  -- Begriffe: NEXT
L.WINDOW_TIP = "Conseil"
L.WINDOW_SETTINGS = "Réglages"  -- GlobalStrings SETTINGS
L.WINDOW_ALL_DONE = "Tout est fait jusqu’au niveau %d."
L.WINDOW_NO_GUIDE = "Il n’existe pas encore de guide pour votre classe. Dans les Réglages, vous pouvez en importer un ou en faire créer un."  -- Begriffe: SETTINGS, CLASS
L.WINDOW_MODULE_OFF = "Le module %s est désactivé. Activez-le dans la liste des add-ons et rechargez l’interface."  -- Begriffe: ADDON_LIST, ADDON_DISABLED, RELOADUI
L.WINDOW_UNKNOWN_HINT = "Le jeu ne fournit aucune information à ce sujet. Vérifiez par vous-même."
L.CLOSE = "Fermer"  -- GlobalStrings CLOSE
L.RESET_DONE = "Taille et position de la fenêtre réinitialisées."  -- Begriffe: RESET
L.COPY_TITLE = "Copier le texte"  -- Begriffe: MENU_EDIT_COPY
L.COPY_HINT = "Le texte est sélectionné. Appuyez sur Ctrl+C pour le copier (Cmd+C sur Mac)."  -- Begriffe: MENU_EDIT_COPY
L.DEBUG_TITLE = "Mentor Forever – Diagnostic"
L.SPELL_LOADING = "Sort %d (chargement)"  -- Begriffe: SPELLS
L.SLASH_HELP = "Commandes : /mentor (fenêtre), /mentor import, /mentor options, /mentor talents, /mentor trainer, /mentor pettrainer, /mentor tame, /mentor feedback, /mentor debug, /mentor reset. Forme courte : /mf"  -- Begriffe: COMMAND

-- Kern: Stufe und Aufgaben
L.LEVEL_HEADER = "Niveau %d"  -- GlobalStrings UNIT_LEVEL_TEMPLATE
L.LEVEL_CURRENT = "votre niveau"
L.LEVEL_TALENT = "Talent : %s %d/%d"  -- Begriffe: TALENT, TOOLTIP_TALENT_RANK
L.LEVELUP_SUMMARY = "Niveau %d : %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.LEVELUP_TALENT = "point de talent dans %s"  -- Begriffe: BONUS_TALENTS
L.LEVELUP_TRAINER = "chez le maître : %s"  -- Begriffe: TUTORIAL_TITLE14
L.LEVELUP_MACRO = "macro %s"  -- Begriffe: MACRO
L.LEVELUP_NOTHING = "rien de nouveau"
L.TASK_TALENT = "Point de talent : %s %d/%d"  -- Begriffe: BONUS_TALENTS
L.TASK_TRAINER = "Apprendre auprès du maître"  -- Begriffe: LEARN, TUTORIAL_TITLE14
L.TASK_PET = "Apprendre auprès du dresseur de familiers"  -- Begriffe: LEARN, PETS; zu prüfen
L.WINDOW_PET_UNKNOWN_HINT = "Chez le dresseur de familiers, vous payez en argent. Mentor y reconnaît ce que vous avez déjà acheté, y compris grâce aux prérequis des rangs supérieurs."  -- Begriffe: PETS, ERR_NOT_ENOUGH_MONEY; zu prüfen
L.TASK_PET_TEACH = "Enseigner à votre familier"  -- Begriffe: PETS; zu prüfen
L.PET_TEACH_HINT = "Acheté. Ouvrez Dressage des bêtes dans votre grimoire et enseignez-le à votre familier ; cela coûte ses points d’entraînement."  -- Begriffe: TRAINING_POINTS_LABEL, PETS; zu prüfen
L.PET_PREFIX = "Technique de familier"  -- Begriffe: PET_SPELLS_TEMPLATE, PETS
L.PET_FROM_TRAINER = "Auprès du dresseur de familiers"  -- Begriffe: PETS; zu prüfen
L.PET_FROM_TAMING = "En domptant : %s"  -- Begriffe: NOT_TAMEABLE
L.PET_TAMER = "%s (%s, niveau %s)"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_FROM_TAMING_NONE = "En domptant (aucune bête à l’emplacement connu)"  -- Begriffe: NOT_TAMEABLE
L.PET_LEVEL_TP = "Familier niveau %d, %d points d’entraînement"  -- Begriffe: PETS, UNIT_LEVEL_TEMPLATE, TRAINING_POINTS_LABEL
L.PET_WAIT_LEVEL = "À partir du niveau %d du familier. Votre familier est niveau %d."  -- Begriffe: PETS, UNIT_LEVEL_TEMPLATE
L.PET_CALL_HINT = "Appelez votre familier pour que Mentor voie son niveau. Pas encore de familier ? Domptez d’abord une bête."  -- Begriffe: PETS
L.PET_ONLY_FAMILIES = "Uniquement : %s"
L.PET_NOT_FAMILIES = "Toutes sauf : %s"
L.PET_CHECK = "Niveau à vérifier : les sources divergent"
L.TASK_MACRO = "Créer la macro : %s"  -- Begriffe: MACRO
L.TASK_MACRO_PLACE = "Placer la macro sur la barre : %s"  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.MACRO_PICKUP = "Glisser sur la barre"  -- Begriffe: ACTIONBARS_LABEL
L.MACRO_PICKUP_HINT = "Cliquez : la macro suit votre curseur. Déposez-la sur un emplacement libre de votre barre d’actions."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.MACRO_NOT_ON_BAR = "Créée, mais pas encore sur une barre d’actions."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.STATUS_LEARN = "Apprendre"  -- GlobalStrings LEARN
L.STATUS_INFO = "Remarque"
L.STATUS_OPEN = "À faire"
L.TALENTS_SCAN_TITLE = "Arbre de talents du jeu"  -- Begriffe: TALENTS
L.TALENTS_SCAN_NONE = "Le jeu ne fournit pas de données de talents pour le moment. Ouvrez une fois la fenêtre des talents et réessayez."  -- Begriffe: TALENTS

-- Kern: Makros
L.MACRO_CREATE = "Créer"
L.MACRO_UPDATE = "Mettre à jour"
L.MACRO_FROM_LEVEL = "à partir du niveau %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.MACRO_DONE = "La macro « %s » a été créée. Faites-la glisser sur votre barre d’actions."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.TOOL_HEADER = "Outils de Mentor"  -- Begriffe: MACROS
L.TOOL_WINDOW = "Ouvrir la fenêtre du guide"
L.TOOL_WINDOW_NAME = "Mentor Forever"
L.TOOL_TAME = "Ouvrir l’onglet Domptage"  -- Begriffe: TAMEABLE
L.TOOL_TAME_NAME = "Domptage"  -- Begriffe: TAMEABLE
L.TOOL_TAME_HINT = "Ouvre l’onglet Domptage : bêtes particulières et quelle bête enseigne quelle technique de familier."  -- Begriffe: TAMEABLE, PETS
L.TOOL_ERR_TAKEN = "Vous avez déjà une macro nommée « %s ». Mentor ne l’écrasera pas ; renommez-la et réessayez."  -- Begriffe: MACRO
L.TOOL_WINDOW_HINT = "Ouvre et ferme la fenêtre du guide."
L.TOOL_TRAINER_NAME = "Maître"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.TOOL_TRAINER_HINT = "Indique sur la carte le maître de classe le plus proche de votre faction."  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.TOOL_PET_TRAINER_NAME = "Dresseur"  -- Begriffe: PETS; zu prüfen
L.TOOL_PET_TRAINER_HINT = "Indique sur la carte le dresseur de familiers le plus proche de votre faction."  -- Begriffe: PETS; zu prüfen
L.MACRO_DRAG_HINT = "Cliquez ou faites glisser : créez la macro et placez-la sur votre barre d’actions."  -- Begriffe: ACTIONBARS_LABEL, DRAG_MODEL
L.MACRO_ERR_COMBAT = "Mentor Forever ne peut pas créer de macros en combat."  -- Begriffe: COMBAT, MACROS
L.MACRO_ERR_FULL = "Plus de place pour les macros. Supprimez une ancienne macro."  -- Begriffe: MACROS, DELETE
L.MACRO_ERR_TOOLONG = "La macro dépasserait 255 caractères."  -- Begriffe: MACROFRAME_CHAR_LIMIT
L.MACRO_ERR_LOADING = "Les noms des sorts sont encore en cours de chargement. Réessayez dans un instant."  -- Begriffe: SPELLS
L.MACRO_ERR_API = "Le jeu ne le permet pas pour le moment."

-- Kern: Minikarte
L.MINIMAP_LEFT = "Clic gauche : ouvrir ou fermer la fenêtre"  -- Begriffe: CLOSE
L.MINIMAP_RIGHT = "Clic droit : Réglages"  -- Begriffe: SETTINGS, HELPFRAME_REPORT_PLAYER_RIGHT_CLICK
L.MINIMAP_DRAG = "Glisser : déplacer le bouton"  -- Begriffe: DRAG_MODEL
L.MINIMAP_OPEN_COUNT = "Tâches en attente : %d"

-- Kern: Optionen
L.SETTINGS_GUIDES = "Guides pour votre classe"  -- Begriffe: CLASS
L.SETTINGS_ACTIVE = "actif"
L.SETTINGS_BUILTIN = "intégré"
L.SETTINGS_IMPORTED = "importé"
L.SETTINGS_USE = "Utiliser"
L.SETTINGS_EXPORT = "En texte"
L.SETTINGS_DELETE = "Supprimer"  -- Begriffe: DELETE
L.SETTINGS_DELETE_CONFIRM = "Supprimer le guide « %s » ? Cette action est irréversible."  -- Begriffe: DELETE
L.SETTINGS_IMPORT = "Importer un guide…"  -- Begriffe: HUD_EDIT_MODE_IMPORT_LAYOUT
L.SETTINGS_OPEN_ON_LEVEL = "Ouvrir la fenêtre lors d’une montée de niveau (jamais en combat)"  -- Begriffe: PLAYER_LEVEL_UP, COMBAT
L.SETTINGS_CREATE_TITLE = "Créer votre propre guide"
L.SETTINGS_CREATE_HOWTO = "1. Sélectionnez le texte ci-dessous et copiez-le avec Ctrl+C (Cmd+C sur Mac).\n2. Collez-le dans une discussion avec une IA (par ex. Claude) et répondez à ses questions sur votre classe, votre style de jeu et vos souhaits.\n3. À la fin, l’IA fournit un texte d’importation qui commence par !MENTOR1!. Copiez-le en entier.\n4. Cliquez ici sur « Importer un guide… », collez le texte, vérifiez-le et appliquez-le.\nMentor Forever vérifie chaque entrée par rapport au jeu et affiche les erreurs avec leur numéro de ligne."  -- Begriffe: MENU_EDIT_COPY, APPLY
L.SETTINGS_PROMPT_SELECT = "Tout sélectionner"  -- GlobalStrings MENU_EDIT_SELECT_ALL
L.SETTINGS_PROMPT_COPY_HINT = "Sélectionné. Appuyez maintenant sur Ctrl+C (Cmd+C sur Mac)."  -- Begriffe: MENU_EDIT_COPY

-- Kern: Import
L.IMPORT_HINT = "Collez le texte d’importation (il commence par !MENTOR1!) avec Ctrl+V (Cmd+V sur Mac), puis cliquez sur « Vérifier »."  -- Begriffe: MENU_EDIT_PASTE
L.IMPORT_APPLY = "Appliquer"  -- GlobalStrings APPLY
L.IMPORT_CLEAR = "Effacer"  -- Begriffe: CLEAR
L.IMPORT_REPLACES = "Remplace votre guide existant ayant le même identifiant."  -- Begriffe: REPLACE
L.IMPORT_REPLACES_BUILTIN = "Remplace le guide intégré (version du %s)."  -- Begriffe: REPLACE
L.IMPORT_OLDER_THAN_BUILTIN = "Pas plus récent que le guide intégré (version du %s). Mentor continue d’utiliser le guide intégré ; donnez à votre guide son propre identifiant ou une date plus récente."
L.IMPORT_OK = "Valide : « %s » pour %s. Points de talent : %d, niveaux avec maître : %d, macros : %d."  -- Begriffe: BONUS_TALENTS, TUTORIAL_TITLE14, MACROS
L.IMPORT_SAVED = "Le guide « %s » est enregistré et actif."
L.IMPORT_ERRORS = "Erreurs : %d. Le guide ne peut pas être importé en l’état :"
L.IMPORT_WARNINGS = "Remarques (%d) :"
L.IMPORT_LINE = "Ligne %d : %s"
L.GUIDE_REJECTED = "Le guide intégré %s contient des erreurs et n’a pas été chargé. Détails : /mentor debug"

-- Kern: Import-Fehler (Core/Format.lua, Core/Json.lua)
L.IMPORT_ERR_empty = "Le champ est vide."
L.IMPORT_ERR_header = "L’en-tête !MENTOR1! est manquant. Copiez le texte en entier."
L.IMPORT_ERR_json_empty = "Le contenu après l’en-tête est manquant."
L.IMPORT_ERR_json_toolong = "Le texte est trop long."
L.IMPORT_ERR_json_string = "Un texte entre guillemets n’est pas fermé."
L.IMPORT_ERR_json_newline = "Saut de ligne au milieu d’un texte. Écrivez \\n pour un saut de ligne."
L.IMPORT_ERR_json_escape = "Caractère non valide après \\."
L.IMPORT_ERR_json_number = "Nombre non valide."
L.IMPORT_ERR_json_value = "Aucune valeur valide ici."
L.IMPORT_ERR_json_key = "Un nom de champ entre guillemets est attendu ici (ou il y a une virgule en trop)."
L.IMPORT_ERR_json_colon = "Il manque les deux-points après le nom du champ."
L.IMPORT_ERR_json_comma = "Il manque ici une virgule ou un crochet fermant."
L.IMPORT_ERR_json_duplicate = "Le champ « %s » apparaît deux fois."
L.IMPORT_ERR_json_depth = "Imbrication trop profonde."
L.IMPORT_ERR_json_eof = "Le texte s’arrête trop tôt. A-t-il été copié en entier ?"
L.IMPORT_ERR_json_trailing = "Du texte suit la fin du guide."
L.IMPORT_ERR_json_internal = "Erreur inattendue lors de la lecture."
L.IMPORT_ERR_notObject = "Le guide doit commencer par {."
L.IMPORT_ERR_format = "« format » doit valoir \"mentor-guide\"."
L.IMPORT_ERR_version = "La version %s n’est pas prise en charge (attendue : 1)."  -- Begriffe: VERSION
L.IMPORT_ERR_id = "« id » est manquant ou non valide (uniquement des minuscules, des chiffres et des tirets)."
L.IMPORT_ERR_class = "Classe inconnue « %s »."  -- Begriffe: CLASS, UNKNOWN
L.IMPORT_ERR_otherClass = "Ce guide est prévu pour %s, pas pour votre classe. Il n’apparaît que pour les personnages concernés."  -- Begriffe: CLASS
L.IMPORT_ERR_date = "« %s » n’est pas une date au format AAAA-MM-JJ."
L.IMPORT_ERR_missing = "« %s » est manquant."  -- Begriffe: ADDON_MISSING
L.IMPORT_ERR_type = "« %s » n’a pas le bon type (attendu : %s)."
L.IMPORT_ERR_emptyText = "« %s » est vide."
L.IMPORT_ERR_textNotObject = "« %s » doit contenir des langues, par ex. { \"de\": \"…\" }."
L.IMPORT_ERR_tooLong = "« %s » est trop long (%s caractères maximum)."
L.IMPORT_ERR_tooMany = "« %s » contient trop d’entrées (%s maximum)."
L.IMPORT_ERR_range = "« %s » doit être compris entre %s et %s."
L.IMPORT_ERR_unknownField = "Champ inconnu dans %s : « %s » (ignoré)."
L.IMPORT_ERR_unknownLanguage = "Langue inconnue dans %s : « %s » (ignorée)."  -- Begriffe: LANGUAGE
L.IMPORT_ERR_key = "%s : « key » est manquant ou non valide."
L.IMPORT_ERR_duplicateKey = "%s : l’identifiant « %s » existe déjà."
L.IMPORT_ERR_duplicateLevel = "%s : le niveau %s existe déjà."  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.IMPORT_ERR_sameCell = "%s se trouve sur la même case que « %s »."
L.IMPORT_ERR_overMax = "%s : « %s » a plus de points que ses %s rangs."  -- Begriffe: TOOLTIP_TALENT_RANK
L.IMPORT_ERR_unknownTalent = "%s : le talent « %s » ne figure pas dans « talents »."  -- Begriffe: TALENT
L.IMPORT_ERR_talentNotFound = "Le talent « %s » est introuvable dans l’arbre de talents. Il ne sera pas coché automatiquement."  -- Begriffe: TALENT
L.IMPORT_ERR_do = "%s : « do » doit valoir learn, skip, optional ou info, pas « %s »."
L.IMPORT_ERR_needsSpells = "%s : apprendre ou passer nécessite des ID de sort. Sinon, utilisez \"do\": \"info\" avec un texte."  -- Begriffe: LEARN, RENOWN_LEVEL_UP_SKIP_BUTTON, SPELLS
L.IMPORT_ERR_spellId = "%s : « %s » n’est pas un ID de sort."  -- Begriffe: SPELLS
L.IMPORT_ERR_noSuchSpell = "%s : l’ID de sort %s n’existe pas dans le jeu."  -- Begriffe: SPELLS
L.IMPORT_ERR_token = "%s : l’espace réservé {%s} n’est pas valide. Seul {spell:ID} est autorisé."
L.IMPORT_ERR_replaces = "%s : remplace une macro qui n’existe pas (« %s »)."  -- Begriffe: MACRO, REPLACE
L.IMPORT_ERR_icon = "%s : icône non valide (ignorée)."
L.IMPORT_HINT_LINK = "Ou un lien de talents de talentsforever.com : il remplace les talents de votre guide."
L.LINK_POINTS = "Talents du lien : %d / %d / %d points."
L.LINK_ORDER_GUESSED = "Le lien ne contient pas d’ordre. Mentor répartit les points arbre par arbre, de haut en bas ; vérifiez l’ordre dans l’onglet Niveaux."
L.LINK_ORDER_PARTIAL = "L’ordre du lien est incomplet. Mentor répartit les points restants arbre par arbre, de haut en bas."
L.LINK_BASE = "Maître, macros, conseils et notes restent ceux de « %s »."
L.LINK_NO_BASE = "Il n’y a pas de guide pour cette classe. Le nouveau guide ne contient que les talents."
L.IMPORT_ERR_link_bad = "Ce n’est pas un lien de talents talentsforever.com. Copiez le lien depuis la barre d’adresse de la page."
L.IMPORT_ERR_link_class = "Le lien ne contient aucune classe connue."
L.IMPORT_ERR_link_oldVersion = "Le lien a été créé pour d’anciens arbres de talents. Ouvrez-le sur talentsforever.com, puis recopiez le lien depuis la barre d’adresse."
L.IMPORT_ERR_link_tooMany = "Le lien répartit plus de 51 points de talent."
L.IMPORT_ERR_link_empty = "Le lien ne contient aucun point de talent."
L.IMPORT_ERR_link_combat = "Mentor ne peut pas charger les données de talents en combat. Réessayez après le combat."
L.IMPORT_ERR_link_data = "Les données de talents sont absentes. L’addon « Mentor Forever – Data » est-il installé et activé ?"  -- Begriffe: ADDON_LIST
L.IMPORT_ERR_link_noTalents = "Le module de données ne contient pas les arbres de talents de cette classe. Veuillez mettre Mentor Forever à jour."
L.IMPORT_ERR_race = "%s : peuple inconnu « %s » (autorisés : HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE). L’entrée n’est affichée pour aucun peuple."
L.IMPORT_ERR_wowhead = "« wowhead » n’est pas un lien Wowhead (ignoré)."

-- Kern: Feedback (Core/Feedback.lua, UI/Feedback.lua)
L.FEEDBACK_BUTTON = "Commentaires"  -- Begriffe: HELPFRAME_SUGGESTION_BUTTON_DESCRIPTION
L.FEEDBACK_TITLE = "Mentor Forever – Commentaires"
L.FEEDBACK_TOOLTIP = "Signaler un bug, envoyer une idée ou un compliment."  -- Begriffe: BUG_BUTTON, HELPFRAME_BUG_BUTTON_DESCRIPTION
L.FEEDBACK_INTRO = "Le jeu ne peut pas ouvrir de liens. Sélectionnez un lien, copiez-le avec Ctrl+C (Cmd+C sur Mac) et collez-le dans votre navigateur."  -- Begriffe: MENU_EDIT_COPY
L.FEEDBACK_FORM = "Formulaire (sans connexion)"
L.FEEDBACK_FORM_MISSING = "Le formulaire n’est pas encore prêt. Utilisez GitHub en attendant."
L.FEEDBACK_GITHUB = "GitHub (avec un compte GitHub)"
L.FEEDBACK_INFO = "Bloc d’infos : version, classe, niveau, race, langue et guide, sans noms de personnage"  -- Begriffe: VERSION, CLASS, GUILD_RECRUITMENT_LEVEL, RACE, LANGUAGE
L.FEEDBACK_INFO_PASTE = "Si vous signalez un bug, collez-le dans le formulaire ou le ticket. Cela nous aide à reproduire le bug."  -- Begriffe: BUG_BUTTON
L.FEEDBACK_INFO_IN_LINK = "Le lien du formulaire le contient déjà. Pour GitHub, sélectionnez-le et copiez-le ici."  -- Begriffe: MENU_EDIT_COPY
