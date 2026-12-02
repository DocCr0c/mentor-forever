-- Mentor Forever: Oberflächentexte Portugiesisch (Brasilien) (ptBR)
-- ERZEUGT von tools/locales/build_locales.py aus tools/locales/texts.py.
-- Nicht von Hand ändern, sondern texts.py anpassen und neu erzeugen.
-- Spielbegriffe: Blizzard GlobalStrings, WoW Forever 1.60.1.71139 (wago.tools).
-- Zauber-, Talent-, Gegenstands-, Klassen- und Zonennamen kommen zur Laufzeit aus dem Spiel.

local _, ns = ...
local L = ns.NewLocale("ptBR")

-- Allgemein
L.ADDON_NAME = "Mentor Forever"
L.ADDON_NOTES = "Seu guia no jogo: nível, instrutores, talentos e macros"  -- Begriffe: TUTORIAL_TITLE14, TALENTS, MACROS
L.ADDON_LOADED = "Mentor Forever %s carregado. Abra o guia com /mentor ou /mf."
L.UNKNOWN = "Desconhecido"  -- GlobalStrings UNKNOWN
L.YES = "Sim"  -- GlobalStrings YES
L.NO = "Não"  -- GlobalStrings NO
L.NONE = "Nenhum"  -- GlobalStrings NONE
L.ALL = "Tudo"  -- GlobalStrings ALL

-- Befehle
L.SLASH_UNKNOWN = "Comando desconhecido: %s"  -- Begriffe: UNKNOWN, COMMAND
L.DEBUG_ON = "As mensagens de diagnóstico estão ativadas."
L.DEBUG_OFF = "As mensagens de diagnóstico estão desativadas."
L.DEBUG_MISSING_TEXTS = "Textos ausentes em %s: %d"

-- Kampf und Module
L.COMBAT_BLOCKED = "Você não pode fazer isso em combate"  -- GlobalStrings ERR_NOT_IN_COMBAT
L.COMBAT_BANNER = "Em combate: as informações continuam visíveis, os botões ficam bloqueados até o fim do combate."  -- Begriffe: COMBAT
L.COMBAT_QUEUED = "Será feito após o combate."  -- Begriffe: COMBAT
L.MODULE_MISSING = "O módulo %s está ausente. Reinstale o Mentor Forever."  -- Begriffe: ADDON_MISSING
L.MODULE_LOAD_FAILED = "Não foi possível carregar o módulo %s (%s)."

-- Guide-Fenster
L.WINDOW_MOVE_HINT = "Arraste a barra de título para mover"  -- Begriffe: DRAG_MODEL
L.WINDOW_RESIZE_HINT = "Arraste para redimensionar"  -- Begriffe: DRAG_MODEL
L.TAB_ROTATION = "Rotação"
L.TAB_RAID = "Raide"  -- GlobalStrings RAID
L.TAB_GUIDES = "Guias"

-- Stufe und Stufen-Karte
L.LEVEL_REQUIRES = "Requer o Nível %d"  -- GlobalStrings ITEM_MIN_LEVEL
L.LEVEL_RANGE = "Nível %d a %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.LEVEL_NEXT = "Próximo nível: %s"
L.ROW_TALENT = "Talento"  -- GlobalStrings TALENT
L.ROW_TRAINER = "Instrutor"  -- Begriffe: TUTORIAL_TITLE14, MINIMAP_TRACKING_TRAINER_CLASS
L.ROW_MACROS = "Macros"  -- GlobalStrings MACROS

-- Knöpfe
L.BTN_SET_POINT = "Distribuir ponto"  -- Begriffe: BONUS_TALENTS
L.BTN_SET_DUE = "Distribuir pontos pendentes (%d)"  -- Begriffe: BONUS_TALENTS
L.BTN_VIEW = "Ver"
L.BTN_FIND_TRAINER = "Encontrar instrutor"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.BTN_FIND_PET_TRAINER = "Encontrar instrutor de ajudantes"  -- Begriffe: PETS; zu prüfen
L.BTN_LEARN_RECOMMENDED = "Aprender o recomendado"  -- Begriffe: LEARN, VIDEO_OPTIONS_RECOMMENDED
L.BTN_IMPORT = "Importar"  -- GlobalStrings HUD_EDIT_MODE_IMPORT_LAYOUT
L.BTN_CANCEL = "Cancelar"  -- GlobalStrings CANCEL
L.BTN_RESET = "Reiniciar"  -- GlobalStrings RESET

-- Status (Rahmenfarben)
L.STATUS_LEARNED = "Aprendido"  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.STATUS_NEXT_STEP = "Próximo passo"
L.STATUS_CATCHUP = "Pendente"
L.STATUS_OPTIONAL = "Opcional"  -- Begriffe: OPTIONAL
L.STATUS_SKIP = "Pular"  -- GlobalStrings RENOWN_LEVEL_UP_SKIP_BUTTON
L.STATUS_UNAVAILABLE = "Indisponível"  -- Begriffe: UNAVAILABLE
L.STATUS_DONE = "Concluído"  -- Begriffe: DONE
L.STATUS_DETECTED = "detectado"
L.STATUS_CHECK_INGAME = "verificar no jogo"
L.STATUS_OTHER_CLASS = "outra classe"  -- Begriffe: CLASS

-- Nachholen
L.CATCHUP_SUMMARY = "Até o nível %d: %d pendentes, %d concluídas"
L.CATCHUP_OLDEST_FIRST = "as mais antigas primeiro"
L.CATCHUP_NOT_IN_SPELLBOOK = "ausente do grimório"  -- Begriffe: SPELLBOOK
L.CATCHUP_MARK = "Marcar"
L.CATCHUP_UNMARK = "Desmarcar"

-- Talente
L.TALENT_RANK = "Grau %d/%d"  -- GlobalStrings TOOLTIP_TALENT_RANK
L.TALENT_UNSPENT = "Pontos não usados: %s"  -- GlobalStrings UNSPENT_TALENT_POINTS
L.TALENT_POINTS = "Pontos de talento"  -- GlobalStrings BONUS_TALENTS
L.TALENT_DUE = "Pendente: %s"
L.TALENT_PLAN_LEVELING = "Passar de nível"  -- Begriffe: PLAYER_LEVEL_UP
L.TALENT_PLAN_RAID = "Raide"  -- GlobalStrings RAID
L.TALENT_CONFIRM_HINT = "Depois confirme os pontos na janela de talentos."  -- Begriffe: TALENTS
L.TALENT_RESPEC_HINT = "Você só pode desaprender talentos com o instrutor da sua classe."  -- Begriffe: CONFIRM_TALENT_WIPE_1, MINIMAP_TRACKING_TRAINER_CLASS
L.TALENT_DUAL_SPEC = "Especialização Dupla"  -- GlobalStrings LEVEL_UP_DUALSPEC
L.TALENT_SPEC_PRIMARY = "Principal"  -- GlobalStrings DUAL_SPEC_PRIMARY
L.TALENT_SPEC_SECONDARY = "Secundário"  -- GlobalStrings DUAL_SPEC_SECONDARY

-- Lehrer
L.TRAINER_CLASS = "Instrutor de classe"  -- GlobalStrings MINIMAP_TRACKING_TRAINER_CLASS
L.TRAINER_PET = "Instrutor de ajudantes"  -- Begriffe: PETS, TRAINING_POINTS_LABEL; zu prüfen
L.TRAINER_STABLE = "Mestre de estábulo"  -- GlobalStrings MINIMAP_TRACKING_STABLEMASTER
L.TRAINER_NOTHING = "Nada de novo com o instrutor."  -- Begriffe: TUTORIAL_TITLE14
L.TRAINER_ONLY_OPTIONAL = "Só há graus opcionais com o instrutor."  -- Begriffe: TUTORIAL_TITLE14, TOOLTIP_TALENT_RANK, OPTIONAL
L.TRAINER_WAYPOINT_SET = "Destino marcado: %s"  -- Begriffe: MAP_PIN
L.TRAINER_NONE_ON_CONTINENT = "Nenhum instrutor adequado é conhecido neste continente. O mais próximo fica em %s."  -- Begriffe: CONTINENT
L.TRAINER_NONE_KNOWN = "Ainda não há instrutor conhecido para sua classe e facção."  -- Begriffe: CLASS, FACTION
L.TRAINER_SAVED = "Instrutor salvo: %s"
L.TRAINER_UNVERIFIED = "Local ainda não confirmado no jogo"
L.TRAINER_FIND_LEFT = "Clique esquerdo: marcar no mapa o instrutor de classe mais próximo"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS, MAP_PIN
L.TRAINER_FIND_RIGHT = "Clique direito: marcar o instrutor de ajudantes mais próximo"  -- zu prüfen
L.TRAINER_FOUND = "Instrutor mais próximo: %s, %s, a %d metros."
L.TALENT_WORD_NEXT = "Próximo"
L.TALENT_TIP_NEXT = "Próximo segundo o guia: grau %d de %d."
L.TALENT_TIP_CATCHUP = "Pendente segundo o guia desde o nível %d: grau %d de %d."
L.TALENT_TIP_LATER = "Segundo o guia, grau %d a partir do nível %d (%d no total)."
L.TALENT_TIP_DONE = "Completo segundo o guia (%d graus)."
L.TALENT_TIP_NOT_IN_GUIDE = "Não faz parte do seu guia."
L.ROUTE_FOUND = "Instrutor mais próximo: %s, %s."
L.ROUTE_HEADER = "Como chegar (a marcação sempre aponta para o próximo passo):"  -- Begriffe: MAP_PIN
L.ROUTE_BOAT = "%s: pegar o barco para %s."
L.ROUTE_ZEPPELIN = "%s: pegar o zepelim para %s."
L.ROUTE_SKYCUTTER = "%s: pegar a aeronave para %s."  -- zu prüfen
L.ROUTE_TRAM = "%s: pegar o metrô subterrâneo para %s."  -- zu prüfen
L.ROUTE_PORTAL = "%s: entrar na grande árvore e pegar o portal brilhante para %s."
L.ROUTE_LAST = "Ir até o instrutor: %s"
L.ROUTE_NEXT = "Próximo passo: %s"
L.TRAINER_NONE_PET = "Ainda não há instrutor de ajudantes conhecido para sua facção."  -- Begriffe: FACTION; zu prüfen
L.TRAINER_PET_ONLY_HUNTER = "Instrutores de ajudantes são só para caçadores."  -- zu prüfen
L.TRAINER_ERR_COMBAT = "O Mentor Forever não pode procurar instrutores em combate. Tente de novo depois."  -- Begriffe: COMBAT
L.TRAINER_ERR_DATA = "Os dados dos instrutores estão faltando. O addon \"Mentor Forever – Data\" está instalado e ativado?"  -- Begriffe: ADDON_LIST
L.TRAINER_LEARNED_COUNT = "Aprendidos: %d"  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.TRAINER_NOT_ENOUGH_MONEY = "Dinheiro insuficiente para tudo o que é recomendado. Faltam %s."  -- Begriffe: ERR_NOT_ENOUGH_MONEY, VIDEO_OPTIONS_RECOMMENDED
L.TRAINER_LEVEL_SHORT = "nível %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_LEARN = "Segundo o guia: aprender no nível %d."  -- Begriffe: LEARN, UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_CATCHUP = "Pendente: o guia indica no nível %d."  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_OPTIONAL = "Opcional a partir do nível %d, se sobrar dinheiro."  -- Begriffe: OPTIONAL, UNIT_LEVEL_TEMPLATE
L.TRAINER_TIP_SKIP = "O guia deixa isso de fora."  -- Begriffe: RENOWN_LEVEL_UP_SKIP_BUTTON
L.TRAINER_TIP_LEARNED = "Já aprendido."  -- Begriffe: TRADE_SKILLS_LEARNED_TAB
L.TRAINER_TIP_LOCKED = "Ainda indisponível. Segundo o guia: %s a partir do nível %d."  -- Begriffe: UNAVAILABLE, UNIT_LEVEL_TEMPLATE
L.TRAINER_LEARN_RECOMMENDED_HINT = "Aprende tudo o que o guia recomenda até o seu nível, até onde seu dinheiro ou seus pontos de treinamento permitirem. O que é opcional ou deve ser pulado fica de fora."  -- Begriffe: LEARN, VIDEO_OPTIONS_RECOMMENDED, TRAINING_POINTS_LABEL
L.TRAINER_COST = "Custo:"  -- GlobalStrings COSTS_LABEL
L.TRAINER_POINTS_AMOUNT = "%s PdT"  -- GlobalStrings TRAINING_POINTS_ABBREV
L.TRAINER_NOT_ENOUGH_POINTS = "Pontos de treinamento insuficientes para tudo o que é recomendado. Faltam %s."  -- Begriffe: SPELL_FAILED_TRAINING_POINTS, TRAINING_POINTS_LABEL, VIDEO_OPTIONS_RECOMMENDED
L.TRAINER_BUYING = "Aprendendo: %s"  -- Begriffe: LEARN

-- Makros
L.MACRO_UPDATED = "Macro atualizada: %s"  -- Begriffe: MACRO
L.MACRO_SLOTS = "Em uso: %d de %d macros do personagem"  -- Begriffe: CHARACTER_SPECIFIC_MACROS, MACROS
L.MACRO_REPLACES = "substitui %s"  -- Begriffe: REPLACE

-- Import
L.IMPORT_TITLE = "Importar guia"  -- Begriffe: HUD_EDIT_MODE_IMPORT_LAYOUT
L.IMPORT_CHECK = "Verificar"
L.IMPORT_DELETE_CONFIRM = "Excluir mesmo o guia %s? Seu progresso nele será perdido."  -- Begriffe: DELETE

-- Guide-Liste
L.GUIDES_AUTO_SELECTED = "escolhido automaticamente para %s"
L.GUIDE_BY = "por %s"
L.GUIDE_UPDATED = "Atualizado em: %s"

-- Optionen
L.SETTINGS_LANGUAGE = "Idioma"  -- GlobalStrings LANGUAGE
L.SETTINGS_LANGUAGE_AUTO = "Automático (idioma do jogo)"  -- Begriffe: LANGUAGE
L.SETTINGS_LANGUAGE_NOTE = "Os nomes de feitiços, talentos e itens aparecem sempre no idioma do seu jogo."  -- Begriffe: SPELLS, TALENTS
L.SETTINGS_MINIMAP = "Mostrar botão no minimapa"  -- Begriffe: MINIMAP_LABEL, SHOW
L.SETTINGS_LEVEL_CARD = "Mostrar o cartão de nível ao passar de nível"  -- Begriffe: PLAYER_LEVEL_UP, SHOW
L.SETTINGS_TALENT_HIGHLIGHT = "Destacar o próximo ponto de talento na janela de talentos"  -- Begriffe: BONUS_TALENTS
L.SETTINGS_TRAINER_COLORS = "Colorir a janela do instrutor conforme o guia"  -- Begriffe: TUTORIAL_TITLE14
L.SETTINGS_TALENT_COLORS = "Marcar a janela de talentos conforme o guia"  -- Begriffe: TALENTS
L.SETTINGS_TOMTOM = "Usar o TomTom para pontos de referência, se instalado"
L.SETTINGS_MAP_TAMING = "Mostrar locais para domar no mapa (Caçador)"  -- Begriffe: WORLD_MAP, NOT_TAMEABLE

-- Karte und Zähm-Orte
L.MAP_PIN_TAMEABLE = "Domesticável: %s"  -- Begriffe: NOT_TAMEABLE, PET_SPELLS_TEMPLATE
L.MAP_PIN_ABILITIES = "|cffffd200Habilidades do ajudante domesticado:|r %s"  -- GlobalStrings PET_SPELLS_TEMPLATE
L.MAP_PIN_LEVEL = "Nível %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.MAP_PIN_TOO_HIGH = "Domesticável a partir do nível %d"  -- Begriffe: NOT_TAMEABLE, UNIT_LEVEL_TEMPLATE
L.MAP_PIN_WAYPOINT_FAILED = "Não foi possível marcar o destino."  -- Begriffe: MAP_PIN
L.MAP_PIN_TRAINER = "Instrutor: %s"  -- Begriffe: TUTORIAL_TITLE14
L.MAP_FILTER_TAMING = "Locais para domar"  -- Begriffe: TAMEABLE
L.MAP_PIN_CLICK = "Clique para definir como destino"
L.MAP_PIN_FAILED = "Não é possível colocar um marcador de mapa neste mapa."  -- Begriffe: MAP_PIN

-- Zähmen: besondere Tiere (Reiter im Fenster, nur Jäger)
L.WINDOW_TAB_TAMING = "Domar"  -- Begriffe: TAMEABLE
L.TAMING_INTRO = "Feras especiais para domar: feras raras, aparências incomuns e habilidades especiais. Passe o mouse sobre uma fera para vê-la em 3D. “Marcar destino” marca o local mais próximo."  -- Begriffe: TAMEABLE, MAP_LEGEND_RARE, ABILITIES
L.TAMING_VIEW_LEARN = "Aprender habilidades"  -- Begriffe: ABILITIES, PET_SPELLS_TEMPLATE
L.TAMING_VIEW_SPECIAL = "Feras especiais"
L.TAMING_LEARN_INTRO = "Os ranques mais altos de muitas habilidades de ajudante vêm da doma. Para cada habilidade você vê o melhor ranque para o seu nível e o próximo, cada um com uma fera que o ensina. Passe o mouse por cima para ver a fera em 3D; “Marcar destino” marca onde ela vive."  -- Begriffe: PET_SPELLS_TEMPLATE, TAMEABLE
L.PET_LEARN_NOW = "Melhor ranque para o seu nível"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_LEARN_NEXT = "Próximo ranque"  -- Begriffe: NEXT
L.PET_RANK_FROM_LEVEL = "A partir do nível %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_BEST_TAMER = "Fera recomendada: %s, %s"
L.TAMING_NOW = "Domável agora"  -- Begriffe: TAMEABLE
L.TAMING_LATER = "Em um nível mais alto"  -- Begriffe: PETTAME_TOOHIGHLEVEL
L.TAMING_TAG_RARE = "Raro"  -- GlobalStrings MAP_LEGEND_RARE
L.TAMING_TAG_RAREELITE = "Elite Raro"  -- GlobalStrings MAP_LEGEND_RAREELITE
L.TAMING_TAG_ELITE = "Elite"  -- GlobalStrings ELITE
L.TAMING_TAG_EXOTIC = "Domável (Exótico)"  -- GlobalStrings TAMEABLE_EXOTIC
L.TAMING_TAG_LOOK = "Aparência incomum"
L.TAMING_TAG_ABILITY = "Habilidade especial"  -- Begriffe: ABILITIES, SPECIAL
L.TAMING_TAG_NEW = "Novo no Forever"  -- Begriffe: NEW
L.TAMING_EMPTY = "Ainda não há feras especiais registradas para sua facção."  -- Begriffe: FACTION
L.TAMING_ERR_COMBAT = "O Mentor Forever não consegue carregar os dados de doma em combate. Abra a aba de novo depois."
L.TAMING_PREVIEW_WAIT = "O modelo 3D aparece assim que o jogo conhecer esta fera."  -- Begriffe: MODEL
L.BTN_WAYPOINT = "Marcar destino"  -- Begriffe: MAP_PIN
L.TAMING_ONLY_HUNTER = "Só caçadores podem domar feras."  -- Begriffe: PETTAME_UNITSCANTTAME
L.TAMING_TAB_OFF = "A aba “Domar” está desativada nas opções do Mentor Forever."
L.SETTINGS_TAMING_TAB = "Aba “Domar” com feras especiais na janela (Caçador)"

-- Kern: Fenster
L.WINDOW_TITLE = "Mentor Forever"
L.WINDOW_HEADER = "Nível %d · %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.WINDOW_TAB_NOW = "Agora"
L.WINDOW_TAB_LEVELS = "Níveis"  -- Begriffe: GUILD_RECRUITMENT_LEVEL
L.WINDOW_TAB_MACROS = "Macros"  -- GlobalStrings MACROS
L.WINDOW_TAB_TIPS = "Dicas"
L.WINDOW_CATCHUP = "Pendências"
L.WINDOW_PET_WAITING = "Aguardando seu ajudante"  -- Begriffe: PETS
L.WINDOW_NEXT = "A seguir"  -- Begriffe: NEXT
L.WINDOW_TIP = "Dica"
L.WINDOW_SETTINGS = "Configurações"  -- GlobalStrings SETTINGS
L.WINDOW_ALL_DONE = "Tudo feito até o nível %d."
L.WINDOW_NO_GUIDE = "Ainda não há guia para sua classe. Em Configurações, você pode importar um ou pedir que criem um."  -- Begriffe: SETTINGS, CLASS
L.WINDOW_MODULE_OFF = "O módulo %s está desativado. Ative-o na lista de AddOns e recarregue a interface."  -- Begriffe: ADDON_LIST, ADDON_DISABLED, RELOADUI
L.WINDOW_UNKNOWN_HINT = "O jogo não fornece informações sobre isso. Verifique você mesmo."
L.CLOSE = "Fechar"  -- GlobalStrings CLOSE
L.RESET_DONE = "Tamanho e posição da janela redefinidos."  -- Begriffe: RESET
L.COPY_TITLE = "Copiar texto"  -- Begriffe: MENU_EDIT_COPY
L.COPY_HINT = "O texto está selecionado. Pressione Ctrl+C para copiá-lo (Cmd+C no Mac)."  -- Begriffe: MENU_EDIT_COPY
L.DEBUG_TITLE = "Mentor Forever – Diagnóstico"
L.SPELL_LOADING = "Feitiço %d (carregando)"  -- Begriffe: SPELLS
L.SLASH_HELP = "Comandos: /mentor (janela), /mentor import, /mentor options, /mentor talents, /mentor trainer, /mentor pettrainer, /mentor tame, /mentor feedback, /mentor debug, /mentor reset. Forma curta: /mf"  -- Begriffe: COMMAND

-- Kern: Stufe und Aufgaben
L.LEVEL_HEADER = "Nível %d"  -- GlobalStrings UNIT_LEVEL_TEMPLATE
L.LEVEL_CURRENT = "seu nível"
L.LEVEL_TALENT = "Talento: %s %d/%d"  -- Begriffe: TALENT, TOOLTIP_TALENT_RANK
L.LEVELUP_SUMMARY = "Nível %d: %s"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.LEVELUP_TALENT = "ponto de talento em %s"  -- Begriffe: BONUS_TALENTS
L.LEVELUP_TRAINER = "com o instrutor: %s"  -- Begriffe: TUTORIAL_TITLE14
L.LEVELUP_MACRO = "macro %s"  -- Begriffe: MACRO
L.LEVELUP_NOTHING = "nada de novo"
L.TASK_TALENT = "Ponto de talento: %s %d/%d"  -- Begriffe: BONUS_TALENTS
L.TASK_TRAINER = "Aprender com o instrutor"  -- Begriffe: LEARN, TUTORIAL_TITLE14
L.TASK_PET = "Aprender com o instrutor de ajudantes"  -- Begriffe: LEARN, PETS; zu prüfen
L.WINDOW_PET_UNKNOWN_HINT = "No instrutor de ajudantes você paga com dinheiro. O Mentor reconhece lá o que você já comprou, também pelos requisitos dos graus superiores."  -- Begriffe: PETS, ERR_NOT_ENOUGH_MONEY; zu prüfen
L.TASK_PET_TEACH = "Ensinar ao seu ajudante"  -- Begriffe: PETS; zu prüfen
L.PET_TEACH_HINT = "Comprado. Abra Treinamento de Feras no seu grimório e ensine ao seu ajudante; isso custa os pontos de treinamento dele."  -- Begriffe: TRAINING_POINTS_LABEL, PETS; zu prüfen
L.PET_PREFIX = "Habilidade de ajudante"  -- Begriffe: PET_SPELLS_TEMPLATE, PETS
L.PET_FROM_TRAINER = "Com o instrutor de ajudantes"  -- Begriffe: PETS; zu prüfen
L.PET_FROM_TAMING = "Domesticando: %s"  -- Begriffe: NOT_TAMEABLE
L.PET_TAMER = "%s (%s, nível %s)"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.PET_FROM_TAMING_NONE = "Domesticando (nenhuma fera com local conhecido)"  -- Begriffe: NOT_TAMEABLE
L.PET_LEVEL_TP = "Ajudante nível %d, %d pontos de treinamento"  -- Begriffe: PETS, UNIT_LEVEL_TEMPLATE, TRAINING_POINTS_LABEL
L.PET_WAIT_LEVEL = "A partir do nível %d do ajudante. Seu ajudante é nível %d."  -- Begriffe: PETS, UNIT_LEVEL_TEMPLATE
L.PET_CALL_HINT = "Chame seu ajudante para que o Mentor veja o nível dele. Ainda não tem? Dome uma fera primeiro."  -- Begriffe: PETS
L.PET_ONLY_FAMILIES = "Somente: %s"
L.PET_NOT_FAMILIES = "Todas exceto: %s"
L.PET_CHECK = "Nível a verificar: as fontes divergem"
L.TASK_MACRO = "Criar macro: %s"  -- Begriffe: MACRO
L.TASK_MACRO_PLACE = "Colocar a macro na barra: %s"  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.MACRO_PICKUP = "Arrastar para a barra"  -- Begriffe: ACTIONBARS_LABEL
L.MACRO_PICKUP_HINT = "Clique: a macro fica presa ao cursor. Solte-a em um espaço livre da sua barra de ação."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.MACRO_NOT_ON_BAR = "Criada, mas ainda não está em nenhuma barra de ação."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.STATUS_LEARN = "Aprender"  -- GlobalStrings LEARN
L.STATUS_INFO = "Observação"
L.STATUS_OPEN = "Pendente"
L.TALENTS_SCAN_TITLE = "Árvore de talentos do jogo"  -- Begriffe: TALENTS
L.TALENTS_SCAN_NONE = "O jogo não está fornecendo dados de talentos agora. Abra a janela de talentos uma vez e tente novamente."  -- Begriffe: TALENTS

-- Kern: Makros
L.MACRO_CREATE = "Criar"
L.MACRO_UPDATE = "Atualizar"
L.MACRO_FROM_LEVEL = "a partir do nível %d"  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.MACRO_DONE = "A macro \"%s\" foi criada. Arraste-a para sua barra de ação."  -- Begriffe: MACRO, ACTIONBARS_LABEL
L.TOOL_HEADER = "Ferramentas do Mentor"  -- Begriffe: MACROS
L.TOOL_WINDOW = "Abrir a janela do guia"
L.TOOL_WINDOW_NAME = "Mentor Forever"
L.TOOL_TAME = "Abrir a aba Domar"  -- Begriffe: TAMEABLE
L.TOOL_TAME_NAME = "Domar"  -- Begriffe: TAMEABLE
L.TOOL_TAME_HINT = "Abre a aba Domar: feras especiais e qual fera ensina cada habilidade de ajudante."  -- Begriffe: TAMEABLE, PETS
L.TOOL_ERR_TAKEN = "Você já tem uma macro própria chamada \"%s\". O Mentor não a substitui; renomeie-a e tente de novo."  -- Begriffe: MACRO
L.TOOL_WINDOW_HINT = "Abre e fecha a janela do guia."
L.TOOL_TRAINER_NAME = "Instrutor"  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.TOOL_TRAINER_HINT = "Marca no mapa o instrutor de classe mais próximo da sua facção."  -- Begriffe: MINIMAP_TRACKING_TRAINER_CLASS
L.TOOL_PET_TRAINER_NAME = "Inst. ajudantes"  -- Begriffe: PETS; zu prüfen
L.TOOL_PET_TRAINER_HINT = "Marca no mapa o instrutor de ajudantes mais próximo da sua facção."  -- Begriffe: PETS; zu prüfen
L.MACRO_DRAG_HINT = "Clique ou arraste: crie a macro e arraste-a para sua barra de ação."  -- Begriffe: ACTIONBARS_LABEL, DRAG_MODEL
L.MACRO_ERR_COMBAT = "O Mentor Forever não pode criar macros em combate."  -- Begriffe: COMBAT, MACROS
L.MACRO_ERR_FULL = "Não há mais espaço para macros. Exclua uma macro antiga."  -- Begriffe: MACROS, DELETE
L.MACRO_ERR_TOOLONG = "A macro ultrapassaria 255 caracteres."  -- Begriffe: MACROFRAME_CHAR_LIMIT
L.MACRO_ERR_LOADING = "Os nomes dos feitiços ainda estão carregando. Tente novamente em instantes."  -- Begriffe: SPELLS
L.MACRO_ERR_API = "O jogo não permite isso agora."

-- Kern: Minikarte
L.MINIMAP_LEFT = "Clique esquerdo: abrir ou fechar a janela"  -- Begriffe: CLOSE
L.MINIMAP_RIGHT = "Clique direito: Configurações"  -- Begriffe: SETTINGS, HELPFRAME_REPORT_PLAYER_RIGHT_CLICK
L.MINIMAP_DRAG = "Arrastar: mover o botão"  -- Begriffe: DRAG_MODEL
L.MINIMAP_OPEN_COUNT = "Tarefas pendentes: %d"

-- Kern: Optionen
L.SETTINGS_GUIDES = "Guias para sua classe"  -- Begriffe: CLASS
L.SETTINGS_ACTIVE = "ativo"
L.SETTINGS_BUILTIN = "integrado"
L.SETTINGS_IMPORTED = "importado"
L.SETTINGS_USE = "Usar"
L.SETTINGS_EXPORT = "Como texto"
L.SETTINGS_DELETE = "Excluir"  -- Begriffe: DELETE
L.SETTINGS_DELETE_CONFIRM = "Excluir o guia \"%s\"? Isso não pode ser desfeito."  -- Begriffe: DELETE
L.SETTINGS_IMPORT = "Importar guia…"  -- Begriffe: HUD_EDIT_MODE_IMPORT_LAYOUT
L.SETTINGS_OPEN_ON_LEVEL = "Abrir a janela ao passar de nível (nunca em combate)"  -- Begriffe: PLAYER_LEVEL_UP, COMBAT
L.SETTINGS_CREATE_TITLE = "Criar seu próprio guia"
L.SETTINGS_CREATE_HOWTO = "1. Selecione o texto abaixo e copie-o com Ctrl+C (Cmd+C no Mac).\n2. Cole-o em um chat com uma IA (por ex. Claude) e responda às perguntas dela sobre classe, estilo de jogo e preferências.\n3. No final, a IA gera um texto de importação que começa com !MENTOR1!. Copie-o inteiro.\n4. Clique aqui em \"Importar guia…\", cole, verifique e aplique.\nO Mentor Forever verifica cada entrada no jogo e mostra os erros com o número da linha."  -- Begriffe: MENU_EDIT_COPY, APPLY
L.SETTINGS_PROMPT_SELECT = "Selecionar todos"  -- GlobalStrings MENU_EDIT_SELECT_ALL
L.SETTINGS_PROMPT_COPY_HINT = "Selecionado. Agora pressione Ctrl+C (Cmd+C no Mac)."  -- Begriffe: MENU_EDIT_COPY

-- Kern: Import
L.IMPORT_HINT = "Cole o texto de importação (ele começa com !MENTOR1!) com Ctrl+V (Cmd+V no Mac) e clique em \"Verificar\"."  -- Begriffe: MENU_EDIT_PASTE
L.IMPORT_APPLY = "Aplicar"  -- GlobalStrings APPLY
L.IMPORT_CLEAR = "Limpar"  -- Begriffe: CLEAR
L.IMPORT_REPLACES = "Substitui seu guia atual com o mesmo identificador."  -- Begriffe: REPLACE
L.IMPORT_REPLACES_BUILTIN = "Substitui o guia embutido (versão de %s)."  -- Begriffe: REPLACE
L.IMPORT_OLDER_THAN_BUILTIN = "Não é mais novo que o guia embutido (versão de %s). O Mentor continua usando o embutido; dê ao seu guia um identificador próprio ou uma data mais recente."
L.IMPORT_OK = "Válido: \"%s\" para %s. Pontos de talento: %d, níveis com instrutor: %d, macros: %d."  -- Begriffe: BONUS_TALENTS, TUTORIAL_TITLE14, MACROS
L.IMPORT_SAVED = "O guia \"%s\" foi salvo e está ativo."
L.IMPORT_ERRORS = "Erros: %d. O guia não pode ser importado assim:"
L.IMPORT_WARNINGS = "Avisos (%d):"
L.IMPORT_LINE = "Linha %d: %s"
L.GUIDE_REJECTED = "O guia integrado %s tem erros e não foi carregado. Detalhes: /mentor debug"

-- Kern: Import-Fehler (Core/Format.lua, Core/Json.lua)
L.IMPORT_ERR_empty = "O campo está vazio."
L.IMPORT_ERR_header = "A marca !MENTOR1! está ausente. Copie o texto inteiro."
L.IMPORT_ERR_json_empty = "Falta o conteúdo depois da marca."
L.IMPORT_ERR_json_toolong = "O texto é longo demais."
L.IMPORT_ERR_json_string = "Um texto entre aspas não foi fechado."
L.IMPORT_ERR_json_newline = "Quebra de linha no meio de um texto. Escreva \\n para uma quebra de linha."
L.IMPORT_ERR_json_escape = "Caractere inválido depois de \\."
L.IMPORT_ERR_json_number = "Número inválido."
L.IMPORT_ERR_json_value = "Não há um valor válido aqui."
L.IMPORT_ERR_json_key = "Aqui é esperado um nome de campo entre aspas (ou há uma vírgula a mais)."
L.IMPORT_ERR_json_colon = "Faltam os dois-pontos depois do nome do campo."
L.IMPORT_ERR_json_comma = "Falta aqui uma vírgula ou um colchete de fechamento."
L.IMPORT_ERR_json_duplicate = "O campo \"%s\" aparece duas vezes."
L.IMPORT_ERR_json_depth = "Aninhamento profundo demais."
L.IMPORT_ERR_json_eof = "O texto termina cedo demais. Ele foi copiado inteiro?"
L.IMPORT_ERR_json_trailing = "Há mais texto depois do fim do guia."
L.IMPORT_ERR_json_internal = "Erro inesperado durante a leitura."
L.IMPORT_ERR_notObject = "O guia deve começar com {."
L.IMPORT_ERR_format = "\"format\" deve ser \"mentor-guide\"."
L.IMPORT_ERR_version = "A versão %s não é compatível (esperada: 1)."  -- Begriffe: VERSION
L.IMPORT_ERR_id = "\"id\" está ausente ou é inválido (apenas letras minúsculas, números e hifens)."
L.IMPORT_ERR_class = "Classe desconhecida \"%s\"."  -- Begriffe: CLASS, UNKNOWN
L.IMPORT_ERR_otherClass = "Este guia é para %s, não para sua classe. Ele só aparece para personagens compatíveis."  -- Begriffe: CLASS
L.IMPORT_ERR_date = "\"%s\" não é uma data no formato AAAA-MM-DD."
L.IMPORT_ERR_missing = "\"%s\" está ausente."  -- Begriffe: ADDON_MISSING
L.IMPORT_ERR_type = "\"%s\" tem o tipo errado (esperado: %s)."
L.IMPORT_ERR_emptyText = "\"%s\" está vazio."
L.IMPORT_ERR_textNotObject = "\"%s\" deve conter idiomas, por ex. { \"de\": \"…\" }."
L.IMPORT_ERR_tooLong = "\"%s\" é longo demais (máximo de %s caracteres)."
L.IMPORT_ERR_tooMany = "\"%s\" tem entradas demais (máximo de %s)."
L.IMPORT_ERR_range = "\"%s\" deve estar entre %s e %s."
L.IMPORT_ERR_unknownField = "Campo desconhecido em %s: \"%s\" (ignorado)."
L.IMPORT_ERR_unknownLanguage = "Idioma desconhecido em %s: \"%s\" (ignorado)."  -- Begriffe: LANGUAGE
L.IMPORT_ERR_key = "%s: \"key\" está ausente ou é inválido."
L.IMPORT_ERR_duplicateKey = "%s: o identificador \"%s\" já existe."
L.IMPORT_ERR_duplicateLevel = "%s: o nível %s já existe."  -- Begriffe: UNIT_LEVEL_TEMPLATE
L.IMPORT_ERR_sameCell = "%s está na mesma posição que \"%s\"."
L.IMPORT_ERR_overMax = "%s: \"%s\" tem mais pontos do que seus %s graus."  -- Begriffe: TOOLTIP_TALENT_RANK
L.IMPORT_ERR_unknownTalent = "%s: o talento \"%s\" não está em \"talents\"."  -- Begriffe: TALENT
L.IMPORT_ERR_talentNotFound = "O talento \"%s\" não foi encontrado na árvore de talentos. Ele não será marcado automaticamente."  -- Begriffe: TALENT
L.IMPORT_ERR_do = "%s: \"do\" deve ser learn, skip, optional ou info, não \"%s\"."
L.IMPORT_ERR_needsSpells = "%s: aprender ou pular exige IDs de feitiço. Caso contrário, use \"do\": \"info\" com um texto."  -- Begriffe: LEARN, RENOWN_LEVEL_UP_SKIP_BUTTON, SPELLS
L.IMPORT_ERR_spellId = "%s: \"%s\" não é um ID de feitiço."  -- Begriffe: SPELLS
L.IMPORT_ERR_noSuchSpell = "%s: o ID de feitiço %s não existe no jogo."  -- Begriffe: SPELLS
L.IMPORT_ERR_token = "%s: o marcador {%s} é inválido. Só {spell:ID} é permitido."
L.IMPORT_ERR_replaces = "%s: substitui uma macro que não existe (\"%s\")."  -- Begriffe: MACRO, REPLACE
L.IMPORT_ERR_icon = "%s: ícone inválido (ignorado)."
L.IMPORT_HINT_LINK = "Ou um link de talentos do talentsforever.com: ele substitui os talentos do seu guia."
L.LINK_POINTS = "Talentos do link: %d / %d / %d pontos."
L.LINK_ORDER_GUESSED = "O link não tem ordem. O Mentor distribui os pontos árvore por árvore, de cima para baixo; confira a ordem na aba Níveis."
L.LINK_ORDER_PARTIAL = "A ordem no link está incompleta. O Mentor distribui os pontos restantes árvore por árvore, de cima para baixo."
L.LINK_BASE = "Instrutor, macros, dicas e notas continuam de \"%s\"."
L.LINK_NO_BASE = "Não há guia para esta classe. O novo guia contém apenas os talentos."
L.IMPORT_ERR_link_bad = "Este não é um link de talentos do talentsforever.com. Copie o link da barra de endereço da página."
L.IMPORT_ERR_link_class = "O link não indica uma classe conhecida."
L.IMPORT_ERR_link_oldVersion = "O link é de árvores de talentos antigas. Abra-o no talentsforever.com e copie o link novamente da barra de endereço."
L.IMPORT_ERR_link_tooMany = "O link distribui mais de 51 pontos de talento."
L.IMPORT_ERR_link_empty = "O link não tem pontos de talento distribuídos."
L.IMPORT_ERR_link_combat = "O Mentor não consegue carregar os dados de talentos em combate. Tente de novo depois do combate."
L.IMPORT_ERR_link_data = "Os dados de talentos estão faltando. O addon \"Mentor Forever – Data\" está instalado e ativado?"  -- Begriffe: ADDON_LIST
L.IMPORT_ERR_link_noTalents = "O módulo de dados não tem as árvores de talentos desta classe. Atualize o Mentor Forever."
L.IMPORT_ERR_race = "%s: raça desconhecida \"%s\" (permitidas: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE). A entrada não é mostrada para nenhuma raça."
L.IMPORT_ERR_wowhead = "\"wowhead\" não é um link do Wowhead (ignorado)."

-- Kern: Feedback (Core/Feedback.lua, UI/Feedback.lua)
L.FEEDBACK_BUTTON = "Comentários"  -- Begriffe: HELPFRAME_SUGGESTION_BUTTON_DESCRIPTION
L.FEEDBACK_TITLE = "Mentor Forever – Comentários"
L.FEEDBACK_TOOLTIP = "Comunicar um erro, enviar uma ideia ou um elogio."  -- Begriffe: BUG_BUTTON, HELPFRAME_BUG_BUTTON_DESCRIPTION
L.FEEDBACK_INTRO = "O jogo não consegue abrir links. Selecione um link, copie-o com Ctrl+C (Cmd+C no Mac) e cole-o no seu navegador."  -- Begriffe: MENU_EDIT_COPY
L.FEEDBACK_FORM = "Formulário (sem login)"
L.FEEDBACK_FORM_MISSING = "O formulário ainda não está pronto. Até lá, use o GitHub."
L.FEEDBACK_GITHUB = "GitHub (com uma conta do GitHub)"
L.FEEDBACK_INFO = "Bloco de informações: versão, classe, nível, raça, idioma e guia, sem nomes de personagem"  -- Begriffe: VERSION, CLASS, GUILD_RECRUITMENT_LEVEL, RACE, LANGUAGE
L.FEEDBACK_INFO_PASTE = "Se for comunicar um erro, cole-o no formulário ou no issue. Assim conseguimos reproduzir o erro."  -- Begriffe: BUG_BUTTON
L.FEEDBACK_INFO_IN_LINK = "O link do formulário já o inclui. Para o GitHub, selecione e copie-o aqui."  -- Begriffe: MENU_EDIT_COPY
