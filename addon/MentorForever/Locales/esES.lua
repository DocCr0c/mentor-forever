-- Mentor Forever: Oberflächentexte Spanisch (Spanien) (esES)
-- ERZEUGT von tools/locales/build_locales.py aus tools/locales/texts.py.
-- Nicht von Hand ändern, sondern texts.py anpassen und neu erzeugen.
-- Spielbegriffe: Blizzard GlobalStrings, WoW Forever 1.60.1.71139 (wago.tools).
-- Zauber-, Talent-, Gegenstands-, Klassen- und Zonennamen kommen zur Laufzeit aus dem Spiel.

local _, ns = ...
local L = ns.NewLocale("esES")

-- Allgemein
L.ADDON_NAME = "Mentor Forever"
L.ADDON_NOTES = "Tu guía en el juego: nivel, instructores, talentos y macros"  -- Begriffe: TUTORIAL_TITLE14, TALENTS, MACROS
L.ADDON_LOADED = "Mentor Forever %s cargado. Abre la guía con /mentor o /mf."
L.UNKNOWN = "Desconocido"  -- GlobalStrings UNKNOWN
L.YES = "Sí"  -- GlobalStrings YES
L.NO = "No"  -- GlobalStrings NO
L.NONE = "Ninguno"  -- GlobalStrings NONE
L.ALL = "Todo"  -- GlobalStrings ALL

-- Befehle
L.SLASH_UNKNOWN = "Comando desconocido: %s"  -- Begriffe: UNKNOWN, COMMAND
L.DEBUG_ON = "Los mensajes de diagnóstico están activados."
L.DEBUG_OFF = "Los mensajes de diagnóstico están desactivados."
L.DEBUG_MISSING_TEXTS = "Textos que faltan en %s: %d"

-- Kampf und Module
L.COMBAT_BLOCKED = "No puedes hacer eso mientras estás en combate"  -- GlobalStrings ERR_NOT_IN_COMBAT
L.COMBAT_BANNER = "En combate: la información sigue visible, los botones se bloquean hasta que termine el combate."  -- Begriffe: COMBAT
L.COMBAT_QUEUED = "Se hará después del combate."  -- Begriffe: COMBAT
L.MODULE_MISSING = "Falta el módulo %s. Vuelve a instalar Mentor Forever."  -- Begriffe: ADDON_MISSING
L.MODULE_LOAD_FAILED = "No se pudo cargar el módulo %s (%s)."

-- Guide-Fenster
L.WINDOW_MOVE_HINT = "Arrastra la barra de título para mover"  -- Begriffe: DRAG_MODEL
L.WINDOW_RESIZE_HINT = "Arrastra para cambiar el tamaño"  -- Begriffe: DRAG_MODEL
L.TAB_ROTATION = "Rotación"
L.TAB_RAID = "Banda"  -- GlobalStrings RAID
L.TAB_GUIDES = "Guías"

-- Stufe und Stufen-Karte
L.LEVEL_REQUIRES = "Necesitas ser de nivel %d"  -- GlobalStrings ITEM_MIN_LEVEL
L.LEVEL_RANGE = "Nivel %d a %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.LEVEL_NEXT = "Siguiente nivel: %s"
L.ROW_TALENT = "Talento"  -- GlobalStrings TALENT
L.ROW_TRAINER = "Instructor"  -- Begriffe: TUTORIAL_TITLE14, MINIMAP_TRACKING_TRAINER_CLASS
L.ROW_MACROS = "Macros"  -- GlobalStrings MACROS

-- Knöpfe
L.BTN_SET_POINT = "Asignar punto"  -- Begriffe: BONUS_TALENTS
L.BTN_SET_DUE = "Asignar puntos pendientes (%d)"  -- Begriffe: BONUS_TALENTS
L.BTN_VIEW = "Ver"
L.BTN_FIND_TRAINER = "Buscar instructor"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.BTN_FIND_PET_TRAINER = "Buscar instructor de mascotas"  -- Begriffe: PETS; zu prüfen
L.BTN_LEARN_RECOMMENDED = "Aprender lo recomendado"  -- Begriffe: LEARN, VIDEO_OPTIONS_RECOMMENDED
L.BTN_IMPORT = "Importar"  -- GlobalStrings HUD_EDIT_MODE_IMPORT_LAYOUT
L.BTN_CANCEL = "Cancelar"  -- GlobalStrings CANCEL
L.BTN_RESET = "Reiniciar"  -- GlobalStrings RESET

-- Status (Rahmenfarben)
L.STATUS_LEARNED = "Aprendido"  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.STATUS_NEXT_STEP = "Siguiente paso"
L.STATUS_CATCHUP = "Pendiente"
L.STATUS_OPTIONAL = "Opcional"  -- Begriffe: OPTIONAL
L.STATUS_SKIP = "Saltar"  -- GlobalStrings RENOWN_LEVEL_UP_SKIP_BUTTON
L.STATUS_UNAVAILABLE = "No disponible"  -- Begriffe: UNAVAILABLE
L.STATUS_DONE = "Hecho"  -- Begriffe: DONE
L.STATUS_DETECTED = "detectado"
L.STATUS_CHECK_INGAME = "comprobar en el juego"
L.STATUS_OTHER_CLASS = "otra clase"  -- Begriffe: CLASS

-- Nachholen
L.CATCHUP_SUMMARY = "Hasta el nivel %d: %d pendientes, %d hechas"
L.CATCHUP_OLDEST_FIRST = "las más antiguas primero"
L.CATCHUP_NOT_IN_SPELLBOOK = "no está en Hechizos"  -- Begriffe: SPELLBOOK
L.CATCHUP_MARK = "Marcar"
L.CATCHUP_UNMARK = "Desmarcar"

-- Talente
L.TALENT_RANK = "Rango %d/%d"  -- GlobalStrings TOOLTIP_TALENT_RANK
L.TALENT_UNSPENT = "Talentos sin usar: %s"  -- GlobalStrings UNSPENT_TALENT_POINTS
L.TALENT_POINTS = "Puntos de talento"  -- GlobalStrings BONUS_TALENTS
L.TALENT_DUE = "Pendiente: %s"
L.TALENT_PLAN_LEVELING = "Subir de nivel"  -- Begriffe: PLAYER_LEVEL_UP
L.TALENT_PLAN_RAID = "Banda"  -- GlobalStrings RAID
L.TALENT_CONFIRM_HINT = "Después confirma los puntos en la ventana de talentos."  -- Begriffe: TALENTS
L.TALENT_RESPEC_HINT = "Solo puedes olvidar tus talentos con tu instructor de clase."  -- Begriffe: CONFIRM_TALENT_WIPE_1, MINIMAP_TRACKING_TRAINER_CLASS
L.TALENT_DUAL_SPEC = "Doble especialización"  -- GlobalStrings LEVEL_UP_DUALSPEC
L.TALENT_SPEC_PRIMARY = "Principal"  -- GlobalStrings DUAL_SPEC_PRIMARY
L.TALENT_SPEC_SECONDARY = "Secundario"  -- GlobalStrings DUAL_SPEC_SECONDARY

-- Lehrer
L.TRAINER_CLASS = "Instructor de clase"  -- GlobalStrings MINIMAP_TRACKING_TRAINER_CLASS
L.TRAINER_PET = "Instructor de mascotas"  -- Begriffe: PETS, TRAINING_POINTS_LABEL; zu prüfen
L.TRAINER_STABLE = "Maestro de establos"  -- GlobalStrings MINIMAP_TRACKING_STABLEMASTER
L.TRAINER_NOTHING = "Nada nuevo con el instructor."  -- Begriffe: TUTORIAL_TITLE14
L.TRAINER_ONLY_OPTIONAL = "Solo hay rangos opcionales con el instructor."  -- Begriffe: TUTORIAL_TITLE14, TOOLTIP_TALENT_RANK, OPTIONAL
L.TRAINER_WAYPOINT_SET = "Destino marcado: %s"  -- Begriffe: MAP_PIN
L.TRAINER_NONE_ON_CONTINENT = "No se conoce ningún instructor adecuado en este continente. El más cercano está en %s."  -- Begriffe: CONTINENT
L.TRAINER_NONE_KNOWN = "Aún no se conoce ningún instructor para tu clase y facción."  -- Begriffe: CLASS, FACTION
L.TRAINER_SAVED = "Instructor guardado: %s"
L.TRAINER_UNVERIFIED = "Ubicación aún no confirmada en el juego"
L.TRAINER_FIND_LEFT = "Clic izquierdo: marcar en el mapa el instructor de clase más cercano"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS, MAP_PIN
L.TRAINER_FIND_RIGHT = "Clic derecho: marcar el instructor de mascotas más cercano"  -- zu prüfen
L.TRAINER_FOUND = "Instructor más cercano: %s, %s, a %d metros."
L.TALENT_WORD_NEXT = "Siguiente"
L.TALENT_TIP_NEXT = "Siguiente según la guía: rango %d de %d."
L.TALENT_TIP_CATCHUP = "Pendiente según la guía desde el nivel %d: rango %d de %d."
L.TALENT_TIP_LATER = "Según la guía, rango %d desde el nivel %d (%d en total)."
L.TALENT_TIP_DONE = "Completo según la guía (%d rangos)."
L.TALENT_TIP_NOT_IN_GUIDE = "No forma parte de tu guía."
L.ROUTE_FOUND = "Instructor más cercano: %s, %s."
L.ROUTE_HEADER = "Cómo llegar (la marca siempre señala el siguiente paso):"  -- Begriffe: MAP_PIN
L.ROUTE_BOAT = "%s: tomar el barco a %s."
L.ROUTE_ZEPPELIN = "%s: tomar el zepelín a %s."
L.ROUTE_SKYCUTTER = "%s: tomar la aeronave a %s."  -- zu prüfen
L.ROUTE_TRAM = "%s: tomar el tranvía subterráneo a %s."  -- zu prüfen
L.ROUTE_PORTAL = "%s: entrar en el gran árbol y tomar el portal luminoso a %s."
L.ROUTE_LAST = "Ir al instructor: %s"
L.ROUTE_NEXT = "Siguiente paso: %s"
L.TRAINER_NONE_PET = "Aún no se conoce ningún instructor de mascotas para tu facción."  -- Begriffe: FACTION; zu prüfen
L.TRAINER_PET_ONLY_HUNTER = "Los instructores de mascotas son solo para cazadores."  -- zu prüfen
L.TRAINER_ERR_COMBAT = "Mentor Forever no puede buscar instructores en combate. Inténtalo después."  -- Begriffe: COMBAT
L.TRAINER_ERR_DATA = "Faltan los datos de instructores. ¿Está instalado y activado el addon «Mentor Forever – Data»?"  -- Begriffe: ADDON_LIST
L.TRAINER_LEARNED_COUNT = "Aprendidos: %d"  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.TRAINER_NOT_ENOUGH_MONEY = "No tienes suficiente dinero para todo lo recomendado. Te faltan %s."  -- Begriffe: ERR_NOT_ENOUGH_MONEY, VIDEO_OPTIONS_RECOMMENDED
L.TRAINER_LEVEL_SHORT = "nivel %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_LEARN = "Según la guía: aprender en el nivel %d."  -- Begriffe: LEARN, UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_CATCHUP = "Pendiente: la guía lo pone en el nivel %d."  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_OPTIONAL = "Opcional desde el nivel %d, si te sobra dinero."  -- Begriffe: OPTIONAL, UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_SKIP = "La guía lo deja de lado."  -- Begriffe: RENOWN_LEVEL_UP_SKIP_BUTTON
L.TRAINER_TIP_LEARNED = "Ya aprendido."  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.TRAINER_TIP_LOCKED = "Aún no disponible. Según la guía: %s desde el nivel %d."  -- Begriffe: UNAVAILABLE, UNIT_LEVEL_TEMPLATE
L.TRAINER_LEARN_RECOMMENDED_HINT = "Aprende todo lo que la guía recomienda hasta tu nivel, hasta donde te alcancen el dinero o los puntos de entrenamiento. Lo opcional y lo que se omite se queda fuera."  -- Begriffe: LEARN, VIDEO_OPTIONS_RECOMMENDED, TRAINING_POINTS_LABEL
L.TRAINER_COST = "Coste:"  -- GlobalStrings COSTS_LABEL
L.TRAINER_POINTS_AMOUNT = "%s PT"  -- GlobalStrings TRAINING_POINTS_ABBREV
L.TRAINER_NOT_ENOUGH_POINTS = "No tienes suficientes puntos de entrenamiento para todo lo recomendado. Te faltan %s."  -- Begriffe: SPELL_FAILED_TRAINING_POINTS, TRAINING_POINTS_LABEL, VIDEO_OPTIONS_RECOMMENDED
L.TRAINER_BUYING = "Aprendiendo: %s"  -- Begriffe: LEARN

-- Makros
L.MACRO_UPDATED = "Macro actualizada: %s"  -- Begriffe: MACRO
L.MACRO_SLOTS = "En uso: %d de %d macros del personaje"  -- Begriffe: CHARACTER_SPECIFIC_MACROS, MACROS
L.MACRO_REPLACES = "reemplaza a %s"  -- Begriffe: REPLACE

-- Import
L.IMPORT_TITLE = "Importar guía"  -- Begriffe: HUD_EDIT_MODE_IMPORT_LAYOUT
L.IMPORT_CHECK = "Comprobar"
L.IMPORT_DELETE_CONFIRM = "¿Seguro que quieres eliminar la guía %s? Se perderá tu progreso en ella."  -- Begriffe: DELETE

-- Guide-Liste
L.GUIDES_AUTO_SELECTED = "elegida automáticamente para %s"
L.GUIDE_BY = "por %s"
L.GUIDE_UPDATED = "Actualizada: %s"

-- Optionen
L.SETTINGS_LANGUAGE = "Idioma"  -- GlobalStrings LANGUAGE
L.SETTINGS_LANGUAGE_AUTO = "Automático (idioma del juego)"  -- Begriffe: LANGUAGE
L.SETTINGS_LANGUAGE_NOTE = "Los nombres de hechizos, talentos y objetos aparecen siempre en el idioma de tu juego."  -- Begriffe: SPELLS, TALENTS
L.SETTINGS_MINIMAP = "Mostrar botón en el minimapa"  -- Begriffe: MINIMAP_LABEL, SHOW
L.SETTINGS_LEVEL_CARD = "Mostrar la tarjeta de nivel al subir de nivel"  -- Begriffe: PLAYER_LEVEL_UP, SHOW
L.SETTINGS_TALENT_HIGHLIGHT = "Resaltar el siguiente punto de talento en la ventana de talentos"  -- Begriffe: BONUS_TALENTS
L.SETTINGS_TRAINER_COLORS = "Colorear la ventana del instructor según la guía"  -- Begriffe: TUTORIAL_TITLE14
L.SETTINGS_TALENT_COLORS = "Marcar la ventana de talentos según la guía"  -- Begriffe: TALENTS
L.SETTINGS_TOMTOM = "Usar TomTom para los puntos de ruta si está instalado"
L.SETTINGS_MAP_TAMING = "Mostrar lugares para domesticar en el mapa (Cazador)"  -- Begriffe: WORLD_MAP, NOT_TAMEABLE

-- Karte und Zähm-Orte
L.MAP_PIN_TAMEABLE = "Domesticable: %s"  -- Begriffe: NOT_TAMEABLE, PET_SPELLS_TEMPLATE
L.MAP_PIN_ABILITIES = "|cffffd200Habilidades si está domesticado: |r %s"  -- GlobalStrings PET_SPELLS_TEMPLATE
L.MAP_PIN_LEVEL = "Nivel %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.MAP_PIN_TOO_HIGH = "Domesticable a partir del nivel %d"  -- Begriffe: NOT_TAMEABLE, UNIT_LEVEL_TEMPLATE
L.MAP_PIN_WAYPOINT_FAILED = "No se pudo marcar el destino."  -- Begriffe: MAP_PIN
L.MAP_PIN_TRAINER = "Instructor: %s"  -- Begriffe: TUTORIAL_TITLE14
L.MAP_FILTER_TAMING = "Lugares para domesticar"  -- Begriffe: TAMEABLE
L.MAP_PIN_CLICK = "Haz clic para marcarlo como destino"
L.MAP_PIN_FAILED = "No se puede poner una marca de mapa en este mapa."  -- Begriffe: MAP_PIN

-- Zähmen: besondere Tiere (Reiter im Fenster, nur Jäger)
L.WINDOW_TAB_TAMING = "Doma"  -- Begriffe: TAMEABLE
L.TAMING_INTRO = "Bestias especiales para domar: bestias poco comunes, aspectos poco habituales y habilidades especiales. Pasa el ratón por encima de una bestia para verla en 3D. «Marcar destino» marca el lugar más cercano."  -- Begriffe: TAMEABLE, MAP_LEGEND_RARE, ABILITIES
L.TAMING_VIEW_LEARN = "Aprender habilidades"  -- Begriffe: ABILITIES, PET_SPELLS_TEMPLATE
L.TAMING_VIEW_SPECIAL = "Bestias especiales"
L.TAMING_LEARN_INTRO = "Los rangos superiores de muchas habilidades de mascota se consiguen domando. Para cada habilidad ves el mejor rango para tu nivel y el siguiente, cada uno con una bestia que lo enseña. Pasa el ratón por encima para ver la bestia en 3D; «Marcar destino» marca dónde vive."  -- Begriffe: PET_SPELLS_TEMPLATE, TAMEABLE
L.PET_LEARN_NOW = "Mejor rango para tu nivel"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_LEARN_NEXT = "Siguiente rango"  -- Begriffe: NEXT
L.PET_RANK_FROM_LEVEL = "A partir del nivel %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_BEST_TAMER = "Bestia recomendada: %s, %s"
L.TAMING_NOW = "Domable ahora"  -- Begriffe: TAMEABLE
L.TAMING_LATER = "A un nivel superior"  -- Begriffe: PETTAME_TOOHIGHLEVEL
L.TAMING_TAG_RARE = "Poco común"  -- GlobalStrings MAP_LEGEND_RARE
L.TAMING_TAG_RAREELITE = "Élite poco común"  -- GlobalStrings MAP_LEGEND_RAREELITE
L.TAMING_TAG_ELITE = "Élite"  -- GlobalStrings ELITE
L.TAMING_TAG_EXOTIC = "Domable (exótica)"  -- GlobalStrings TAMEABLE_EXOTIC
L.TAMING_TAG_LOOK = "Aspecto poco habitual"
L.TAMING_TAG_ABILITY = "Habilidad especial"  -- Begriffe: ABILITIES, SPECIAL
L.TAMING_TAG_NEW = "Nuevo en Forever"  -- Begriffe: NEW
L.TAMING_EMPTY = "Todavía no hay bestias especiales registradas para tu facción."  -- Begriffe: FACTION
L.TAMING_ERR_COMBAT = "Mentor Forever no puede cargar los datos de doma en combate. Vuelve a abrir la pestaña después."
L.TAMING_PREVIEW_WAIT = "El modelo 3D aparece en cuanto el juego conoce a esta bestia."  -- Begriffe: MODEL
L.BTN_WAYPOINT = "Marcar destino"  -- Begriffe: MAP_PIN
L.TAMING_ONLY_HUNTER = "Solo los cazadores pueden domar bestias."  -- Begriffe: PETTAME_UNITSCANTTAME
L.TAMING_TAB_OFF = "La pestaña «Doma» está desactivada en las opciones de Mentor Forever."
L.SETTINGS_TAMING_TAB = "Pestaña «Doma» con bestias especiales en la ventana (Cazador)"

-- Kern: Fenster
L.WINDOW_TITLE = "Mentor Forever"
L.WINDOW_HEADER = "Nivel %d · %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.WINDOW_TAB_NOW = "Ahora"
L.WINDOW_TAB_LEVELS = "Niveles"  -- Begriffe: GUILD_RECRUITMENT_LEVEL
L.WINDOW_TAB_MACROS = "Macros"  -- GlobalStrings MACROS
L.WINDOW_TAB_TIPS = "Consejos"
L.WINDOW_CATCHUP = "Pendientes"
L.WINDOW_PET_WAITING = "Esperando a tu mascota"  -- Begriffe: PETS
L.WINDOW_NEXT = "A continuación"  -- Begriffe: NEXT
L.WINDOW_TIP = "Consejo"
L.WINDOW_SETTINGS = "Configuración"  -- GlobalStrings SETTINGS
L.WINDOW_ALL_DONE = "Todo hecho hasta el nivel %d."
L.WINDOW_NO_GUIDE = "Todavía no hay ninguna guía para tu clase. En Configuración puedes importar una o pedir que te creen una."  -- Begriffe: SETTINGS, CLASS
L.WINDOW_MODULE_OFF = "El módulo %s está desactivado. Actívalo en la lista de addons y vuelve a cargar la interfaz."  -- Begriffe: ADDON_LIST, ADDON_DISABLED, RELOADUI
L.WINDOW_UNKNOWN_HINT = "El juego no da información sobre esto. Compruébalo tú."
L.CLOSE = "Cerrar"  -- GlobalStrings CLOSE
L.RESET_DONE = "Se han restablecido el tamaño y la posición de la ventana."  -- Begriffe: RESET
L.COPY_TITLE = "Copiar texto"  -- Begriffe: MENU_EDIT_COPY
L.COPY_HINT = "El texto está seleccionado. Pulsa Ctrl+C para copiarlo (Cmd+C en Mac)."  -- Begriffe: MENU_EDIT_COPY
L.DEBUG_TITLE = "Mentor Forever – Diagnóstico"
L.SPELL_LOADING = "Hechizo %d (cargando)"  -- Begriffe: SPELLS
L.SLASH_HELP = "Comandos: /mentor (ventana), /mentor import, /mentor options, /mentor talents, /mentor trainer, /mentor pettrainer, /mentor tame, /mentor feedback, /mentor debug, /mentor reset. Forma corta: /mf"  -- Begriffe: COMMAND

-- Kern: Stufe und Aufgaben
L.LEVEL_HEADER = "Nivel %d"  -- GlobalStrings UNIT_LEVEL_TEMPLATE
L.LEVEL_CURRENT = "tu nivel"
L.LEVEL_TALENT = "Talento: %s %d/%d"  -- Begriffe: TALENT, TOOLTIP_TALENT_RANK
L.LEVELUP_SUMMARY = "Nivel %d: %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.LEVELUP_TALENT = "punto de talento en %s"  -- Begriffe: BONUS_TALENTS
L.LEVELUP_TRAINER = "con el instructor: %s"  -- Begriffe: TUTORIAL_TITLE14
L.LEVELUP_MACRO = "macro %s"  -- Begriffe: MACRO
L.LEVELUP_NOTHING = "nada nuevo"
L.TASK_TALENT = "Punto de talento: %s %d/%d"  -- Begriffe: BONUS_TALENTS
L.TASK_TRAINER = "Aprender con el instructor"  -- Begriffe: LEARN, TUTORIAL_TITLE14
L.TASK_PET = "Aprender con el instructor de mascotas"  -- Begriffe: LEARN, PETS; zu prüfen
L.WINDOW_PET_UNKNOWN_HINT = "Con el instructor de mascotas pagas con dinero. Mentor reconoce allí lo que ya has comprado, también por los requisitos de rangos superiores."  -- Begriffe: PETS, ERR_NOT_ENOUGH_MONEY; zu prüfen
L.TASK_PET_TEACH = "Enseñar a tu mascota"  -- Begriffe: PETS; zu prüfen
L.PET_TEACH_HINT = "Comprado. Abre Adiestramiento de bestias en tu libro de hechizos y enséñaselo a tu mascota; cuesta sus puntos de entrenamiento."  -- Begriffe: TRAINING_POINTS_LABEL, PETS; zu prüfen
L.PET_PREFIX = "Habilidad de mascota"  -- Begriffe: PET_SPELLS_TEMPLATE, PETS
L.PET_FROM_TRAINER = "Con el instructor de mascotas"  -- Begriffe: PETS; zu prüfen
L.PET_FROM_TAMING = "Domesticando: %s"  -- Begriffe: NOT_TAMEABLE
L.PET_TAMER = "%s (%s, nivel %s)"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_FROM_TAMING_NONE = "Domesticando (ninguna bestia con ubicación conocida)"  -- Begriffe: NOT_TAMEABLE
L.PET_LEVEL_TP = "Mascota de nivel %d, %d puntos de entrenamiento"  -- Begriffe: PETS, UNIT_LEVEL_TEMPLATE, TRAINING_POINTS_LABEL
L.PET_WAIT_LEVEL = "A partir del nivel %d de la mascota. Tu mascota es de nivel %d."  -- Begriffe: PETS, UNIT_LEVEL_TEMPLATE
L.PET_CALL_HINT = "Llama a tu mascota para que Mentor vea su nivel. ¿Aún no tienes? Doma primero una bestia."  -- Begriffe: PETS
L.PET_ONLY_FAMILIES = "Solo: %s"
L.PET_NOT_FAMILIES = "Todas excepto: %s"
L.PET_CHECK = "Nivel por comprobar: las fuentes no coinciden"
L.TASK_MACRO = "Crear macro: %s"  -- Begriffe: MACRO
L.TASK_MACRO_PLACE = "Colocar la macro en la barra: %s"  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.MACRO_PICKUP = "Arrastrar a la barra"  -- Begriffe: ACTIONBARS_LABEL
L.MACRO_PICKUP_HINT = "Haz clic: la macro se queda en el cursor. Suéltala en un hueco libre de tu barra de acción."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.MACRO_NOT_ON_BAR = "Creada, pero aún no está en ninguna barra de acción."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.STATUS_LEARN = "Aprender"  -- GlobalStrings LEARN
L.STATUS_INFO = "Nota"
L.STATUS_OPEN = "Pendiente"
L.TALENTS_SCAN_TITLE = "Árbol de talentos del juego"  -- Begriffe: TALENTS
L.TALENTS_SCAN_NONE = "El juego no ofrece datos de talentos ahora mismo. Abre una vez la ventana de talentos y vuelve a intentarlo."  -- Begriffe: TALENTS

-- Kern: Makros
L.MACRO_CREATE = "Crear"
L.MACRO_UPDATE = "Actualizar"
L.MACRO_FROM_LEVEL = "desde el nivel %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.MACRO_DONE = "Se ha creado la macro \"%s\". Arrástrala a tu barra de acción."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.TOOL_HEADER = "Herramientas de Mentor"  -- Begriffe: MACROS
L.TOOL_WINDOW = "Abrir la ventana de la guía"
L.TOOL_WINDOW_NAME = "Mentor Forever"
L.TOOL_TAME = "Abrir la pestaña Doma"  -- Begriffe: TAMEABLE
L.TOOL_TAME_NAME = "Doma"  -- Begriffe: TAMEABLE
L.TOOL_TAME_HINT = "Abre la pestaña Doma: bestias especiales y qué bestia enseña cada habilidad de mascota."  -- Begriffe: TAMEABLE, PETS
L.TOOL_ERR_TAKEN = "Ya tienes una macro propia llamada «%s». Mentor no la sobrescribe; cámbiale el nombre e inténtalo de nuevo."  -- Begriffe: MACRO
L.TOOL_WINDOW_HINT = "Abre y cierra la ventana de la guía."
L.TOOL_TRAINER_NAME = "Instructor"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.TOOL_TRAINER_HINT = "Marca en el mapa el instructor de clase más cercano de tu facción."  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.TOOL_PET_TRAINER_NAME = "Inst. mascotas"  -- Begriffe: PETS; zu prüfen
L.TOOL_PET_TRAINER_HINT = "Marca en el mapa el instructor de mascotas más cercano de tu facción."  -- Begriffe: PETS; zu prüfen
L.MACRO_DRAG_HINT = "Haz clic o arrastra: crea la macro y arrástrala a tu barra de acción."  -- Begriffe: ACTIONBARS_LABEL, DRAG_MODEL
L.MACRO_ERR_COMBAT = "Mentor Forever no puede crear macros en combate."  -- Begriffe: COMBAT, MACROS
L.MACRO_ERR_FULL = "No queda espacio para macros. Elimina una macro antigua."  -- Begriffe: MACROS, DELETE
L.MACRO_ERR_TOOLONG = "La macro superaría los 255 caracteres."  -- Begriffe: MACROFRAME_CHAR_LIMIT
L.MACRO_ERR_LOADING = "Los nombres de los hechizos aún se están cargando. Vuelve a intentarlo en un momento."  -- Begriffe: SPELLS
L.MACRO_ERR_API = "El juego no lo permite ahora mismo."

-- Kern: Minikarte
L.MINIMAP_LEFT = "Clic izquierdo: abrir o cerrar la ventana"  -- Begriffe: CLOSE
L.MINIMAP_RIGHT = "Clic derecho: Configuración"  -- Begriffe: SETTINGS, HELPFRAME_REPORT_PLAYER_RIGHT_CLICK
L.MINIMAP_DRAG = "Arrastrar: mover el botón"  -- Begriffe: DRAG_MODEL
L.MINIMAP_OPEN_COUNT = "Tareas pendientes: %d"

-- Kern: Optionen
L.SETTINGS_GUIDES = "Guías para tu clase"  -- Begriffe: CLASS
L.SETTINGS_ACTIVE = "activa"
L.SETTINGS_BUILTIN = "integrada"
L.SETTINGS_IMPORTED = "importada"
L.SETTINGS_USE = "Usar"
L.SETTINGS_EXPORT = "Como texto"
L.SETTINGS_DELETE = "Eliminar"  -- Begriffe: DELETE
L.SETTINGS_DELETE_CONFIRM = "¿Eliminar la guía «%s»? No se puede deshacer."  -- Begriffe: DELETE
L.SETTINGS_IMPORT = "Importar guía…"  -- Begriffe: HUD_EDIT_MODE_IMPORT_LAYOUT
L.SETTINGS_OPEN_ON_LEVEL = "Abrir la ventana al subir de nivel (nunca en combate)"  -- Begriffe: PLAYER_LEVEL_UP, COMBAT
L.SETTINGS_CREATE_TITLE = "Crear tu propia guía"
L.SETTINGS_CREATE_HOWTO = "1. Selecciona el texto de abajo y cópialo con Ctrl+C (Cmd+C en Mac).\n2. Pégalo en un chat con una IA (p. ej. Claude) y responde a sus preguntas sobre tu clase, estilo de juego y preferencias.\n3. Al final, la IA genera un texto de importación que empieza por !MENTOR1!. Cópialo entero.\n4. Haz clic aquí en \"Importar guía…\", pégalo, compruébalo y aplícalo.\nMentor Forever comprueba cada entrada con el juego y muestra los errores con su número de línea."  -- Begriffe: MENU_EDIT_COPY, APPLY
L.SETTINGS_PROMPT_SELECT = "Seleccionar todo"  -- GlobalStrings MENU_EDIT_SELECT_ALL
L.SETTINGS_PROMPT_COPY_HINT = "Seleccionado. Ahora pulsa Ctrl+C (Cmd+C en Mac)."  -- Begriffe: MENU_EDIT_COPY

-- Kern: Import
L.IMPORT_HINT = "Pega el texto de importación (empieza por !MENTOR1!) con Ctrl+V (Cmd+V en Mac) y luego pulsa \"Comprobar\"."  -- Begriffe: MENU_EDIT_PASTE
L.IMPORT_APPLY = "Aplicar"  -- GlobalStrings APPLY
L.IMPORT_CLEAR = "Borrar"  -- Begriffe: CLEAR
L.IMPORT_REPLACES = "Reemplaza tu guía actual con el mismo identificador."  -- Begriffe: REPLACE
L.IMPORT_REPLACES_BUILTIN = "Reemplaza la guía integrada (versión del %s)."  -- Begriffe: REPLACE
L.IMPORT_OLDER_THAN_BUILTIN = "No es más reciente que la guía integrada (versión del %s). Mentor sigue usando la integrada; dale a tu guía un identificador propio o una fecha más reciente."
L.IMPORT_OK = "Válida: \"%s\" para %s. Puntos de talento: %d, niveles con instructor: %d, macros: %d."  -- Begriffe: BONUS_TALENTS, TUTORIAL_TITLE14, MACROS
L.IMPORT_SAVED = "La guía \"%s\" está guardada y activa."
L.IMPORT_ERRORS = "Errores: %d. La guía no se puede importar así:"
L.IMPORT_WARNINGS = "Avisos (%d):"
L.IMPORT_LINE = "Línea %d: %s"
L.GUIDE_REJECTED = "La guía integrada %s tiene errores y no se ha cargado. Detalles: /mentor debug"

-- Kern: Import-Fehler (Core/Format.lua, Core/Json.lua)
L.IMPORT_ERR_empty = "El campo está vacío."
L.IMPORT_ERR_header = "Falta la marca !MENTOR1!. Copia el texto completo."
L.IMPORT_ERR_json_empty = "Falta el contenido después de la marca."
L.IMPORT_ERR_json_toolong = "El texto es demasiado largo."
L.IMPORT_ERR_json_string = "Un texto entre comillas no está cerrado."
L.IMPORT_ERR_json_newline = "Salto de línea dentro de un texto. Escribe \\n para un salto de línea."
L.IMPORT_ERR_json_escape = "Carácter no válido después de \\."
L.IMPORT_ERR_json_number = "Número no válido."
L.IMPORT_ERR_json_value = "Aquí no hay un valor válido."
L.IMPORT_ERR_json_key = "Aquí se espera un nombre de campo entre comillas (o sobra una coma)."
L.IMPORT_ERR_json_colon = "Faltan los dos puntos después del nombre del campo."
L.IMPORT_ERR_json_comma = "Aquí falta una coma o un corchete de cierre."
L.IMPORT_ERR_json_duplicate = "El campo \"%s\" aparece dos veces."
L.IMPORT_ERR_json_depth = "Demasiados niveles anidados."
L.IMPORT_ERR_json_eof = "El texto termina demasiado pronto. ¿Lo has copiado entero?"
L.IMPORT_ERR_json_trailing = "Hay más texto después del final de la guía."
L.IMPORT_ERR_json_internal = "Error inesperado al leer."
L.IMPORT_ERR_notObject = "La guía debe empezar por {."
L.IMPORT_ERR_format = "\"format\" debe ser \"mentor-guide\"."
L.IMPORT_ERR_version = "La versión %s no es compatible (se esperaba: 1)."  -- Begriffe: VERSION
L.IMPORT_ERR_id = "\"id\" falta o no es válido (solo minúsculas, números y guiones)."
L.IMPORT_ERR_class = "Clase desconocida \"%s\"."  -- Begriffe: CLASS, UNKNOWN
L.IMPORT_ERR_otherClass = "Esta guía es para %s, no para tu clase. Solo aparece en los personajes que correspondan."  -- Begriffe: CLASS
L.IMPORT_ERR_date = "\"%s\" no es una fecha con el formato AAAA-MM-DD."
L.IMPORT_ERR_missing = "Falta \"%s\"."  -- Begriffe: ADDON_MISSING
L.IMPORT_ERR_type = "\"%s\" tiene un tipo incorrecto (se esperaba: %s)."
L.IMPORT_ERR_emptyText = "\"%s\" está vacío."
L.IMPORT_ERR_textNotObject = "\"%s\" debe contener idiomas, p. ej. { \"de\": \"…\" }."
L.IMPORT_ERR_tooLong = "\"%s\" es demasiado largo (máximo %s caracteres)."
L.IMPORT_ERR_tooMany = "\"%s\" tiene demasiadas entradas (máximo %s)."
L.IMPORT_ERR_range = "\"%s\" debe estar entre %s y %s."
L.IMPORT_ERR_unknownField = "Campo desconocido en %s: \"%s\" (se ignora)."
L.IMPORT_ERR_unknownLanguage = "Idioma desconocido en %s: \"%s\" (se ignora)."  -- Begriffe: LANGUAGE
L.IMPORT_ERR_key = "%s: \"key\" falta o no es válido."
L.IMPORT_ERR_duplicateKey = "%s: el identificador \"%s\" ya existe."
L.IMPORT_ERR_duplicateLevel = "%s: el nivel %s ya existe."  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.IMPORT_ERR_sameCell = "%s está en la misma casilla que \"%s\"."
L.IMPORT_ERR_overMax = "%s: \"%s\" tiene más puntos que sus %s rangos."  -- Begriffe: TOOLTIP_TALENT_RANK
L.IMPORT_ERR_unknownTalent = "%s: el talento \"%s\" no está en \"talents\"."  -- Begriffe: TALENT
L.IMPORT_ERR_talentNotFound = "No se ha encontrado el talento \"%s\" en el árbol de talentos. No se marcará automáticamente."  -- Begriffe: TALENT
L.IMPORT_ERR_do = "%s: \"do\" debe ser learn, skip, optional o info, no \"%s\"."
L.IMPORT_ERR_needsSpells = "%s: para aprender u omitir hacen falta ID de hechizo. Si no, usa \"do\": \"info\" con un texto."  -- Begriffe: LEARN, RENOWN_LEVEL_UP_SKIP_BUTTON, SPELLS
L.IMPORT_ERR_spellId = "%s: \"%s\" no es un ID de hechizo."  -- Begriffe: SPELLS
L.IMPORT_ERR_noSuchSpell = "%s: el ID de hechizo %s no existe en el juego."  -- Begriffe: SPELLS
L.IMPORT_ERR_token = "%s: el marcador {%s} no es válido. Solo se permite {spell:ID}."
L.IMPORT_ERR_replaces = "%s: reemplaza una macro que no existe (\"%s\")."  -- Begriffe: MACRO, REPLACE
L.IMPORT_ERR_icon = "%s: icono no válido (se ignora)."
L.IMPORT_HINT_LINK = "O un enlace de talentos de talentsforever.com: sustituye los talentos de tu guía."
L.LINK_POINTS = "Talentos del enlace: %d / %d / %d puntos."
L.LINK_ORDER_GUESSED = "El enlace no tiene orden. Mentor reparte los puntos árbol por árbol de arriba abajo; revisa el orden en la pestaña Niveles."
L.LINK_ORDER_PARTIAL = "El orden del enlace está incompleto. Mentor reparte los puntos restantes árbol por árbol de arriba abajo."
L.LINK_BASE = "Instructor, macros, consejos y notas se mantienen de \"%s\"."
L.LINK_NO_BASE = "No hay guía para esta clase. La nueva guía solo contiene los talentos."
L.IMPORT_ERR_link_bad = "No es un enlace de talentos de talentsforever.com. Copia el enlace de la barra de direcciones de la página."
L.IMPORT_ERR_link_class = "El enlace no indica una clase conocida."
L.IMPORT_ERR_link_oldVersion = "El enlace es de árboles de talentos antiguos. Ábrelo en talentsforever.com y vuelve a copiar el enlace de la barra de direcciones."
L.IMPORT_ERR_link_tooMany = "El enlace reparte más de 51 puntos de talento."
L.IMPORT_ERR_link_empty = "El enlace no tiene puntos de talento asignados."
L.IMPORT_ERR_link_combat = "Mentor no puede cargar los datos de talentos en combate. Inténtalo de nuevo tras el combate."
L.IMPORT_ERR_link_data = "Faltan los datos de talentos. ¿Está instalado y activado el addon «Mentor Forever – Data»?"  -- Begriffe: ADDON_LIST
L.IMPORT_ERR_link_noTalents = "Al módulo de datos le faltan los árboles de talentos de esta clase. Actualiza Mentor Forever."
L.IMPORT_ERR_race = "%s: raza desconocida \"%s\" (permitidas: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE). La entrada no se muestra para ninguna raza."
L.IMPORT_ERR_wowhead = "\"wowhead\" no es un enlace de Wowhead (se ignora)."

-- Kern: Feedback (Core/Feedback.lua, UI/Feedback.lua)
L.FEEDBACK_BUTTON = "Comentarios"  -- Begriffe: HELPFRAME_SUGGESTION_BUTTON_DESCRIPTION
L.FEEDBACK_TITLE = "Mentor Forever – Comentarios"
L.FEEDBACK_TOOLTIP = "Informar de un error, enviar una idea o un elogio."  -- Begriffe: BUG_BUTTON, HELPFRAME_BUG_BUTTON_DESCRIPTION
L.FEEDBACK_INTRO = "El juego no puede abrir enlaces. Selecciona un enlace, cópialo con Ctrl+C (Cmd+C en Mac) y pégalo en tu navegador."  -- Begriffe: MENU_EDIT_COPY
L.FEEDBACK_FORM = "Formulario (sin iniciar sesión)"
L.FEEDBACK_FORM_MISSING = "El formulario aún no está listo. Mientras tanto, usa GitHub."
L.FEEDBACK_GITHUB = "GitHub (con una cuenta de GitHub)"
L.FEEDBACK_INFO = "Bloque de información: versión, clase, nivel, raza, idioma y guía, sin nombres de personaje"  -- Begriffe: VERSION, CLASS, GUILD_RECRUITMENT_LEVEL, RACE, LANGUAGE
L.FEEDBACK_INFO_PASTE = "Si informas de un error, pégalo en el formulario o en la incidencia. Así podemos reproducir el error."  -- Begriffe: BUG_BUTTON
L.FEEDBACK_INFO_IN_LINK = "El enlace del formulario ya lo incluye. Para GitHub, selecciónalo y cópialo aquí."  -- Begriffe: MENU_EDIT_COPY
