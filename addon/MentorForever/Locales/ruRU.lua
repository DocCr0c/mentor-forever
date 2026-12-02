-- Mentor Forever: Oberflächentexte Russisch (ruRU)
-- ERZEUGT von tools/locales/build_locales.py aus tools/locales/texts.py.
-- Nicht von Hand ändern, sondern texts.py anpassen und neu erzeugen.
-- Spielbegriffe: Blizzard GlobalStrings, WoW Forever 1.60.1.71139 (wago.tools).
-- Zauber-, Talent-, Gegenstands-, Klassen- und Zonennamen kommen zur Laufzeit aus dem Spiel.

local _, ns = ...
local L = ns.NewLocale("ruRU")

-- Allgemein
L.ADDON_NAME = "Mentor Forever"
L.ADDON_NOTES = "Ваше руководство в игре: уровень, учителя, таланты и макросы"  -- Begriffe: TUTORIAL_TITLE14, TALENTS, MACROS
L.ADDON_LOADED = "Mentor Forever %s загружен. Откройте руководство командой /mentor или /mf."
L.UNKNOWN = "Неизвестно"  -- GlobalStrings UNKNOWN
L.YES = "Да"  -- GlobalStrings YES
L.NO = "Нет"  -- GlobalStrings NO
L.NONE = "Нет"  -- GlobalStrings NONE
L.ALL = "Все"  -- GlobalStrings ALL

-- Befehle
L.SLASH_UNKNOWN = "Неизвестная команда: %s"  -- Begriffe: UNKNOWN, COMMAND
L.DEBUG_ON = "Диагностические сообщения включены."
L.DEBUG_OFF = "Диагностические сообщения выключены."
L.DEBUG_MISSING_TEXTS = "Недостающие тексты (%s): %d"

-- Kampf und Module
L.COMBAT_BLOCKED = "Вы не можете этого делать, пока участвуете в бою"  -- GlobalStrings ERR_NOT_IN_COMBAT
L.COMBAT_BANNER = "В бою: информация остается на экране, кнопки заблокированы до конца боя."  -- Begriffe: COMBAT
L.COMBAT_QUEUED = "Будет выполнено после боя."  -- Begriffe: COMBAT
L.MODULE_MISSING = "Модуль %s отсутствует. Переустановите Mentor Forever."  -- Begriffe: ADDON_MISSING
L.MODULE_LOAD_FAILED = "Не удалось загрузить модуль %s (%s)."

-- Guide-Fenster
L.WINDOW_MOVE_HINT = "Перетащите заголовок, чтобы переместить окно"  -- Begriffe: DRAG_MODEL
L.WINDOW_RESIZE_HINT = "Потяните, чтобы изменить размер"  -- Begriffe: DRAG_MODEL
L.TAB_ROTATION = "Ротация"
L.TAB_RAID = "Рейд"  -- GlobalStrings RAID
L.TAB_GUIDES = "Руководства"

-- Stufe und Stufen-Karte
L.LEVEL_REQUIRES = "Требуется %d-й уровень"  -- GlobalStrings ITEM_MIN_LEVEL
L.LEVEL_RANGE = "Уровни с %d по %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.LEVEL_NEXT = "Следующий уровень: %s"
L.ROW_TALENT = "Талант"  -- GlobalStrings TALENT
L.ROW_TRAINER = "Учитель"  -- Begriffe: TUTORIAL_TITLE14, MINIMAP_TRACKING_TRAINER_CLASS
L.ROW_MACROS = "Макросы"  -- GlobalStrings MACROS

-- Knöpfe
L.BTN_SET_POINT = "Вложить очко"  -- Begriffe: BONUS_TALENTS
L.BTN_SET_DUE = "Вложить положенные очки (%d)"  -- Begriffe: BONUS_TALENTS
L.BTN_VIEW = "Открыть"
L.BTN_FIND_TRAINER = "Найти учителя"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.BTN_FIND_PET_TRAINER = "Найти дрессировщика питомцев"  -- Begriffe: PETS; zu prüfen
L.BTN_LEARN_RECOMMENDED = "Изучить рекомендуемое"  -- Begriffe: LEARN, VIDEO_OPTIONS_RECOMMENDED
L.BTN_IMPORT = "Импорт"  -- GlobalStrings HUD_EDIT_MODE_IMPORT_LAYOUT
L.BTN_CANCEL = "Отмена"  -- GlobalStrings CANCEL
L.BTN_RESET = "Сброс"  -- GlobalStrings RESET

-- Status (Rahmenfarben)
L.STATUS_LEARNED = "Изучено"  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.STATUS_NEXT_STEP = "Следующий шаг"
L.STATUS_CATCHUP = "Наверстать"
L.STATUS_OPTIONAL = "Дополнительно"  -- Begriffe: OPTIONAL
L.STATUS_SKIP = "Пропустить"  -- GlobalStrings RENOWN_LEVEL_UP_SKIP_BUTTON
L.STATUS_UNAVAILABLE = "Недоступно"  -- Begriffe: UNAVAILABLE
L.STATUS_DONE = "Готово"  -- Begriffe: DONE
L.STATUS_DETECTED = "определено"
L.STATUS_CHECK_INGAME = "проверить в игре"
L.STATUS_OTHER_CLASS = "другой класс"  -- Begriffe: CLASS

-- Nachholen
L.CATCHUP_SUMMARY = "До %d-го уровня: осталось %d, выполнено %d"
L.CATCHUP_OLDEST_FIRST = "сначала самые старые"
L.CATCHUP_NOT_IN_SPELLBOOK = "нет среди заклинаний"  -- Begriffe: SPELLBOOK
L.CATCHUP_MARK = "Отметить"
L.CATCHUP_UNMARK = "Снять отметку"

-- Talente
L.TALENT_RANK = "Уровень %d/%d"  -- GlobalStrings TOOLTIP_TALENT_RANK
L.TALENT_UNSPENT = "Очки талантов: %s"  -- GlobalStrings UNSPENT_TALENT_POINTS
L.TALENT_POINTS = "Очки талантов"  -- GlobalStrings BONUS_TALENTS
L.TALENT_DUE = "Следующий: %s"
L.TALENT_PLAN_LEVELING = "Прокачка"  -- Begriffe: PLAYER_LEVEL_UP
L.TALENT_PLAN_RAID = "Рейд"  -- GlobalStrings RAID
L.TALENT_CONFIRM_HINT = "Затем подтвердите очки в окне талантов."  -- Begriffe: TALENTS
L.TALENT_RESPEC_HINT = "Забыть таланты можно только у учителя вашего класса."  -- Begriffe: CONFIRM_TALENT_WIPE_1, MINIMAP_TRACKING_TRAINER_CLASS
L.TALENT_DUAL_SPEC = "Двойная специализация"  -- GlobalStrings LEVEL_UP_DUALSPEC
L.TALENT_SPEC_PRIMARY = "Основное"  -- GlobalStrings DUAL_SPEC_PRIMARY
L.TALENT_SPEC_SECONDARY = "Дополнительное"  -- GlobalStrings DUAL_SPEC_SECONDARY

-- Lehrer
L.TRAINER_CLASS = "Учитель классовых навыков"  -- GlobalStrings MINIMAP_TRACKING_TRAINER_CLASS
L.TRAINER_PET = "Дрессировщик питомцев"  -- Begriffe: PETS, TRAINING_POINTS_LABEL; zu prüfen
L.TRAINER_STABLE = "Хозяин стойл"  -- GlobalStrings MINIMAP_TRACKING_STABLEMASTER
L.TRAINER_NOTHING = "У учителя ничего нового."  -- Begriffe: TUTORIAL_TITLE14
L.TRAINER_ONLY_OPTIONAL = "У учителя только необязательные уровни."  -- Begriffe: TUTORIAL_TITLE14, TOOLTIP_TALENT_RANK, OPTIONAL
L.TRAINER_WAYPOINT_SET = "Цель отмечена: %s"  -- Begriffe: MAP_PIN
L.TRAINER_NONE_ON_CONTINENT = "На этом континенте подходящий учитель не известен. Ближайший: %s."  -- Begriffe: CONTINENT
L.TRAINER_NONE_KNOWN = "Для вашего класса и фракции учитель пока не известен."  -- Begriffe: CLASS, FACTION
L.TRAINER_SAVED = "Учитель сохранен: %s"
L.TRAINER_UNVERIFIED = "Место еще не подтверждено в игре"
L.TRAINER_FIND_LEFT = "Левый щелчок: отметить на карте ближайшего учителя класса"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS, MAP_PIN
L.TRAINER_FIND_RIGHT = "Правый щелчок: отметить ближайшего дрессировщика питомцев"  -- zu prüfen
L.TRAINER_FOUND = "Ближайший учитель: %s, %s, в %d м."
L.TALENT_WORD_NEXT = "Далее"
L.TALENT_TIP_NEXT = "Следующий по руководству: ранг %d из %d."
L.TALENT_TIP_CATCHUP = "По руководству положено с %d-го уровня: ранг %d из %d."
L.TALENT_TIP_LATER = "По руководству ранг %d с %d-го уровня (всего %d)."
L.TALENT_TIP_DONE = "По руководству готово (рангов: %d)."
L.TALENT_TIP_NOT_IN_GUIDE = "Нет в вашем руководстве."
L.ROUTE_FOUND = "Ближайший учитель: %s, %s."
L.ROUTE_HEADER = "Как добраться (метка всегда указывает на следующий шаг):"  -- Begriffe: MAP_PIN
L.ROUTE_BOAT = "%s: сесть на корабль до %s."
L.ROUTE_ZEPPELIN = "%s: сесть на дирижабль до %s."
L.ROUTE_SKYCUTTER = "%s: лететь на воздушном судне до %s."  -- zu prüfen
L.ROUTE_TRAM = "%s: сесть на подземный поезд до %s."  -- zu prüfen
L.ROUTE_PORTAL = "%s: войти в большое дерево и шагнуть в сияющий портал в %s."
L.ROUTE_LAST = "Идти к учителю: %s"
L.ROUTE_NEXT = "Следующий шаг: %s"
L.TRAINER_NONE_PET = "Для вашей фракции дрессировщик питомцев пока не известен."  -- Begriffe: FACTION; zu prüfen
L.TRAINER_PET_ONLY_HUNTER = "Дрессировщики питомцев нужны только охотникам."  -- zu prüfen
L.TRAINER_ERR_COMBAT = "Mentor Forever не может искать учителей в бою. Попробуйте позже."  -- Begriffe: COMBAT
L.TRAINER_ERR_DATA = "Нет данных об учителях. Модификация «Mentor Forever – Data» установлена и включена?"  -- Begriffe: ADDON_LIST
L.TRAINER_LEARNED_COUNT = "Изучено: %d"  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.TRAINER_NOT_ENOUGH_MONEY = "Не хватает денег на все рекомендуемое. Нужно еще %s."  -- Begriffe: ERR_NOT_ENOUGH_MONEY, VIDEO_OPTIONS_RECOMMENDED
L.TRAINER_LEVEL_SHORT = "ур. %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_LEARN = "По руководству: изучить на %d-м уровне."  -- Begriffe: LEARN, UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_CATCHUP = "Наверстать: по руководству уже на %d-м уровне."  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_OPTIONAL = "Необязательно, с %d-го уровня, если есть лишние деньги."  -- Begriffe: OPTIONAL, UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_SKIP = "Руководство это пропускает."  -- Begriffe: RENOWN_LEVEL_UP_SKIP_BUTTON
L.TRAINER_TIP_LEARNED = "Уже изучено."  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.TRAINER_TIP_LOCKED = "Пока недоступно. По руководству: %s с %d-го уровня."  -- Begriffe: UNAVAILABLE, UNIT_LEVEL_TEMPLATE
L.TRAINER_LEARN_RECOMMENDED_HINT = "Изучает все, что руководство рекомендует до вашего уровня, насколько хватает денег или очков обучения. Необязательное и пропускаемое остается."  -- Begriffe: LEARN, VIDEO_OPTIONS_RECOMMENDED, TRAINING_POINTS_LABEL
L.TRAINER_COST = "Цена:"  -- GlobalStrings COSTS_LABEL
L.TRAINER_POINTS_AMOUNT = "Очки обучения: %s"  -- GlobalStrings TRAINING_POINTS_ABBREV
L.TRAINER_NOT_ENOUGH_POINTS = "Не хватает очков обучения на все рекомендуемое. Нужно еще %s."  -- Begriffe: SPELL_FAILED_TRAINING_POINTS, TRAINING_POINTS_LABEL, VIDEO_OPTIONS_RECOMMENDED
L.TRAINER_BUYING = "Изучается: %s"  -- Begriffe: LEARN

-- Makros
L.MACRO_UPDATED = "Макрос обновлен: %s"  -- Begriffe: MACRO
L.MACRO_SLOTS = "Занято: %d из %d макросов персонажа"  -- Begriffe: CHARACTER_SPECIFIC_MACROS, MACROS
L.MACRO_REPLACES = "заменяет %s"  -- Begriffe: REPLACE

-- Import
L.IMPORT_TITLE = "Импорт руководства"  -- Begriffe: HUD_EDIT_MODE_IMPORT_LAYOUT
L.IMPORT_CHECK = "Проверить"
L.IMPORT_DELETE_CONFIRM = "Удалить руководство %s? Прогресс по нему будет потерян."  -- Begriffe: DELETE

-- Guide-Liste
L.GUIDES_AUTO_SELECTED = "выбрано автоматически для: %s"
L.GUIDE_BY = "автор: %s"
L.GUIDE_UPDATED = "Обновлено: %s"

-- Optionen
L.SETTINGS_LANGUAGE = "Язык"  -- GlobalStrings LANGUAGE
L.SETTINGS_LANGUAGE_AUTO = "Автоматически (язык игры)"  -- Begriffe: LANGUAGE
L.SETTINGS_LANGUAGE_NOTE = "Названия заклинаний, талантов и предметов всегда отображаются на языке вашей игры."  -- Begriffe: SPELLS, TALENTS
L.SETTINGS_MINIMAP = "Показывать кнопку у мини-карты"  -- Begriffe: MINIMAP_LABEL, SHOW
L.SETTINGS_LEVEL_CARD = "Показывать карточку уровня при повышении уровня"  -- Begriffe: PLAYER_LEVEL_UP, SHOW
L.SETTINGS_TALENT_HIGHLIGHT = "Подсвечивать следующее очко таланта в окне талантов"  -- Begriffe: BONUS_TALENTS
L.SETTINGS_TRAINER_COLORS = "Окрашивать окно учителя по руководству"  -- Begriffe: TUTORIAL_TITLE14
L.SETTINGS_TALENT_COLORS = "Отмечать окно талантов по руководству"  -- Begriffe: TALENTS
L.SETTINGS_TOMTOM = "Использовать TomTom для путевых точек, если он установлен"
L.SETTINGS_MAP_TAMING = "Показывать места приручения на карте (Охотник)"  -- Begriffe: WORLD_MAP, NOT_TAMEABLE

-- Karte und Zähm-Orte
L.MAP_PIN_TAMEABLE = "Можно приручить: %s"  -- Begriffe: NOT_TAMEABLE, PET_SPELLS_TEMPLATE
L.MAP_PIN_ABILITIES = "|cffffd200Выученные способности:|r %s"  -- GlobalStrings PET_SPELLS_TEMPLATE
L.MAP_PIN_LEVEL = "Уровень %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.MAP_PIN_TOO_HIGH = "Можно приручить с %d-го уровня"  -- Begriffe: NOT_TAMEABLE, UNIT_LEVEL_TEMPLATE
L.MAP_PIN_WAYPOINT_FAILED = "Не удалось отметить цель."  -- Begriffe: MAP_PIN
L.MAP_PIN_TRAINER = "Учитель: %s"  -- Begriffe: TUTORIAL_TITLE14
L.MAP_FILTER_TAMING = "Места приручения"  -- Begriffe: TAMEABLE
L.MAP_PIN_CLICK = "Щелкните, чтобы отметить как цель"
L.MAP_PIN_FAILED = "На этой карте нельзя поставить точку."  -- Begriffe: MAP_PIN

-- Zähmen: besondere Tiere (Reiter im Fenster, nur Jäger)
L.WINDOW_TAB_TAMING = "Приручение"  -- Begriffe: TAMEABLE
L.TAMING_INTRO = "Особые звери для приручения: редкие звери, необычный облик и особые способности. Наведите курсор на зверя, чтобы увидеть его в 3D. «Отметить цель» отмечает ближайшее место."  -- Begriffe: TAMEABLE, MAP_LEGEND_RARE, ABILITIES
L.TAMING_VIEW_LEARN = "Изучить способности"  -- Begriffe: ABILITIES, PET_SPELLS_TEMPLATE
L.TAMING_VIEW_SPECIAL = "Особые звери"
L.TAMING_LEARN_INTRO = "Высокие ранги многих способностей питомца можно получить, приручив зверя. Для каждой способности указан лучший ранг для вашего уровня и следующий, у каждого есть зверь, который ему учит. Наведите курсор, чтобы увидеть зверя в 3D; «Отметить цель» отмечает, где он живет."  -- Begriffe: PET_SPELLS_TEMPLATE, TAMEABLE
L.PET_LEARN_NOW = "Лучший ранг для вашего уровня"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_LEARN_NEXT = "Следующий ранг"  -- Begriffe: NEXT
L.PET_RANK_FROM_LEVEL = "С %d-го уровня"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_BEST_TAMER = "Рекомендуемый зверь: %s, %s"
L.TAMING_NOW = "Можно приручить сейчас"  -- Begriffe: TAMEABLE
L.TAMING_LATER = "На более высоком уровне"  -- Begriffe: PETTAME_TOOHIGHLEVEL
L.TAMING_TAG_RARE = "Редкое"  -- GlobalStrings MAP_LEGEND_RARE
L.TAMING_TAG_RAREELITE = "Элита (редкое)"  -- GlobalStrings MAP_LEGEND_RAREELITE
L.TAMING_TAG_ELITE = "элита"  -- GlobalStrings ELITE
L.TAMING_TAG_EXOTIC = "Приручается (Экзотичное)"  -- GlobalStrings TAMEABLE_EXOTIC
L.TAMING_TAG_LOOK = "Необычный облик"
L.TAMING_TAG_ABILITY = "Особая способность"  -- Begriffe: ABILITIES, SPECIAL
L.TAMING_TAG_NEW = "Новое в Forever"  -- Begriffe: NEW
L.TAMING_EMPTY = "Для вашей фракции особые звери пока не указаны."  -- Begriffe: FACTION
L.TAMING_ERR_COMBAT = "Mentor Forever не может загрузить данные о приручении в бою. Откройте вкладку позже."
L.TAMING_PREVIEW_WAIT = "3D-модель появится, как только игра узнает этого зверя."  -- Begriffe: MODEL
L.BTN_WAYPOINT = "Отметить цель"  -- Begriffe: MAP_PIN
L.TAMING_ONLY_HUNTER = "Приручать зверей могут только охотники."  -- Begriffe: PETTAME_UNITSCANTTAME
L.TAMING_TAB_OFF = "Вкладка «Приручение» отключена в настройках Mentor Forever."
L.SETTINGS_TAMING_TAB = "Вкладка «Приручение» с особыми зверями в окне (Охотник)"

-- Kern: Fenster
L.WINDOW_TITLE = "Mentor Forever"
L.WINDOW_HEADER = "Уровень %d · %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.WINDOW_TAB_NOW = "Сейчас"
L.WINDOW_TAB_LEVELS = "Уровни"  -- Begriffe: GUILD_RECRUITMENT_LEVEL
L.WINDOW_TAB_MACROS = "Макросы"  -- GlobalStrings MACROS
L.WINDOW_TAB_TIPS = "Советы"
L.WINDOW_CATCHUP = "Пропущенное"
L.WINDOW_PET_WAITING = "Ждет вашего питомца"  -- Begriffe: PETS
L.WINDOW_NEXT = "Далее"  -- Begriffe: NEXT
L.WINDOW_TIP = "Совет"
L.WINDOW_SETTINGS = "Параметры"  -- GlobalStrings SETTINGS
L.WINDOW_ALL_DONE = "Все выполнено до %d-го уровня."
L.WINDOW_NO_GUIDE = "Для вашего класса пока нет руководства. В параметрах его можно импортировать или создать."  -- Begriffe: SETTINGS, CLASS
L.WINDOW_MODULE_OFF = "Модуль %s отключен. Включите его в списке модификаций и перезагрузите интерфейс."  -- Begriffe: ADDON_LIST, ADDON_DISABLED, RELOADUI
L.WINDOW_UNKNOWN_HINT = "Игра не сообщает этих данных. Проверьте сами."
L.CLOSE = "Закрыть"  -- GlobalStrings CLOSE
L.RESET_DONE = "Размер и положение окна сброшены."  -- Begriffe: RESET
L.COPY_TITLE = "Копировать текст"  -- Begriffe: MENU_EDIT_COPY
L.COPY_HINT = "Текст выделен. Нажмите Ctrl+C, чтобы скопировать его (Cmd+C на Mac)."  -- Begriffe: MENU_EDIT_COPY
L.DEBUG_TITLE = "Mentor Forever – Диагностика"
L.SPELL_LOADING = "Заклинание %d (загрузка)"  -- Begriffe: SPELLS
L.SLASH_HELP = "Команды: /mentor (окно), /mentor import, /mentor options, /mentor talents, /mentor trainer, /mentor pettrainer, /mentor tame, /mentor feedback, /mentor debug, /mentor reset. Коротко: /mf"  -- Begriffe: COMMAND

-- Kern: Stufe und Aufgaben
L.LEVEL_HEADER = "%d-й уровень"  -- GlobalStrings UNIT_LEVEL_TEMPLATE
L.LEVEL_CURRENT = "ваш уровень"
L.LEVEL_TALENT = "Талант: %s %d/%d"  -- Begriffe: TALENT, TOOLTIP_TALENT_RANK
L.LEVELUP_SUMMARY = "Уровень %d: %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.LEVELUP_TALENT = "очко таланта в «%s»"  -- Begriffe: BONUS_TALENTS
L.LEVELUP_TRAINER = "у учителя: %s"  -- Begriffe: TUTORIAL_TITLE14
L.LEVELUP_MACRO = "макрос %s"  -- Begriffe: MACRO
L.LEVELUP_NOTHING = "ничего нового"
L.TASK_TALENT = "Очко таланта: %s %d/%d"  -- Begriffe: BONUS_TALENTS
L.TASK_TRAINER = "Изучить у учителя"  -- Begriffe: LEARN, TUTORIAL_TITLE14
L.TASK_PET = "Изучить у дрессировщика питомцев"  -- Begriffe: LEARN, PETS; zu prüfen
L.WINDOW_PET_UNKNOWN_HINT = "У дрессировщика питомцев вы платите деньгами. Mentor распознает там, что вы уже купили, в том числе по требованиям более высоких рангов."  -- Begriffe: PETS, ERR_NOT_ENOUGH_MONEY; zu prüfen
L.TASK_PET_TEACH = "Обучить питомца"  -- Begriffe: PETS; zu prüfen
L.PET_TEACH_HINT = "Куплено. Откройте «Дрессировку» в книге заклинаний и обучите питомца; это стоит его очков обучения."  -- Begriffe: TRAINING_POINTS_LABEL, PETS; zu prüfen
L.PET_PREFIX = "Способность питомца"  -- Begriffe: PET_SPELLS_TEMPLATE, PETS
L.PET_FROM_TRAINER = "У дрессировщика питомцев"  -- Begriffe: PETS; zu prüfen
L.PET_FROM_TAMING = "Приручением: %s"  -- Begriffe: NOT_TAMEABLE
L.PET_TAMER = "%s (%s, уровень %s)"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_FROM_TAMING_NONE = "Приручением (нет зверя с известным местом)"  -- Begriffe: NOT_TAMEABLE
L.PET_LEVEL_TP = "Питомец %d-го уровня, очки обучения: %d"  -- Begriffe: PETS, UNIT_LEVEL_TEMPLATE, TRAINING_POINTS_LABEL
L.PET_WAIT_LEVEL = "С %d-го уровня питомца. Ваш питомец %d-го уровня."  -- Begriffe: PETS, UNIT_LEVEL_TEMPLATE
L.PET_CALL_HINT = "Призовите питомца, чтобы Mentor увидел его уровень. Питомца еще нет? Сначала приручите зверя."  -- Begriffe: PETS
L.PET_ONLY_FAMILIES = "Только: %s"
L.PET_NOT_FAMILIES = "Все, кроме: %s"
L.PET_CHECK = "Уровень нужно проверить: источники расходятся"
L.TASK_MACRO = "Создать макрос: %s"  -- Begriffe: MACRO
L.TASK_MACRO_PLACE = "Поместить макрос на панель: %s"  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.MACRO_PICKUP = "На панель"  -- Begriffe: ACTIONBARS_LABEL
L.MACRO_PICKUP_HINT = "Щелкните: макрос прикрепится к курсору. Поместите его в свободную ячейку панели команд."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.MACRO_NOT_ON_BAR = "Создан, но еще не размещен на панели команд."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.STATUS_LEARN = "Изучить"  -- GlobalStrings LEARN
L.STATUS_INFO = "Примечание"
L.STATUS_OPEN = "Не выполнено"
L.TALENTS_SCAN_TITLE = "Дерево талантов из игры"  -- Begriffe: TALENTS
L.TALENTS_SCAN_NONE = "Игра сейчас не передает данные талантов. Откройте окно талантов и попробуйте снова."  -- Begriffe: TALENTS

-- Kern: Makros
L.MACRO_CREATE = "Создать"
L.MACRO_UPDATE = "Обновить"
L.MACRO_FROM_LEVEL = "с %d-го уровня"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.MACRO_DONE = "Макрос «%s» создан. Перетащите его на панель команд."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.TOOL_HEADER = "Инструменты Mentor"  -- Begriffe: MACROS
L.TOOL_WINDOW = "Открыть окно руководства"
L.TOOL_WINDOW_NAME = "Mentor Forever"
L.TOOL_TAME = "Открыть вкладку «Приручение»"  -- Begriffe: TAMEABLE
L.TOOL_TAME_NAME = "Звери"  -- Begriffe: TAMEABLE; zu prüfen
L.TOOL_TAME_HINT = "Открывает вкладку «Приручение»: особые звери и какой зверь учит какой способности питомца."  -- Begriffe: TAMEABLE, PETS
L.TOOL_ERR_TAKEN = "У вас уже есть свой макрос «%s». Mentor не перезапишет его; переименуйте его и попробуйте снова."  -- Begriffe: MACRO
L.TOOL_WINDOW_HINT = "Открывает и закрывает окно руководства."
L.TOOL_TRAINER_NAME = "Учитель"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.TOOL_TRAINER_HINT = "Отмечает на карте ближайшего учителя класса вашей фракции."  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.TOOL_PET_TRAINER_NAME = "Питомцы"  -- Begriffe: PETS; zu prüfen
L.TOOL_PET_TRAINER_HINT = "Отмечает на карте ближайшего дрессировщика питомцев вашей фракции."  -- Begriffe: PETS; zu prüfen
L.MACRO_DRAG_HINT = "Щелкните или перетащите: создайте макрос и перетащите его на панель команд."  -- Begriffe: ACTIONBARS_LABEL, DRAG_MODEL
L.MACRO_ERR_COMBAT = "Mentor Forever не может создавать макросы в бою."  -- Begriffe: COMBAT, MACROS
L.MACRO_ERR_FULL = "Места для макросов больше нет. Удалите старый макрос."  -- Begriffe: MACROS, DELETE
L.MACRO_ERR_TOOLONG = "Макрос был бы длиннее 255 символов."  -- Begriffe: MACROFRAME_CHAR_LIMIT
L.MACRO_ERR_LOADING = "Названия заклинаний еще загружаются. Повторите попытку чуть позже."  -- Begriffe: SPELLS
L.MACRO_ERR_API = "Сейчас игра этого не позволяет."

-- Kern: Minikarte
L.MINIMAP_LEFT = "Левый щелчок: открыть или закрыть окно"  -- Begriffe: CLOSE
L.MINIMAP_RIGHT = "Правый щелчок: параметры"  -- Begriffe: SETTINGS, HELPFRAME_REPORT_PLAYER_RIGHT_CLICK
L.MINIMAP_DRAG = "Перетаскивание: переместить кнопку"  -- Begriffe: DRAG_MODEL
L.MINIMAP_OPEN_COUNT = "Открытые задачи: %d"

-- Kern: Optionen
L.SETTINGS_GUIDES = "Руководства для вашего класса"  -- Begriffe: CLASS
L.SETTINGS_ACTIVE = "активно"
L.SETTINGS_BUILTIN = "встроенное"
L.SETTINGS_IMPORTED = "импортировано"
L.SETTINGS_USE = "Использовать"
L.SETTINGS_EXPORT = "Как текст"
L.SETTINGS_DELETE = "Удалить"  -- Begriffe: DELETE
L.SETTINGS_DELETE_CONFIRM = "Удалить руководство «%s»? Это действие нельзя отменить."  -- Begriffe: DELETE
L.SETTINGS_IMPORT = "Импорт руководства…"  -- Begriffe: HUD_EDIT_MODE_IMPORT_LAYOUT
L.SETTINGS_OPEN_ON_LEVEL = "Открывать окно при повышении уровня (не в бою)"  -- Begriffe: PLAYER_LEVEL_UP, COMBAT
L.SETTINGS_CREATE_TITLE = "Создать свое руководство"
L.SETTINGS_CREATE_HOWTO = "1. Выделите текст ниже и скопируйте его клавишами Ctrl+C (Cmd+C на Mac).\n2. Вставьте его в чат с ИИ (например, Claude) и ответьте на вопросы ИИ о классе, стиле игры и пожеланиях.\n3. В конце ИИ выдаст текст импорта, который начинается с !MENTOR1!. Скопируйте его целиком.\n4. Нажмите здесь «Импорт руководства…», вставьте текст, проверьте и примените.\nMentor Forever сверяет каждую запись с игрой и показывает ошибки с номерами строк."  -- Begriffe: MENU_EDIT_COPY, APPLY
L.SETTINGS_PROMPT_SELECT = "Выбрать все"  -- GlobalStrings MENU_EDIT_SELECT_ALL
L.SETTINGS_PROMPT_COPY_HINT = "Выделено. Теперь нажмите Ctrl+C (Cmd+C на Mac)."  -- Begriffe: MENU_EDIT_COPY

-- Kern: Import
L.IMPORT_HINT = "Вставьте текст импорта (он начинается с !MENTOR1!) клавишами Ctrl+V (Cmd+V на Mac), затем нажмите «Проверить»."  -- Begriffe: MENU_EDIT_PASTE
L.IMPORT_APPLY = "Применить"  -- GlobalStrings APPLY
L.IMPORT_CLEAR = "Очистить"  -- Begriffe: CLEAR
L.IMPORT_REPLACES = "Заменяет ваше текущее руководство с тем же идентификатором."  -- Begriffe: REPLACE
L.IMPORT_REPLACES_BUILTIN = "Заменяет встроенное руководство (версия от %s)."  -- Begriffe: REPLACE
L.IMPORT_OLDER_THAN_BUILTIN = "Не новее встроенного руководства (версия от %s). Mentor продолжит использовать встроенное; задайте своему руководству собственный идентификатор или более позднюю дату."
L.IMPORT_OK = "Проверено: «%s» для класса %s. Очки талантов: %d, уровни с учителем: %d, макросы: %d."  -- Begriffe: BONUS_TALENTS, TUTORIAL_TITLE14, MACROS
L.IMPORT_SAVED = "Руководство «%s» сохранено и активно."
L.IMPORT_ERRORS = "Ошибок: %d. В таком виде руководство не импортируется:"
L.IMPORT_WARNINGS = "Замечания (%d):"
L.IMPORT_LINE = "Строка %d: %s"
L.GUIDE_REJECTED = "Встроенное руководство %s содержит ошибки и не загружено. Подробности: /mentor debug"

-- Kern: Import-Fehler (Core/Format.lua, Core/Json.lua)
L.IMPORT_ERR_empty = "Поле пустое."
L.IMPORT_ERR_header = "Нет метки !MENTOR1!. Скопируйте текст целиком."
L.IMPORT_ERR_json_empty = "После метки нет содержимого."
L.IMPORT_ERR_json_toolong = "Текст слишком длинный."
L.IMPORT_ERR_json_string = "Текст в кавычках не закрыт."
L.IMPORT_ERR_json_newline = "Перенос строки внутри текста. Для переноса пишите \\n."
L.IMPORT_ERR_json_escape = "Недопустимый символ после \\."
L.IMPORT_ERR_json_number = "Недопустимое число."
L.IMPORT_ERR_json_value = "Здесь нет допустимого значения."
L.IMPORT_ERR_json_key = "Здесь ожидается имя поля в кавычках (или стоит лишняя запятая)."
L.IMPORT_ERR_json_colon = "После имени поля нет двоеточия."
L.IMPORT_ERR_json_comma = "Здесь не хватает запятой или закрывающей скобки."
L.IMPORT_ERR_json_duplicate = "Поле «%s» указано дважды."
L.IMPORT_ERR_json_depth = "Слишком глубокая вложенность."
L.IMPORT_ERR_json_eof = "Текст обрывается слишком рано. Он скопирован полностью?"
L.IMPORT_ERR_json_trailing = "После конца руководства есть лишний текст."
L.IMPORT_ERR_json_internal = "Непредвиденная ошибка при чтении."
L.IMPORT_ERR_notObject = "Руководство должно начинаться с {."
L.IMPORT_ERR_format = "«format» должно быть \"mentor-guide\"."
L.IMPORT_ERR_version = "Версия %s не поддерживается (ожидается: 1)."  -- Begriffe: VERSION
L.IMPORT_ERR_id = "«id» отсутствует или недопустим (только строчные латинские буквы, цифры и дефисы)."
L.IMPORT_ERR_class = "Неизвестный класс «%s»."  -- Begriffe: CLASS, UNKNOWN
L.IMPORT_ERR_otherClass = "Это руководство для класса «%s», а не для вашего. Оно появится только у подходящих персонажей."  -- Begriffe: CLASS
L.IMPORT_ERR_date = "«%s» не является датой в формате ГГГГ-ММ-ДД."
L.IMPORT_ERR_missing = "Отсутствует «%s»."  -- Begriffe: ADDON_MISSING
L.IMPORT_ERR_type = "У «%s» неверный тип (ожидается: %s)."
L.IMPORT_ERR_emptyText = "Поле «%s» пустое."
L.IMPORT_ERR_textNotObject = "«%s» должно содержать языки, например { \"de\": \"…\" }."
L.IMPORT_ERR_tooLong = "«%s» слишком длинное (не более %s символов)."
L.IMPORT_ERR_tooMany = "В «%s» слишком много записей (не более %s)."
L.IMPORT_ERR_range = "«%s» должно быть от %s до %s."
L.IMPORT_ERR_unknownField = "Неизвестное поле в %s: «%s» (пропущено)."
L.IMPORT_ERR_unknownLanguage = "Неизвестный язык в %s: «%s» (пропущен)."  -- Begriffe: LANGUAGE
L.IMPORT_ERR_key = "%s: «key» отсутствует или недопустим."
L.IMPORT_ERR_duplicateKey = "%s: идентификатор «%s» уже существует."
L.IMPORT_ERR_duplicateLevel = "%s: уровень %s уже есть."  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.IMPORT_ERR_sameCell = "%s занимает ту же ячейку, что и «%s»."
L.IMPORT_ERR_overMax = "%s: у «%s» больше очков, чем уровней (%s)."  -- Begriffe: TOOLTIP_TALENT_RANK
L.IMPORT_ERR_unknownTalent = "%s: таланта «%s» нет в «talents»."  -- Begriffe: TALENT
L.IMPORT_ERR_talentNotFound = "Талант «%s» не найден в дереве талантов. Он не будет отмечаться автоматически."  -- Begriffe: TALENT
L.IMPORT_ERR_do = "%s: «do» должно быть learn, skip, optional или info, а не «%s»."
L.IMPORT_ERR_needsSpells = "%s: для изучения или пропуска нужны ID заклинаний. Иначе укажите \"do\": \"info\" с текстом."  -- Begriffe: LEARN, RENOWN_LEVEL_UP_SKIP_BUTTON, SPELLS
L.IMPORT_ERR_spellId = "%s: «%s» не является ID заклинания."  -- Begriffe: SPELLS
L.IMPORT_ERR_noSuchSpell = "%s: заклинания с ID %s нет в игре."  -- Begriffe: SPELLS
L.IMPORT_ERR_token = "%s: подстановка {%s} недопустима. Разрешена только {spell:ID}."
L.IMPORT_ERR_replaces = "%s: заменяет несуществующий макрос («%s»)."  -- Begriffe: MACRO, REPLACE
L.IMPORT_ERR_icon = "%s: недопустимый значок (пропущен)."
L.IMPORT_HINT_LINK = "Или ссылку на таланты с talentsforever.com: она заменит таланты вашего руководства."
L.LINK_POINTS = "Таланты из ссылки: %d / %d / %d очков."
L.LINK_ORDER_GUESSED = "В ссылке нет порядка. Mentor распределяет очки по деревьям сверху вниз; проверьте порядок на вкладке «Уровни»."
L.LINK_ORDER_PARTIAL = "Порядок в ссылке неполный. Оставшиеся очки Mentor распределяет по деревьям сверху вниз."
L.LINK_BASE = "Наставник, макросы, советы и заметки остаются из «%s»."
L.LINK_NO_BASE = "Для этого класса нет руководства. Новое руководство содержит только таланты."
L.IMPORT_ERR_link_bad = "Это не ссылка на таланты talentsforever.com. Скопируйте ссылку из адресной строки страницы."
L.IMPORT_ERR_link_class = "В ссылке нет известного класса."
L.IMPORT_ERR_link_oldVersion = "Ссылка создана для старых деревьев талантов. Откройте её на talentsforever.com и снова скопируйте ссылку из адресной строки."
L.IMPORT_ERR_link_tooMany = "В ссылке распределено больше 51 очка талантов."
L.IMPORT_ERR_link_empty = "В ссылке не распределено ни одного очка талантов."
L.IMPORT_ERR_link_combat = "В бою Mentor не может загрузить данные талантов. Повторите после боя."
L.IMPORT_ERR_link_data = "Нет данных о талантах. Модификация «Mentor Forever – Data» установлена и включена?"  -- Begriffe: ADDON_LIST
L.IMPORT_ERR_link_noTalents = "В модуле данных нет деревьев талантов этого класса. Обновите Mentor Forever."
L.IMPORT_ERR_race = "%s: неизвестная раса «%s» (допустимо: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE). Запись не показывается ни для одной расы."
L.IMPORT_ERR_wowhead = "«wowhead» не является ссылкой Wowhead (пропущено)."

-- Kern: Feedback (Core/Feedback.lua, UI/Feedback.lua)
L.FEEDBACK_BUTTON = "Отзыв"  -- Begriffe: HELPFRAME_SUGGESTION_BUTTON_DESCRIPTION
L.FEEDBACK_TITLE = "Mentor Forever – Отзыв"
L.FEEDBACK_TOOLTIP = "Сообщить об ошибке, предложить идею или похвалить."  -- Begriffe: BUG_BUTTON, HELPFRAME_BUG_BUTTON_DESCRIPTION
L.FEEDBACK_INTRO = "Игра не умеет открывать ссылки. Выделите ссылку, скопируйте ее (Ctrl+C, на Mac Cmd+C) и вставьте в браузер."  -- Begriffe: MENU_EDIT_COPY
L.FEEDBACK_FORM = "Форма (без входа в аккаунт)"
L.FEEDBACK_FORM_MISSING = "Форма еще не готова. Пока используйте GitHub."
L.FEEDBACK_GITHUB = "GitHub (нужен аккаунт GitHub)"
L.FEEDBACK_INFO = "Блок сведений: версия, класс, уровень, раса, язык и руководство, без имен персонажей"  -- Begriffe: VERSION, CLASS, GUILD_RECRUITMENT_LEVEL, RACE, LANGUAGE
L.FEEDBACK_INFO_PASTE = "Если сообщаете об ошибке, вставьте его в форму или issue. Так мы сможем воспроизвести ошибку."  -- Begriffe: BUG_BUTTON
L.FEEDBACK_INFO_IN_LINK = "Ссылка на форму уже содержит его. Для GitHub выделите и скопируйте его здесь."  -- Begriffe: MENU_EDIT_COPY
