# -*- coding: utf-8 -*-
"""Source of all interface texts of Mentor Forever in seven languages.

This is the only place where texts are maintained. tools/locales/build_locales.py
generates addon/MentorForever/Locales/<language>.lua from it. Then run
`python3 tests/test_locales.py`.

Rules:
- Never translate word for word. Game terms as each client names them.
- Source of the game terms: Blizzard's GlobalStrings from WoW Forever, build BUILD,
  fetched via wago.tools (extract in tools/locales/globalstrings.json).
  gs="KEY": the text is copied verbatim from GlobalStrings.
  uses=[...]: a sentence of our own that uses the terms from these GlobalStrings.
- check=[...]: languages whose term is not verified ("to check").
- Spell, talent, item, class and zone names do not belong here;
  the core gets them from the game by their ID at runtime.
- Placeholders: %s, %d in the same order in all languages (no %1$s,
  so the tests run outside the game). No single "|" (game escape character).
- Form of address: German "du", French "vous", Spanish "tú", Portuguese "você",
  Russian "вы", as in each client.
- es= covers esES and esMX, esMX= overrides Mexico only.
"""

BUILD = "1.60.1.71139"
LANGS = ["deDE", "enUS", "frFR", "esES", "esMX", "ptBR", "ruRU"]

SECTIONS = []


def section(title):
    SECTIONS.append((title, []))


def T(key, de=None, en=None, fr=None, es=None, esMX=None, pt=None, ru=None,
      gs=None, uses=(), check=(), note=None):
    texts = None
    if gs is None:
        texts = {"deDE": de, "enUS": en, "frFR": fr, "esES": es,
                 "esMX": esMX if esMX is not None else es, "ptBR": pt, "ruRU": ru}
    SECTIONS[-1][1].append({"key": key, "gs": gs, "texts": texts,
                            "uses": list(uses), "check": list(check), "note": note})


# ---------------------------------------------------------------------------
section("General")

T("ADDON_NAME",
  de="Mentor Forever", en="Mentor Forever", fr="Mentor Forever", es="Mentor Forever",
  pt="Mentor Forever", ru="Mentor Forever",
  note="Proper name, not translated.")

T("ADDON_NOTES",
  de="Dein Guide im Spiel: Stufe, Lehrer, Talente und Makros",
  en="Your guide in the game: level, trainers, talents and macros",
  fr="Votre guide en jeu : niveau, maîtres, talents et macros",
  es="Tu guía en el juego: nivel, instructores, talentos y macros",
  pt="Seu guia no jogo: nível, instrutores, talentos e macros",
  ru="Ваше руководство в игре: уровень, учителя, таланты и макросы",
  uses=["TUTORIAL_TITLE14", "TALENTS", "MACROS"],
  note="Same text as ## Notes in the TOC.")

T("ADDON_LOADED",
  de="Mentor Forever %s ist geladen. Öffne den Guide mit /mentor oder /mf.",
  en="Mentor Forever %s loaded. Open the guide with /mentor or /mf.",
  fr="Mentor Forever %s est chargé. Ouvrez le guide avec /mentor ou /mf.",
  es="Mentor Forever %s cargado. Abre la guía con /mentor o /mf.",
  pt="Mentor Forever %s carregado. Abra o guia com /mentor ou /mf.",
  ru="Mentor Forever %s загружен. Откройте руководство командой /mentor или /mf.",
  note="%s = version number.")

T("UNKNOWN", gs="UNKNOWN")
T("YES", gs="YES")
T("NO", gs="NO")
T("NONE", gs="NONE")
T("ALL", gs="ALL")

# ---------------------------------------------------------------------------
section("Commands")





T("SLASH_UNKNOWN",
  de="Unbekannter Befehl: %s", en="Unknown command: %s",
  fr="Commande inconnue : %s", es="Comando desconocido: %s",
  pt="Comando desconhecido: %s", ru="Неизвестная команда: %s",
  uses=["UNKNOWN", "COMMAND"])

T("DEBUG_ON",
  de="Prüfmeldungen sind an.", en="Diagnostic messages are on.",
  fr="Les messages de diagnostic sont activés.", es="Los mensajes de diagnóstico están activados.",
  pt="As mensagens de diagnóstico estão ativadas.", ru="Диагностические сообщения включены.")

T("DEBUG_OFF",
  de="Prüfmeldungen sind aus.", en="Diagnostic messages are off.",
  fr="Les messages de diagnostic sont désactivés.", es="Los mensajes de diagnóstico están desactivados.",
  pt="As mensagens de diagnóstico estão desativadas.", ru="Диагностические сообщения выключены.")

T("DEBUG_MISSING_TEXTS",
  de="Fehlende Texte in %s: %d", en="Missing texts in %s: %d",
  fr="Textes manquants en %s : %d", es="Textos que faltan en %s: %d",
  pt="Textos ausentes em %s: %d", ru="Недостающие тексты (%s): %d",
  note="%s = language code, %d = count.")

# ---------------------------------------------------------------------------
section("Combat and modules")

T("COMBAT_BLOCKED", gs="ERR_NOT_IN_COMBAT")

T("COMBAT_BANNER",
  de="Im Kampf: Die Anzeige bleibt, Knöpfe sind bis zum Kampfende gesperrt.",
  en="In combat: the display stays, buttons are locked until combat ends.",
  fr="En combat : l’affichage reste visible, les boutons sont verrouillés jusqu’à la fin du combat.",
  es="En combate: la información sigue visible, los botones se bloquean hasta que termine el combate.",
  pt="Em combate: as informações continuam visíveis, os botões ficam bloqueados até o fim do combate.",
  ru="В бою: информация остается на экране, кнопки заблокированы до конца боя.",
  uses=["COMBAT"])

T("COMBAT_QUEUED",
  de="Wird nach dem Kampf ausgeführt.", en="Will be done after combat.",
  fr="Sera effectué après le combat.", es="Se hará después del combate.",
  pt="Será feito após o combate.", ru="Будет выполнено после боя.",
  uses=["COMBAT"])


T("MODULE_MISSING",
  de="Das Modul %s fehlt. Installiere Mentor Forever bitte neu.",
  en="The module %s is missing. Please reinstall Mentor Forever.",
  fr="Le module %s est manquant. Veuillez réinstaller Mentor Forever.",
  es="Falta el módulo %s. Vuelve a instalar Mentor Forever.",
  pt="O módulo %s está ausente. Reinstale o Mentor Forever.",
  ru="Модуль %s отсутствует. Переустановите Mentor Forever.",
  uses=["ADDON_MISSING"])

T("MODULE_LOAD_FAILED",
  de="Das Modul %s ließ sich nicht laden (%s).",
  en="The module %s could not be loaded (%s).",
  fr="Impossible de charger le module %s (%s).",
  es="No se pudo cargar el módulo %s (%s).",
  pt="Não foi possível carregar o módulo %s (%s).",
  ru="Не удалось загрузить модуль %s (%s).",
  note="1st %s = module name, 2nd %s = reason from the game.")

# ---------------------------------------------------------------------------
section("Guide window")


T("WINDOW_MOVE_HINT",
  de="Zum Verschieben am Titel ziehen", en="Drag the title bar to move",
  fr="Faites glisser la barre de titre pour déplacer", es="Arrastra la barra de título para mover",
  pt="Arraste a barra de título para mover", ru="Перетащите заголовок, чтобы переместить окно",
  uses=["DRAG_MODEL"])

T("WINDOW_RESIZE_HINT",
  de="Ziehen, um die Größe zu ändern", en="Drag to resize",
  fr="Faites glisser pour redimensionner", es="Arrastra para cambiar el tamaño",
  pt="Arraste para redimensionar", ru="Потяните, чтобы изменить размер",
  uses=["DRAG_MODEL"])






T("TAB_ROTATION",
  de="Rotation", en="Rotation", fr="Rotation", es="Rotación", pt="Rotação", ru="Ротация",
  note="Not a game term, but common in the player community in all languages.")

T("TAB_RAID", gs="RAID",
  note="Official term, 'Schlachtzug' in the German client.")

T("TAB_GUIDES",
  de="Guides", en="Guides", fr="Guides", es="Guías", pt="Guias", ru="Руководства")


# ---------------------------------------------------------------------------
section("Level and level card")





T("LEVEL_REQUIRES", gs="ITEM_MIN_LEVEL")

T("LEVEL_RANGE",
  de="Stufe %d bis %d", en="Level %d to %d", fr="Niveau %d à %d", es="Nivel %d a %d",
  pt="Nível %d a %d", ru="Уровни с %d по %d",
  uses=["UNIT_LEVEL_TEMPLATE"])

T("LEVEL_NEXT",
  de="Nächste Stufe: %s", en="Next level: %s", fr="Niveau suivant : %s",
  es="Siguiente nivel: %s", pt="Próximo nível: %s", ru="Следующий уровень: %s")


T("ROW_TALENT", gs="TALENT")

T("ROW_TRAINER",
  de="Lehrer", en="Trainer", fr="Maître", es="Instructor", pt="Instrutor", ru="Учитель",
  uses=["TUTORIAL_TITLE14", "MINIMAP_TRACKING_TRAINER_CLASS"],
  note="Singular of TUTORIAL_TITLE14 ('Lehrer', 'Trainers').")

T("ROW_MACROS", gs="MACROS")





# ---------------------------------------------------------------------------
section("Buttons")

T("BTN_SET_POINT",
  de="Punkt setzen", en="Spend point", fr="Placer le point", es="Asignar punto",
  pt="Distribuir ponto", ru="Вложить очко",
  uses=["BONUS_TALENTS"])

T("BTN_SET_DUE",
  de="Fällige Punkte setzen (%d)", en="Spend due points (%d)",
  fr="Placer les points prévus (%d)", es="Asignar puntos pendientes (%d)",
  pt="Distribuir pontos pendentes (%d)", ru="Вложить положенные очки (%d)",
  uses=["BONUS_TALENTS"])

T("BTN_VIEW",
  de="Ansehen", en="View", fr="Voir", es="Ver", pt="Ver", ru="Открыть")

T("BTN_FIND_TRAINER",
  de="Lehrer finden", en="Find trainer", fr="Trouver un maître", es="Buscar instructor",
  pt="Encontrar instrutor", ru="Найти учителя",
  uses=["MINIMAP_TRACKING_TRAINER_CLASS"])

T("BTN_FIND_PET_TRAINER",
  de="Tierausbilder finden", en="Find pet trainer", fr="Trouver un dresseur de familiers",
  es="Buscar instructor de mascotas", pt="Encontrar instrutor de ajudantes",
  ru="Найти дрессировщика питомцев",
  uses=["PETS"], check=["deDE", "frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="The pet trainer's NPC title is not in GlobalStrings, see TRAINER_PET.")



T("BTN_LEARN_RECOMMENDED",
  de="Empfohlenes erlernen", en="Learn recommended", fr="Apprendre ce qui est recommandé",
  es="Aprender lo recomendado", pt="Aprender o recomendado", ru="Изучить рекомендуемое",
  uses=["LEARN", "VIDEO_OPTIONS_RECOMMENDED"])

T("BTN_IMPORT", gs="HUD_EDIT_MODE_IMPORT_LAYOUT")
T("BTN_CANCEL", gs="CANCEL")
T("BTN_RESET", gs="RESET")


# ---------------------------------------------------------------------------
section("Status (frame colours)")

T("STATUS_LEARNED",
  de="Erlernt", en="Learned", fr="Appris", es="Aprendido", pt="Aprendido", ru="Изучено",
  uses=["TRADE_SKILLS_LEARNED_TAB"], note="Gold frame.")


T("STATUS_NEXT_STEP",
  de="Nächster Schritt", en="Next step", fr="Prochaine étape", es="Siguiente paso",
  pt="Próximo passo", ru="Следующий шаг",
  note="Light green pulsing frame.")

T("STATUS_CATCHUP",
  de="Nachholen", en="Catch up", fr="À rattraper", es="Pendiente", pt="Pendente",
  ru="Наверстать", note="Orange frame.")

T("STATUS_OPTIONAL",
  de="Optional", en="Optional", fr="Optionnel", es="Opcional", pt="Opcional",
  ru="Дополнительно",
  uses=["OPTIONAL"], note="Silver frame. GlobalStrings has the word in lower case.")

T("STATUS_SKIP", gs="RENOWN_LEVEL_UP_SKIP_BUTTON", note="Red frame.")

T("STATUS_UNAVAILABLE",
  de="Nicht verfügbar", en="Unavailable", fr="Indisponible", es="No disponible",
  pt="Indisponível", ru="Недоступно",
  uses=["UNAVAILABLE"],
  note="Grey frame. French written out in full and Portuguese in the singular; "
       "GlobalStrings abbreviates there ('Indisp.', 'Indisponíveis').")

T("STATUS_DONE",
  de="Erledigt", en="Done", fr="Terminé", es="Hecho", pt="Concluído", ru="Готово",
  uses=["DONE"])

T("STATUS_DETECTED",
  de="erkannt", en="detected", fr="détecté", es="detectado", pt="detectado",
  ru="определено", note="Tick came automatically from the game.")

T("STATUS_CHECK_INGAME",
  de="im Spiel prüfen", en="check in game", fr="à vérifier en jeu",
  es="comprobar en el juego", pt="verificar no jogo", ru="проверить в игре")


T("STATUS_OTHER_CLASS",
  de="andere Klasse", en="other class", fr="autre classe", es="otra clase",
  pt="outra classe", ru="другой класс",
  uses=["CLASS"])

# ---------------------------------------------------------------------------
section("Catch up")

T("CATCHUP_SUMMARY",
  de="Bis Stufe %d: %d offen, %d erledigt",
  en="Up to level %d: %d open, %d done",
  fr="Jusqu’au niveau %d : %d en attente, %d terminés",
  es="Hasta el nivel %d: %d pendientes, %d hechas",
  pt="Até o nível %d: %d pendentes, %d concluídas",
  ru="До %d-го уровня: осталось %d, выполнено %d")

T("CATCHUP_OLDEST_FIRST",
  de="älteste zuerst", en="oldest first", fr="les plus anciens d’abord",
  es="las más antiguas primero", pt="as mais antigas primeiro", ru="сначала самые старые")


T("CATCHUP_NOT_IN_SPELLBOOK",
  de="fehlt im Zauberbuch", en="missing from spellbook", fr="absent du grimoire",
  es="no está en Hechizos", pt="ausente do grimório", ru="нет среди заклинаний",
  uses=["SPELLBOOK"],
  note="Spanish: the spellbook is called 'Hechizos' in the client.")

T("CATCHUP_MARK",
  de="Abhaken", en="Check off", fr="Cocher", es="Marcar", pt="Marcar", ru="Отметить")

T("CATCHUP_UNMARK",
  de="Haken entfernen", en="Uncheck", fr="Décocher", es="Desmarcar", pt="Desmarcar",
  ru="Снять отметку")

T("CATCHUP_MARK_HINT",
  de="Von Hand als erledigt abhaken. Mentor zeigt den Eintrag dann unter „Abgehakt“ und zählt ihn nicht mehr mit.",
  en="Tick this off by hand. Mentor then lists it under “Checked off” and stops counting it.",
  fr="Cocher à la main comme terminé. Mentor l’affiche alors sous « Coché » et ne le compte plus.",
  es="Márcalo a mano como hecho. Mentor lo mostrará en «Marcado» y dejará de contarlo.",
  pt="Marque à mão como concluído. O Mentor passa a mostrá-lo em “Marcado” e deixa de contá-lo.",
  ru="Отметить вручную как выполненное. Mentor покажет запись в разделе «Отмечено» и перестанет ее учитывать.",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("CATCHUP_UNMARK_HINT",
  de="Haken entfernen: Der Eintrag kommt zurück in die Liste.",
  en="Remove the tick: the entry goes back into the list.",
  fr="Retirer la coche : l’entrée revient dans la liste.",
  es="Quitar la marca: la entrada vuelve a la lista.",
  pt="Remover a marca: a entrada volta para a lista.",
  ru="Снять отметку: запись вернется в список.",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("CATCHUP_CHECKED_HEADER",
  de="Abgehakt", en="Checked off", fr="Coché", es="Marcado", pt="Marcado", ru="Отмечено",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"], note="Header above the tasks ticked off by hand.")

# ---------------------------------------------------------------------------
section("Talents")

T("TALENT_RANK", gs="TOOLTIP_TALENT_RANK")
T("TALENT_UNSPENT", gs="UNSPENT_TALENT_POINTS")
T("TALENT_POINTS", gs="BONUS_TALENTS")

T("TALENT_DUE",
  de="Fällig: %s", en="Due: %s", fr="À placer : %s", es="Pendiente: %s",
  pt="Pendente: %s", ru="Следующий: %s",
  note="%s = talent name with rank from the game.")

T("TALENT_PLAN_LEVELING",
  de="Leveln", en="Leveling", fr="Montée en niveau", es="Subir de nivel",
  pt="Passar de nível", ru="Прокачка",
  uses=["PLAYER_LEVEL_UP"],
  note="German deliberately 'Leveln' (common player term); GlobalStrings says 'Aufsteigen'.")

T("TALENT_PLAN_RAID", gs="RAID")

T("TALENT_CONFIRM_HINT",
  de="Bestätige die Punkte danach im Talentfenster.",
  en="Then confirm the points in the talent window.",
  fr="Confirmez ensuite les points dans la fenêtre des talents.",
  es="Después confirma los puntos en la ventana de talentos.",
  pt="Depois confirme os pontos na janela de talentos.",
  ru="Затем подтвердите очки в окне талантов.",
  uses=["TALENTS"])

T("TALENT_RESPEC_HINT",
  de="Talente verlernen geht nur beim Lehrer deiner Klasse.",
  en="You can only unlearn talents at your class trainer.",
  fr="Vous ne pouvez oublier vos talents qu’auprès de votre maître de classe.",
  es="Solo puedes olvidar tus talentos con tu instructor de clase.",
  pt="Você só pode desaprender talentos com o instrutor da sua classe.",
  ru="Забыть таланты можно только у учителя вашего класса.",
  uses=["CONFIRM_TALENT_WIPE_1", "MINIMAP_TRACKING_TRAINER_CLASS"])

T("TALENT_DUAL_SPEC", gs="LEVEL_UP_DUALSPEC")
T("TALENT_SPEC_PRIMARY", gs="DUAL_SPEC_PRIMARY")
T("TALENT_SPEC_SECONDARY", gs="DUAL_SPEC_SECONDARY")

# ---------------------------------------------------------------------------
section("Trainers")

T("TRAINER_CLASS", gs="MINIMAP_TRACKING_TRAINER_CLASS",
  note="Official term from the minimap menu, German 'Lehrer für eine Klasse'.")

T("TRAINER_PET",
  de="Tierausbilder", en="Pet Trainer", fr="Dresseur de familiers",
  es="Instructor de mascotas", pt="Instrutor de ajudantes", ru="Дрессировщик питомцев",
  uses=["PETS", "TRAINING_POINTS_LABEL"],
  check=["deDE", "frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="NPC title, not in GlobalStrings. English is the well-known Classic title. "
       "Please read it off at the pet trainer in the game and enter it here.")

T("TRAINER_STABLE", gs="MINIMAP_TRACKING_STABLEMASTER")

T("TRAINER_NOTHING",
  de="Beim Lehrer gibt es nichts Neues.", en="Nothing new at the trainer.",
  fr="Rien de nouveau chez le maître.", es="Nada nuevo con el instructor.",
  pt="Nada de novo com o instrutor.", ru="У учителя ничего нового.",
  uses=["TUTORIAL_TITLE14"])

T("TRAINER_ONLY_OPTIONAL",
  de="Beim Lehrer ist nur Optionales dabei.", en="Only optional ranks at the trainer.",
  fr="Uniquement des rangs facultatifs chez le maître.",
  es="Solo hay rangos opcionales con el instructor.",
  pt="Só há graus opcionais com o instrutor.",
  ru="У учителя только необязательные уровни.",
  uses=["TUTORIAL_TITLE14", "TOOLTIP_TALENT_RANK", "OPTIONAL"])

T("TRAINER_WAYPOINT_SET",
  de="Ziel gesetzt: %s", en="Waypoint set: %s", fr="Destination définie : %s",
  es="Destino marcado: %s", pt="Destino marcado: %s", ru="Цель отмечена: %s",
  uses=["MAP_PIN"])

T("TRAINER_NONE_ON_CONTINENT",
  de="Auf diesem Kontinent ist kein passender Lehrer bekannt. Der nächste ist in %s.",
  en="No matching trainer is known on this continent. The nearest one is in %s.",
  fr="Aucun maître correspondant n’est connu sur ce continent. Le plus proche se trouve à %s.",
  es="No se conoce ningún instructor adecuado en este continente. El más cercano está en %s.",
  pt="Nenhum instrutor adequado é conhecido neste continente. O mais próximo fica em %s.",
  ru="На этом континенте подходящий учитель не известен. Ближайший: %s.",
  uses=["CONTINENT"], note="%s = zone name from the game.")

T("TRAINER_NONE_KNOWN",
  de="Für deine Klasse und Fraktion ist noch kein Lehrer bekannt.",
  en="No trainer is known yet for your class and faction.",
  fr="Aucun maître n’est encore connu pour votre classe et votre faction.",
  es="Aún no se conoce ningún instructor para tu clase y facción.",
  pt="Ainda não há instrutor conhecido para sua classe e facção.",
  ru="Для вашего класса и фракции учитель пока не известен.",
  uses=["CLASS", "FACTION"])

T("TRAINER_SAVED",
  de="Lehrer gemerkt: %s", en="Trainer saved: %s", fr="Maître enregistré : %s",
  es="Instructor guardado: %s", pt="Instrutor salvo: %s", ru="Учитель сохранен: %s",
  note="%s = NPC name from the game. Mentor remembers visited trainers.")

T("TRAINER_UNVERIFIED",
  de="Ort laut Datenquellen, nicht aus dem Spiel", en="Location from data sources, not from the game",
  fr="Emplacement d’après les sources de données, pas relevé en jeu", es="Ubicación según fuentes de datos, no tomada del juego",
  pt="Local segundo fontes de dados, não registrado no jogo", ru="Место по данным источников, не из игры")

T("TRAINER_FIND_LEFT",
  de="Linksklick: nächsten Klassenlehrer auf der Karte markieren",
  en="Left-click: mark the nearest class trainer on the map",
  fr="Clic gauche : marquer le maître de classe le plus proche sur la carte",
  es="Clic izquierdo: marcar en el mapa el instructor de clase más cercano",
  pt="Clique esquerdo: marcar no mapa o instrutor de classe mais próximo",
  ru="Левый щелчок: отметить на карте ближайшего учителя класса",
  uses=["MINIMAP_TRACKING_TRAINER_CLASS", "MAP_PIN"])

T("TRAINER_FIND_RIGHT",
  de="Rechtsklick: nächsten Tierausbilder markieren",
  en="Right-click: mark the nearest pet trainer",
  fr="Clic droit : marquer le dresseur de familiers le plus proche",
  es="Clic derecho: marcar el instructor de mascotas más cercano",
  pt="Clique direito: marcar o instrutor de ajudantes mais próximo",
  ru="Правый щелчок: отметить ближайшего дрессировщика питомцев",
  check=["deDE", "frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="Pet trainer as in TRAINER_PET; read it off in the game there.")

T("TRAINER_FOUND",
  de="Nächster Lehrer: %s, %s, %d Meter entfernt.",
  en="Nearest trainer: %s, %s, %d yards away.",
  fr="Maître le plus proche : %s, %s, à %d mètres.",
  es="Instructor más cercano: %s, %s, a %d metros.",
  pt="Instrutor mais próximo: %s, %s, a %d metros.",
  ru="Ближайший учитель: %s, %s, в %d м.",
  note="%s = NPC name, %s = zone and coordinates, %d = distance. The client gives distances "
       "in yards (en) or metres (de, fr, es, pt, ru).")

T("TALENT_WORD_NEXT",
  de="Jetzt", en="Next", fr="Suivant", es="Siguiente", pt="Próximo", ru="Далее",
  note="Word above the talent the guide says is next. Keep it short.")

T("TALENT_TIP_NEXT",
  de="Laut Guide als Nächstes: Rang %d von %d.", en="Next by the guide: rank %d of %d.",
  fr="Suivant selon le guide : rang %d sur %d.", es="Siguiente según la guía: rango %d de %d.",
  pt="Próximo segundo o guia: grau %d de %d.", ru="Следующий по руководству: ранг %d из %d.",
  note="%d = rank being set now, %d = total ranks the guide plans.")

T("TALENT_TIP_CATCHUP",
  de="Laut Guide fällig seit Stufe %d: Rang %d von %d.", en="Due by the guide since level %d: rank %d of %d.",
  fr="À faire selon le guide depuis le niveau %d : rang %d sur %d.", es="Pendiente según la guía desde el nivel %d: rango %d de %d.",
  pt="Pendente segundo o guia desde o nível %d: grau %d de %d.", ru="По руководству положено с %d-го уровня: ранг %d из %d.")

T("TALENT_TIP_LATER",
  de="Laut Guide Rang %d ab Stufe %d (insgesamt %d).", en="By the guide, rank %d from level %d (%d in total).",
  fr="Selon le guide, rang %d à partir du niveau %d (%d au total).", es="Según la guía, rango %d desde el nivel %d (%d en total).",
  pt="Segundo o guia, grau %d a partir do nível %d (%d no total).", ru="По руководству ранг %d с %d-го уровня (всего %d).")

T("TALENT_TIP_DONE",
  de="Laut Guide fertig (%d Ränge).", en="Done by the guide (%d ranks).", fr="Terminé selon le guide (%d rangs).",
  es="Completo según la guía (%d rangos).", pt="Completo segundo o guia (%d graus).", ru="По руководству готово (рангов: %d).")

T("TALENT_TIP_NOT_IN_GUIDE",
  de="Kommt in deinem Guide nicht vor.", en="Not part of your guide.", fr="Ne fait pas partie de votre guide.",
  es="No forma parte de tu guía.", pt="Não faz parte do seu guia.", ru="Нет в вашем руководстве.")

T("ROUTE_FOUND",
  de="Nächster Lehrer: %s, %s.", en="Nearest trainer: %s, %s.", fr="Maître le plus proche : %s, %s.",
  es="Instructor más cercano: %s, %s.", pt="Instrutor mais próximo: %s, %s.", ru="Ближайший учитель: %s, %s.",
  note="%s = NPC name, %s = zone and coordinates. The directions (ROUTE_HEADER) follow.")

T("GOTO_TARGET",
  de="Ziel: %s, %s.", en="Destination: %s, %s.", fr="Destination : %s, %s.",
  es="Destino: %s, %s.", pt="Destino: %s, %s.", ru="Цель: %s, %s.",
  note="Quest giver or other place marked from the window. %s = name, %s = zone and coordinates.")

T("GOTO_TARGET_DIST",
  de="Ziel: %s, %s, %d Meter entfernt.", en="Destination: %s, %s, %d yards away.",
  fr="Destination : %s, %s, à %d mètres.", es="Destino: %s, %s, a %d metros.",
  pt="Destino: %s, %s, a %d metros.", ru="Цель: %s, %s, расстояние %d м.",
  note="Like GOTO_TARGET, with the straight-line distance (same wording as TRAINER_FOUND).")

T("ROUTE_HEADER",
  de="So kommst du hin (die Markierung zeigt immer auf den nächsten Schritt):",
  en="How to get there (the waypoint always points to the next step):",
  fr="Comment y aller (le repère indique toujours l’étape suivante) :",
  es="Cómo llegar (la marca siempre señala el siguiente paso):",
  pt="Como chegar (a marcação sempre aponta para o próximo passo):",
  ru="Как добраться (метка всегда указывает на следующий шаг):",
  uses=["MAP_PIN"])

T("ROUTE_BOAT",
  de="%s: Schiff nach %s nehmen.", en="%s: take the boat to %s.", fr="%s : prendre le bateau pour %s.",
  es="%s: tomar el barco a %s.", pt="%s: pegar o barco para %s.", ru="%s: сесть на корабль до %s.",
  note="%s = zone and coordinates of the dock, %s = destination zone (names from the game).")

T("ROUTE_ZEPPELIN",
  de="%s: Zeppelin nach %s nehmen.", en="%s: take the zeppelin to %s.", fr="%s : prendre le zeppelin pour %s.",
  es="%s: tomar el zepelín a %s.", pt="%s: pegar o zepelim para %s.", ru="%s: сесть на дирижабль до %s.",
  note="Like ROUTE_BOAT, departing from the zeppelin tower.")

T("ROUTE_SKYCUTTER",
  de="%s: mit dem Luftschiff nach %s fliegen.", en="%s: take the skycutter to %s.",
  fr="%s : prendre l’aéronef pour %s.", es="%s: tomar la aeronave a %s.", pt="%s: pegar a aeronave para %s.",
  ru="%s: лететь на воздушном судне до %s.",
  check=["deDE", "frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="Forever: Skycutter route Valanaar (Zephras) – Dalaran (Alterac Mountains). Read the name off in the game.")

T("ROUTE_TRAM",
  de="%s: Tiefenbahn nach %s nehmen.", en="%s: take the Deeprun Tram to %s.",
  fr="%s : prendre le tram des profondeurs pour %s.", es="%s: tomar el tranvía subterráneo a %s.",
  pt="%s: pegar o metrô subterrâneo para %s.", ru="%s: сесть на подземный поезд до %s.",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="Tram Stormwind – Ironforge. Read the name off in the game.")

T("ROUTE_PORTAL",
  de="%s: in den großen Baum gehen und das leuchtende Portal nach %s nehmen.",
  en="%s: go into the great tree and take the glowing portal to %s.",
  fr="%s : entrer dans le grand arbre et prendre le portail lumineux pour %s.",
  es="%s: entrar en el gran árbol y tomar el portal luminoso a %s.",
  pt="%s: entrar na grande árvore e pegar o portal brilhante para %s.",
  ru="%s: войти в большое дерево и шагнуть в сияющий портал в %s.",
  note="So far only the portal in Rut'theran to Darnassus.")

T("ROUTE_LAST",
  de="Zum Lehrer gehen: %s", en="Walk to the trainer: %s", fr="Rejoindre le maître : %s",
  es="Ir al instructor: %s", pt="Ir até o instrutor: %s", ru="Идти к учителю: %s",
  note="%s = NPC name.")

T("ROUTE_NEXT",
  de="Nächster Schritt: %s", en="Next step: %s", fr="Étape suivante : %s",
  es="Siguiente paso: %s", pt="Próximo passo: %s", ru="Следующий шаг: %s")

T("TRAINER_NONE_PET",
  de="Für deine Fraktion ist noch kein Tierausbilder bekannt.",
  en="No pet trainer is known yet for your faction.",
  fr="Aucun dresseur de familiers n’est encore connu pour votre faction.",
  es="Aún no se conoce ningún instructor de mascotas para tu facción.",
  pt="Ainda não há instrutor de ajudantes conhecido para sua facção.",
  ru="Для вашей фракции дрессировщик питомцев пока не известен.",
  uses=["FACTION"], check=["deDE", "frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="Pet trainer as in TRAINER_PET.")

T("TRAINER_PET_ONLY_HUNTER",
  de="Tierausbilder gibt es nur für Jäger.",
  en="Pet trainers are only for hunters.",
  fr="Les dresseurs de familiers ne servent qu’aux chasseurs.",
  es="Los instructores de mascotas son solo para cazadores.",
  pt="Instrutores de ajudantes são só para caçadores.",
  ru="Дрессировщики питомцев нужны только охотникам.",
  check=["deDE", "frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="Class name 'Jäger' (hunter) fixed here because this is about the class in general; pet trainer as in TRAINER_PET.")

T("TRAINER_ERR_COMBAT",
  de="Im Kampf kann Mentor Forever keine Lehrer suchen. Versuch es danach noch einmal.",
  en="Mentor Forever cannot look for trainers in combat. Try again afterwards.",
  fr="Mentor Forever ne peut pas chercher de maître en combat. Réessayez ensuite.",
  es="Mentor Forever no puede buscar instructores en combate. Inténtalo después.",
  pt="O Mentor Forever não pode procurar instrutores em combate. Tente de novo depois.",
  ru="Mentor Forever не может искать учителей в бою. Попробуйте позже.",
  uses=["COMBAT"])

T("TRAINER_ERR_DATA",
  de="Die Lehrerdaten fehlen. Ist das Addon „Mentor Forever – Daten“ installiert und aktiv?",
  en="The trainer data is missing. Is the addon \"Mentor Forever – Data\" installed and enabled?",
  fr="Les données des maîtres sont absentes. L’addon « Mentor Forever – Data » est-il installé et activé ?",
  es="Faltan los datos de instructores. ¿Está instalado y activado el addon «Mentor Forever – Data»?",
  esMX="Faltan los datos de instructores. ¿Está instalado y activado el accesorio «Mentor Forever – Data»?",
  pt="Os dados dos instrutores estão faltando. O addon \"Mentor Forever – Data\" está instalado e ativado?",
  ru="Нет данных об учителях. Модификация «Mentor Forever – Data» установлена и включена?",
  uses=["ADDON_LIST"], note="Title of the data module as in its TOC (German 'Daten', otherwise 'Data').")

T("TRAINER_LEARNED_COUNT",
  de="Erlernt: %d", en="Learned: %d", fr="Appris : %d", es="Aprendidos: %d",
  pt="Aprendidos: %d", ru="Изучено: %d",
  uses=["TRADE_SKILLS_LEARNED_TAB"])

T("TRAINER_NOT_ENOUGH_MONEY",
  de="Nicht genug Geld für alles Empfohlene. Es fehlen %s.",
  en="Not enough money for everything recommended. You need %s more.",
  fr="Pas assez d’argent pour tout ce qui est recommandé. Il vous manque %s.",
  es="No tienes suficiente dinero para todo lo recomendado. Te faltan %s.",
  pt="Dinheiro insuficiente para tudo o que é recomendado. Faltam %s.",
  ru="Не хватает денег на все рекомендуемое. Нужно еще %s.",
  uses=["ERR_NOT_ENOUGH_MONEY", "VIDEO_OPTIONS_RECOMMENDED"],
  note="%s = amount, formatted by the core with GetCoinTextureString.")

# trainer advisor in the trainer window (UI/TrainerAdvisor.lua)

T("TRAINER_LEVEL_SHORT",
  de="Stufe %d", en="level %d", fr="niv. %d", es="nivel %d", pt="nível %d", ru="ур. %d",
  uses=["UNIT_LEVEL_TEMPLATE"], note="After the status word in a row of the trainer window, e.g. 'Erlernen · Stufe 12'.")

T("TRAINER_TIP_LEARN",
  de="Laut Guide auf Stufe %d erlernen.", en="The guide says: learn at level %d.",
  fr="Selon le guide : à apprendre au niveau %d.", es="Según la guía: aprender en el nivel %d.",
  pt="Segundo o guia: aprender no nível %d.", ru="По руководству: изучить на %d-м уровне.",
  uses=["LEARN", "UNIT_LEVEL_TEMPLATE"], note="Tooltip of an ability in the trainer window.")

T("TRAINER_TIP_CATCHUP",
  de="Nachholen: Laut Guide schon auf Stufe %d.", en="Catch up: the guide has this at level %d.",
  fr="À rattraper : le guide le prévoit au niveau %d.", es="Pendiente: la guía lo pone en el nivel %d.",
  pt="Pendente: o guia indica no nível %d.", ru="Наверстать: по руководству уже на %d-м уровне.",
  uses=["UNIT_LEVEL_TEMPLATE"])

T("TRAINER_TIP_OPTIONAL",
  de="Optional ab Stufe %d, wenn Geld übrig ist.", en="Optional from level %d if you have money to spare.",
  fr="Facultatif à partir du niveau %d, s’il vous reste de l’argent.",
  es="Opcional desde el nivel %d, si te sobra dinero.", pt="Opcional a partir do nível %d, se sobrar dinheiro.",
  ru="Необязательно, с %d-го уровня, если есть лишние деньги.",
  uses=["OPTIONAL", "UNIT_LEVEL_TEMPLATE"])

T("TRAINER_TIP_SKIP",
  de="Der Guide lässt das aus.", en="The guide leaves this out.", fr="Le guide fait l’impasse dessus.",
  es="La guía lo deja de lado.", pt="O guia deixa isso de fora.", ru="Руководство это пропускает.",
  uses=["RENOWN_LEVEL_UP_SKIP_BUTTON"])

T("TRAINER_TIP_LEARNED",
  de="Schon erlernt.", en="Already learned.", fr="Déjà appris.", es="Ya aprendido.", pt="Já aprendido.",
  ru="Уже изучено.", uses=["TRADE_SKILLS_LEARNED_TAB"])

T("TRAINER_TIP_LOCKED",
  de="Noch gesperrt. Laut Guide: %s ab Stufe %d.", en="Not available yet. The guide says: %s from level %d.",
  fr="Pas encore disponible. Selon le guide : %s à partir du niveau %d.",
  es="Aún no disponible. Según la guía: %s desde el nivel %d.",
  pt="Ainda indisponível. Segundo o guia: %s a partir do nível %d.",
  ru="Пока недоступно. По руководству: %s с %d-го уровня.",
  uses=["UNAVAILABLE", "UNIT_LEVEL_TEMPLATE"], note="%s = status word (Learn, Optional), %d = level in the guide.")

T("TRAINER_LEARN_RECOMMENDED_HINT",
  de="Erlernt alles, was der Guide bis zu deiner Stufe empfiehlt, soweit Geld oder Ausbildungspunkte "
     "reichen. Optionales und Übersprungenes bleibt liegen.",
  en="Learns everything the guide recommends up to your level, as far as your money or training points "
     "allow. Optional and skipped entries are left out.",
  fr="Apprend tout ce que le guide recommande jusqu’à votre niveau, dans la limite de votre argent ou de "
     "vos points d’entraînement. Les éléments facultatifs ou à passer sont ignorés.",
  es="Aprende todo lo que la guía recomienda hasta tu nivel, hasta donde te alcancen el dinero o los "
     "puntos de entrenamiento. Lo opcional y lo que se omite se queda fuera.",
  pt="Aprende tudo o que o guia recomenda até o seu nível, até onde seu dinheiro ou seus pontos de "
     "treinamento permitirem. O que é opcional ou deve ser pulado fica de fora.",
  ru="Изучает все, что руководство рекомендует до вашего уровня, насколько хватает денег или очков "
     "обучения. Необязательное и пропускаемое остается.",
  uses=["LEARN", "VIDEO_OPTIONS_RECOMMENDED", "TRAINING_POINTS_LABEL"],
  note="Tooltip of the 'Learn recommended' button in the trainer window.")

T("TRAINER_COST", gs="COSTS_LABEL")

T("TRAINER_POINTS_AMOUNT", gs="TRAINING_POINTS_ABBREV",
  note="Cost at the pet trainer. %s = number of training points.")

T("TRAINER_NOT_ENOUGH_POINTS",
  de="Nicht genug Ausbildungspunkte für alles Empfohlene. Es fehlen %s.",
  en="Not enough training points for everything recommended. You need %s more.",
  fr="Pas assez de points d’entraînement pour tout ce qui est recommandé. Il vous en manque %s.",
  es="No tienes suficientes puntos de entrenamiento para todo lo recomendado. Te faltan %s.",
  pt="Pontos de treinamento insuficientes para tudo o que é recomendado. Faltam %s.",
  ru="Не хватает очков обучения на все рекомендуемое. Нужно еще %s.",
  uses=["SPELL_FAILED_TRAINING_POINTS", "TRAINING_POINTS_LABEL", "VIDEO_OPTIONS_RECOMMENDED"],
  note="Pet trainer. %s = missing points as a number. Spanish follows TRAINING_POINTS_LABEL "
       "('entrenamiento'); the esES client also says 'instrucción' in error messages.")

T("TRAINER_BUYING",
  de="Wird erlernt: %s", en="Learning: %s", fr="Apprentissage : %s", es="Aprendiendo: %s",
  pt="Aprendendo: %s", ru="Изучается: %s",
  uses=["LEARN"], note="Chat message after 'Learn recommended'. %s = spell names from the game.")


# ---------------------------------------------------------------------------
section("Macros")


T("MACRO_UPDATED",
  de="Makro aktualisiert: %s", en="Macro updated: %s", fr="Macro mise à jour : %s",
  es="Macro actualizada: %s", pt="Macro atualizada: %s", ru="Макрос обновлен: %s",
  uses=["MACRO"])



T("MACRO_SLOTS",
  de="Belegt: %d von %d Charakter-Makros", en="Used: %d of %d character macros",
  fr="Utilisées : %d sur %d macros du personnage", es="En uso: %d de %d macros del personaje",
  pt="Em uso: %d de %d macros do personagem", ru="Занято: %d из %d макросов персонажа",
  uses=["CHARACTER_SPECIFIC_MACROS", "MACROS"])



T("MACRO_REPLACES",
  de="ersetzt %s", en="replaces %s", fr="remplace %s", es="reemplaza a %s",
  pt="substitui %s", ru="заменяет %s",
  uses=["REPLACE"])

T("MACRO_REPLACES_MISSING",
  de="ersetzt %s (noch nicht angelegt)", en="replaces %s (not created yet)",
  fr="remplace %s (pas encore créée)", es="reemplaza a %s (aún no creada)",
  pt="substitui %s (ainda não criada)", ru="заменяет %s (еще не создан)",
  uses=["REPLACE"])

# ---------------------------------------------------------------------------
section("Import")

T("IMPORT_TITLE",
  de="Guide importieren", en="Import guide", fr="Importer un guide", es="Importar guía",
  pt="Importar guia", ru="Импорт руководства",
  uses=["HUD_EDIT_MODE_IMPORT_LAYOUT"])


T("IMPORT_CHECK",
  de="Prüfen", en="Check", fr="Vérifier", es="Comprobar", pt="Verificar", ru="Проверить")





















T("IMPORT_DELETE_CONFIRM",
  de="Guide %s wirklich löschen? Dein Fortschritt dazu geht verloren.",
  en="Really delete the guide %s? Your progress for it will be lost.",
  fr="Supprimer vraiment le guide %s ? Votre progression associée sera perdue.",
  es="¿Seguro que quieres eliminar la guía %s? Se perderá tu progreso en ella.",
  pt="Excluir mesmo o guia %s? Seu progresso nele será perdido.",
  ru="Удалить руководство %s? Прогресс по нему будет потерян.",
  uses=["DELETE"])

# ---------------------------------------------------------------------------
section("Guide list")

T("GUIDES_AUTO_SELECTED",
  de="automatisch gewählt für %s", en="chosen automatically for %s",
  fr="choisi automatiquement pour %s", es="elegida automáticamente para %s",
  pt="escolhido automaticamente para %s", ru="выбрано автоматически для: %s",
  note="%s = character name or class from the game.")




T("GUIDE_BY",
  de="von %s", en="by %s", fr="par %s", es="por %s", pt="por %s", ru="автор: %s")

T("GUIDE_UPDATED",
  de="Stand: %s", en="Updated: %s", fr="Mis à jour : %s", es="Actualizada: %s",
  pt="Atualizado em: %s", ru="Обновлено: %s")

# ---------------------------------------------------------------------------
section("Options")

T("SETTINGS_LANGUAGE", gs="LANGUAGE")

T("SETTINGS_LANGUAGE_AUTO",
  de="Automatisch (Spielsprache)", en="Automatic (game language)",
  fr="Automatique (langue du jeu)", es="Automático (idioma del juego)",
  pt="Automático (idioma do jogo)", ru="Автоматически (язык игры)",
  uses=["LANGUAGE"])

T("SETTINGS_LANGUAGE_NOTE",
  de="Namen von Zaubern, Talenten und Gegenständen erscheinen immer in der Sprache deines Spiels.",
  en="Names of spells, talents and items always appear in your game's language.",
  fr="Les noms des sorts, talents et objets s’affichent toujours dans la langue de votre jeu.",
  es="Los nombres de hechizos, talentos y objetos aparecen siempre en el idioma de tu juego.",
  pt="Os nomes de feitiços, talentos e itens aparecem sempre no idioma do seu jogo.",
  ru="Названия заклинаний, талантов и предметов всегда отображаются на языке вашей игры.",
  uses=["SPELLS", "TALENTS"])

T("SETTINGS_MINIMAP",
  de="Knopf an der Minikarte anzeigen", en="Show minimap button",
  fr="Afficher le bouton de la minicarte", es="Mostrar botón en el minimapa",
  pt="Mostrar botão no minimapa", ru="Показывать кнопку у мини-карты",
  uses=["MINIMAP_LABEL", "SHOW"])

T("SETTINGS_LEVEL_CARD",
  de="Stufen-Karte beim Aufstieg zeigen", en="Show level card on level up",
  fr="Afficher la carte de niveau lors d’une montée de niveau",
  es="Mostrar la tarjeta de nivel al subir de nivel",
  pt="Mostrar o cartão de nível ao passar de nível",
  ru="Показывать карточку уровня при повышении уровня",
  uses=["PLAYER_LEVEL_UP", "SHOW"])

T("SETTINGS_TALENT_HIGHLIGHT",
  de="Nächsten Talentpunkt im Talentfenster hervorheben",
  en="Highlight the next talent point in the talent window",
  fr="Mettre en évidence le prochain point de talent dans la fenêtre des talents",
  es="Resaltar el siguiente punto de talento en la ventana de talentos",
  pt="Destacar o próximo ponto de talento na janela de talentos",
  ru="Подсвечивать следующее очко таланта в окне талантов",
  uses=["BONUS_TALENTS"])

T("SETTINGS_TRAINER_COLORS",
  de="Lehrerfenster nach dem Guide einfärben", en="Color the trainer window by the guide",
  fr="Colorer la fenêtre du maître selon le guide",
  es="Colorear la ventana del instructor según la guía",
  pt="Colorir a janela do instrutor conforme o guia",
  ru="Окрашивать окно учителя по руководству",
  uses=["TUTORIAL_TITLE14"])

T("SETTINGS_TALENT_COLORS",
  de="Talentfenster nach dem Guide markieren", en="Mark the talent window by the guide",
  fr="Marquer la fenêtre des talents selon le guide",
  es="Marcar la ventana de talentos según la guía",
  pt="Marcar a janela de talentos conforme o guia",
  ru="Отмечать окно талантов по руководству",
  uses=["TALENTS"])

T("SETTINGS_TOMTOM",
  de="TomTom für Wegpunkte nutzen, wenn installiert", en="Use TomTom for waypoints if installed",
  fr="Utiliser TomTom pour les points de passage s’il est installé",
  es="Usar TomTom para los puntos de ruta si está instalado",
  pt="Usar o TomTom para pontos de referência, se instalado",
  ru="Использовать TomTom для путевых точек, если он установлен",
  note="TomTom is an addon name and is not translated.")

T("SETTINGS_MAP_TAMING",
  de="Zähm-Orte auf der Weltkarte zeigen (Jäger)", en="Show taming spots on the map (Hunter)",
  fr="Afficher les lieux de domptage sur la carte (Chasseur)",
  es="Mostrar lugares para domesticar en el mapa (Cazador)",
  pt="Mostrar locais para domar no mapa (Caçador)",
  ru="Показывать места приручения на карте (Охотник)",
  uses=["WORLD_MAP", "NOT_TAMEABLE"],
  note="Class name in parentheses as in the client (LOCALIZED_CLASS_NAMES_MALE.HUNTER).")









# ---------------------------------------------------------------------------
section("Map and taming spots")

T("MAP_PIN_TAMEABLE",
  de="Zähmbar: %s", en="Tameable: %s", fr="Domptable : %s", es="Domesticable: %s",
  pt="Domesticável: %s", ru="Можно приручить: %s",
  uses=["NOT_TAMEABLE", "PET_SPELLS_TEMPLATE"],
  note="%s = creature name from the data. Verb as in the client (zähmen, domestiquer, domesticar, приручить).")

T("MAP_PIN_ABILITIES", gs="PET_SPELLS_TEMPLATE",
  note="Contains a game colour code; %s = abilities with rank from the game.")

T("MAP_PIN_LEVEL",
  de="Stufe %s", en="Level %s", fr="Niveau %s", es="Nivel %s", pt="Nível %s", ru="Уровень %s",
  uses=["UNIT_LEVEL_TEMPLATE"],
  note="%s = level or level range, e.g. 12–13. Term as in UNIT_LEVEL_TEMPLATE, but with %s for ranges.")

T("MAP_PIN_TOO_HIGH",
  de="Zähmbar ab Stufe %d", en="Can be tamed from level %d", fr="Domptable à partir du niveau %d",
  es="Domesticable a partir del nivel %d", pt="Domesticável a partir do nível %d",
  ru="Можно приручить с %d-го уровня",
  uses=["NOT_TAMEABLE", "UNIT_LEVEL_TEMPLATE"],
  note="Hunters can only tame beasts up to their own level.")

T("MAP_PIN_WAYPOINT_FAILED",
  de="Das Ziel ließ sich nicht setzen.", en="The waypoint could not be set.",
  fr="Impossible de définir la destination.", es="No se pudo marcar el destino.",
  pt="Não foi possível marcar o destino.", ru="Не удалось отметить цель.",
  uses=["MAP_PIN"])

T("MAP_PIN_TRAINER",
  de="Lehrer: %s", en="Trainer: %s", fr="Maître : %s", es="Instructor: %s",
  pt="Instrutor: %s", ru="Учитель: %s", uses=["TUTORIAL_TITLE14"])

T("MAP_FILTER_TAMING",
  de="Zähm-Orte", en="Taming spots", fr="Lieux de domptage", es="Lugares para domesticar",
  pt="Locais para domar", ru="Места приручения",
  uses=["TAMEABLE"], note="Entry in the world map filter menu (magnifier top right), under the heading Mentor Forever.")

T("MAP_PIN_CLICK",
  de="Klicken setzt das Ziel", en="Click to set as waypoint",
  fr="Cliquez pour en faire votre destination", es="Haz clic para marcarlo como destino",
  pt="Clique para definir como destino", ru="Щелкните, чтобы отметить как цель")

T("MAP_PIN_FAILED",
  de="Auf dieser Karte lässt sich keine Kartenmarkierung setzen.",
  en="A map pin cannot be placed on this map.",
  fr="Impossible de placer un repère cartographique sur cette carte.",
  es="No se puede poner una marca de mapa en este mapa.",
  esMX="No se puede colocar un marcador de mapa en este mapa.",
  pt="Não é possível colocar um marcador de mapa neste mapa.",
  ru="На этой карте нельзя поставить точку.",
  uses=["MAP_PIN"])

# ---------------------------------------------------------------------------
section("Taming: special beasts (window tab, hunters only)")

T("WINDOW_TAB_TAMING",
  de="Zähmen", en="Taming", fr="Domptage", es="Doma", pt="Domar", ru="Приручение",
  uses=["TAMEABLE"],
  note="Tab name, keep it short (about 80 pixels). Verb as in the client: zähmen, tame, dompter, domar, приручить.")

T("TAMING_INTRO",
  de="Besondere Tiere zum Zähmen: seltene Tiere, ungewöhnliches Aussehen und besondere Fähigkeiten. Fahre mit der Maus über ein Tier, um es in 3D zu sehen. „Ziel setzen“ markiert den nächsten Ort.",
  en="Special beasts to tame: rare beasts, unusual looks and special abilities. Hover over a beast to see it in 3D. “Set waypoint” marks the nearest spot.",
  fr="Bêtes particulières à dompter : bêtes rares, apparences inhabituelles et capacités particulières. Survolez une bête pour la voir en 3D. « Destination » marque l’endroit le plus proche.",
  es="Bestias especiales para domar: bestias poco comunes, aspectos poco habituales y habilidades especiales. Pasa el ratón por encima de una bestia para verla en 3D. «Marcar destino» marca el lugar más cercano.",
  pt="Feras especiais para domar: feras raras, aparências incomuns e habilidades especiais. Passe o mouse sobre uma fera para vê-la em 3D. “Marcar destino” marca o local mais próximo.",
  ru="Особые звери для приручения: редкие звери, необычный облик и особые способности. Наведите курсор на зверя, чтобы увидеть его в 3D. «Отметить цель» отмечает ближайшее место.",
  uses=["TAMEABLE", "MAP_LEGEND_RARE", "ABILITIES"],
  note="Names the button BTN_WAYPOINT by its text; change both together.")

T("TAMING_VIEW_LEARN",
  de="Fähigkeiten lernen", en="Learn abilities", fr="Apprendre des techniques", es="Aprender habilidades",
  pt="Aprender habilidades", ru="Изучить способности",
  uses=["ABILITIES", "PET_SPELLS_TEMPLATE"],
  note="View and toggle button in the Taming tab (button about 130 pixels). fr: Technique as for pet spells in the client (PET_PREFIX).")

T("TAMING_VIEW_SPECIAL",
  de="Besondere Tiere", en="Special beasts", fr="Bêtes particulières", es="Bestias especiales",
  pt="Feras especiais", ru="Особые звери",
  note="View and toggle button in the Taming tab (button about 130 pixels).")

T("TAMING_LEARN_INTRO",
  de="Höhere Ränge vieler Begleiter-Fähigkeiten gibt es durch Zähmen. Hier steht je Fähigkeit der beste Rang für deine Stufe und der nächste, jeweils mit einem Tier, das ihn beibringt. Fahre mit der Maus darüber, um das Tier in 3D zu sehen; „Ziel setzen“ markiert seinen Ort.",
  en="Higher ranks of many pet abilities come from taming. For each ability you see the best rank for your level and the next one, each with a beast that teaches it. Hover to see the beast in 3D; “Set waypoint” marks where it lives.",
  fr="Les rangs supérieurs de nombreuses techniques de familier s’obtiennent en domptant. Pour chaque technique, vous voyez le meilleur rang pour votre niveau et le suivant, chacun avec une bête qui l’enseigne. Survolez pour voir la bête en 3D ; « Destination » marque l’endroit où elle vit.",
  es="Los rangos superiores de muchas habilidades de mascota se consiguen domando. Para cada habilidad ves el mejor rango para tu nivel y el siguiente, cada uno con una bestia que lo enseña. Pasa el ratón por encima para ver la bestia en 3D; «Marcar destino» marca dónde vive.",
  pt="Os ranques mais altos de muitas habilidades de ajudante vêm da doma. Para cada habilidade você vê o melhor ranque para o seu nível e o próximo, cada um com uma fera que o ensina. Passe o mouse por cima para ver a fera em 3D; “Marcar destino” marca onde ela vive.",
  ru="Высокие ранги многих способностей питомца можно получить, приручив зверя. Для каждой способности указан лучший ранг для вашего уровня и следующий, у каждого есть зверь, который ему учит. Наведите курсор, чтобы увидеть зверя в 3D; «Отметить цель» отмечает, где он живет.",
  uses=["PET_SPELLS_TEMPLATE", "TAMEABLE"],
  note="Names BTN_WAYPOINT by its text; change both together. Says nothing about how the hand-off works in the game (not verified for Forever).")

T("PET_LEARN_NOW",
  de="Bester Rang für deine Stufe", en="Best rank for your level", fr="Meilleur rang pour votre niveau",
  es="Mejor rango para tu nivel", pt="Melhor ranque para o seu nível", ru="Лучший ранг для вашего уровня",
  uses=["UNIT_LEVEL_TEMPLATE"])

T("PET_LEARN_NEXT",
  de="Nächster Rang", en="Next rank", fr="Rang suivant", es="Siguiente rango", pt="Próximo ranque",
  ru="Следующий ранг", uses=["NEXT"])

T("PET_RANK_FROM_LEVEL",
  de="Ab Stufe %d", en="From level %d", fr="À partir du niveau %d", es="A partir del nivel %d",
  pt="A partir do nível %d", ru="С %d-го уровня",
  uses=["UNIT_LEVEL_TEMPLATE"], note="%d = level from which the rank can be learned according to the game data.")

T("PET_BEST_TAMER",
  de="Empfohlenes Tier: %s, %s", en="Suggested beast: %s, %s", fr="Bête conseillée : %s, %s",
  es="Bestia recomendada: %s, %s", pt="Fera recomendada: %s, %s", ru="Рекомендуемый зверь: %s, %s",
  note="1st %s = beast name from the game, 2nd %s = zone and coordinates. Picked: tameable, near, lowest level.")

T("TAMING_NOW",
  de="Jetzt zähmbar", en="Tameable now", fr="Domptable maintenant", es="Domable ahora",
  esMX="Domable ahora", pt="Domável agora", ru="Можно приручить сейчас",
  uses=["TAMEABLE"])

T("TAMING_LATER",
  de="Ab höherer Stufe", en="At a higher level", fr="À un niveau supérieur", es="A un nivel superior",
  pt="Em um nível mais alto", ru="На более высоком уровне",
  uses=["PETTAME_TOOHIGHLEVEL"])

T("TAMING_TAG_RARE", gs="MAP_LEGEND_RARE")
T("TAMING_TAG_RAREELITE", gs="MAP_LEGEND_RAREELITE")
T("TAMING_TAG_ELITE", gs="ELITE")
T("TAMING_TAG_EXOTIC", gs="TAMEABLE_EXOTIC")

T("TAMING_TAG_LOOK",
  de="Besonderes Aussehen", en="Unusual look", fr="Apparence inhabituelle", es="Aspecto poco habitual",
  pt="Aparência incomum", ru="Необычный облик",
  note="Beast with a rare colour or rare model.")

T("TAMING_TAG_ABILITY",
  de="Besondere Fähigkeit", en="Special ability", fr="Capacité particulière", es="Habilidad especial",
  pt="Habilidade especial", ru="Особая способность",
  uses=["ABILITIES", "SPECIAL"],
  note="Beast with a combat peculiarity or an ability rank that hardly any other beast teaches.")

T("TAMING_TAG_NEW",
  de="Neu in Forever", en="New in Forever", fr="Nouveau dans Forever", es="Nuevo en Forever",
  pt="Novo no Forever", ru="Новое в Forever",
  uses=["NEW"], note="Forever = name of the game, do not translate.")

T("TAMING_EMPTY",
  de="Für deine Fraktion sind noch keine besonderen Tiere eingetragen.",
  en="No special beasts are listed for your faction yet.",
  fr="Aucune bête particulière n’est encore répertoriée pour votre faction.",
  es="Todavía no hay bestias especiales registradas para tu facción.",
  pt="Ainda não há feras especiais registradas para sua facção.",
  ru="Для вашей фракции особые звери пока не указаны.",
  uses=["FACTION"])

T("TAMING_ERR_COMBAT",
  de="Im Kampf kann Mentor Forever die Zähm-Daten nicht laden. Öffne den Reiter danach noch einmal.",
  en="Mentor Forever cannot load the taming data in combat. Open the tab again afterwards.",
  fr="Mentor Forever ne peut pas charger les données de domptage en combat. Rouvrez l’onglet ensuite.",
  es="Mentor Forever no puede cargar los datos de doma en combate. Vuelve a abrir la pestaña después.",
  pt="O Mentor Forever não consegue carregar os dados de doma em combate. Abra a aba de novo depois.",
  ru="Mentor Forever не может загрузить данные о приручении в бою. Откройте вкладку позже.")

T("TAMING_PREVIEW_WAIT",
  de="Das 3D-Modell erscheint, sobald das Spiel das Tier kennt.",
  en="The 3D model appears as soon as the game knows this beast.",
  fr="Le modèle 3D apparaît dès que le jeu connaît cette bête.",
  es="El modelo 3D aparece en cuanto el juego conoce a esta bestia.",
  pt="O modelo 3D aparece assim que o jogo conhecer esta fera.",
  ru="3D-модель появится, как только игра узнает этого зверя.",
  uses=["MODEL"])

T("BTN_WAYPOINT",
  de="Ziel setzen", en="Set waypoint", fr="Destination", es="Marcar destino", pt="Marcar destino",
  ru="Отметить цель",
  uses=["MAP_PIN"], note="Button, at most about 96 pixels wide.")


T("TAMING_TAB_OFF",
  de="Der Reiter „Zähmen“ ist in den Optionen von Mentor Forever ausgeschaltet.",
  en="The “Taming” tab is turned off in the Mentor Forever options.",
  fr="L’onglet « Domptage » est désactivé dans les options de Mentor Forever.",
  es="La pestaña «Doma» está desactivada en las opciones de Mentor Forever.",
  pt="A aba “Domar” está desativada nas opções do Mentor Forever.",
  ru="Вкладка «Приручение» отключена в настройках Mentor Forever.",
  note="Names WINDOW_TAB_TAMING by its text.")

T("SETTINGS_TAMING_TAB",
  de="Reiter „Zähmen“ mit besonderen Tieren im Fenster (Jäger)",
  en="“Taming” tab with special beasts in the window (Hunter)",
  fr="Onglet « Domptage » avec des bêtes particulières dans la fenêtre (Chasseur)",
  es="Pestaña «Doma» con bestias especiales en la ventana (Cazador)",
  pt="Aba “Domar” com feras especiais na janela (Caçador)",
  ru="Вкладка «Приручение» с особыми зверями в окне (Охотник)",
  note="Class name in parentheses as in the client (LOCALIZED_CLASS_NAMES_MALE.HUNTER).")

# ---------------------------------------------------------------------------
section("Hunter module: tools 1.6.0 (pets tab, food, ammunition, stable masters)")

T("WINDOW_TAB_PETS", gs="PETS",
  note="Tab name, verbatim from the client (PETS).")

T("PETS_INTRO",
  de="Dein Begleiter und deine Tiere im Stall: Zufriedenheit, Futter und welche Fähigkeiten aus deinem Guide jedem Tier noch fehlen. Dazu Munition, Köcher und Stallmeister.",
  en="Your pet and the pets in your stable: happiness, food and which abilities from your guide each pet still lacks. Also ammunition, quiver and stable masters.",
  fr="Votre familier et ceux de votre écurie : humeur, nourriture et les techniques de votre guide qui manquent encore à chacun. Ainsi que munitions, carquois et maîtres des écuries.",
  es="Tu mascota y las mascotas de tu establo: felicidad, comida y qué habilidades de tu guía le faltan aún a cada una. Además, munición, carcaj y maestros de establos.",
  pt="Seu ajudante e os ajudantes no estábulo: felicidade, comida e quais habilidades do seu guia ainda faltam a cada um. Também munição, aljava e mestres de estábulo.",
  ru="Ваш питомец и питомцы в стойле: настроение, корм и какие способности из вашего руководства каждому еще не хватает. А также боеприпасы, колчан и хозяева стойл.",
  uses=["PETS", "STABLED_PETS", "AMMOSLOT", "INVTYPE_QUIVER", "MINIMAP_TRACKING_STABLEMASTER"],
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("PETS_SUMMONED", gs="STABLE_SUMMONED_PET_LABEL",
  note="Header, verbatim from the client.")

T("PETS_NO_PET",
  de="Kein Begleiter gerufen. Ruf deinen Begleiter, dann zeigt Mentor Zufriedenheit, Futter und Fähigkeiten.",
  en="No pet summoned. Call your pet and Mentor shows its happiness, food and abilities.",
  fr="Aucun familier invoqué. Appelez votre familier et Mentor affiche son humeur, sa nourriture et ses techniques.",
  es="No hay mascota invocada. Llama a tu mascota y Mentor mostrará su felicidad, su comida y sus habilidades.",
  pt="Nenhum ajudante invocado. Chame seu ajudante e o Mentor mostra felicidade, comida e habilidades.",
  ru="Питомец не призван. Призовите питомца, и Mentor покажет его настроение, корм и способности.",
  uses=["PET"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("PETS_LEVEL", gs="UNIT_LEVEL_TEMPLATE",
  note="Level of a pet, verbatim from the client.")

T("PETS_DAMAGE",
  de="%d %% Schaden", en="%d%% damage", fr="%d %% de dégâts", es="%d %% de daño", pt="%d%% de dano",
  ru="%d%% урона",
  uses=["PET_DAMAGE_PERCENTAGE"],
  note="Short form of PET_DAMAGE_PERCENTAGE: the pet deals this share of its normal damage.")

T("PETS_HAPPINESS_1", gs="PET_HAPPINESS1")
T("PETS_HAPPINESS_2", gs="PET_HAPPINESS2")
T("PETS_HAPPINESS_3", gs="PET_HAPPINESS3")

T("PETS_DIET",
  de="Frisst: %s", en="Eats: %s", fr="Mange : %s", es="Come: %s", pt="Come: %s", ru="Ест: %s",
  uses=["PET_DIET_TEMPLATE"],
  note="%s = food types from the game (C_PetInfo.GetPetFoodTypes), e.g. Fleisch, Fisch.")

T("PETS_DIET_UNKNOWN", gs="UNKNOWN")

T("PETS_KNOWS",
  de="Kann: %s", en="Knows: %s", fr="Connaît : %s", es="Sabe: %s", pt="Sabe: %s", ru="Знает: %s",
  note="%s = pet abilities with rank from the game.")

T("PETS_MISSING",
  de="Fehlt laut Guide: %s", en="Missing by the guide: %s", fr="Manque selon le guide : %s",
  es="Falta según la guía: %s", pt="Falta segundo o guia: %s", ru="Не хватает по руководству: %s",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="%s = pet abilities the guide lists for the pet's level that it does not know.")

T("PETS_ALL_KNOWN",
  de="Kennt alle Fähigkeiten, die der Guide für seine Stufe nennt.",
  en="Knows every ability the guide lists for its level.",
  fr="Connaît toutes les techniques que le guide indique pour son niveau.",
  es="Conoce todas las habilidades que la guía indica para su nivel.",
  pt="Conhece todas as habilidades que o guia indica para o nível dele.",
  ru="Знает все способности, которые руководство указывает для его уровня.",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("PETS_FOOD_IN_BAGS",
  de="Passendes Futter in deinen Taschen", en="Suitable food in your bags",
  fr="Nourriture adaptée dans vos sacs", es="Comida adecuada en tus bolsas", pt="Comida adequada nas suas bolsas",
  ru="Подходящий корм в ваших сумках",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("PETS_FEED_HINT",
  de="Füttern mit dem Zauber „%s“. Was dein Begleiter frisst, entscheidet das Spiel.",
  en="Feed with the spell “%s”. The game decides what your pet eats.",
  fr="Nourrissez-le avec le sort « %s ». C’est le jeu qui décide ce que mange votre familier.",
  es="Aliméntala con el hechizo «%s». El juego decide qué come tu mascota.",
  pt="Alimente com o feitiço “%s”. O jogo decide o que seu ajudante come.",
  ru="Кормите заклинанием «%s». Что ест питомец, определяет игра.",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="%s = name of Feed Pet from the game (spell 6991).")

T("PETS_NO_FOOD",
  de="Kein passendes Futter dabei. Dein Begleiter frisst: %s",
  en="No suitable food with you. Your pet eats: %s",
  fr="Aucune nourriture adaptée sur vous. Votre familier mange : %s",
  es="No llevas comida adecuada. Tu mascota come: %s",
  pt="Nenhuma comida adequada com você. Seu ajudante come: %s",
  ru="Подходящего корма при себе нет. Ваш питомец ест: %s",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("PETS_STABLED", gs="STABLED_PETS",
  note="Header, verbatim from the client.")

T("PETS_STABLE_UNKNOWN",
  de="Besuche einen Stallmeister. Mentor merkt sich dann deine Tiere im Stall und zeigt hier, was ihnen fehlt.",
  en="Visit a stable master. Mentor then remembers the pets in your stable and shows here what they lack.",
  fr="Rendez visite à un maître des écuries. Mentor retient alors les familiers de votre écurie et montre ici ce qui leur manque.",
  es="Visita a un maestro de establos. Mentor recordará las mascotas de tu establo y mostrará aquí lo que les falta.",
  pt="Visite um mestre de estábulo. O Mentor guarda os ajudantes do seu estábulo e mostra aqui o que falta a eles.",
  ru="Посетите хозяина стойл. Mentor запомнит питомцев в стойле и покажет здесь, чего им не хватает.",
  uses=["MINIMAP_TRACKING_STABLEMASTER"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("PETS_STABLE_EMPTY",
  de="Bei deinem letzten Stallbesuch war kein weiteres Tier im Stall.",
  en="At your last stable visit there was no other pet in the stable.",
  fr="Lors de votre dernière visite, il n’y avait aucun autre familier à l’écurie.",
  es="En tu última visita no había ninguna otra mascota en el establo.",
  pt="Na sua última visita não havia outro ajudante no estábulo.",
  ru="При последнем посещении в стойле не было других питомцев.",
  uses=["STABLES"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("PETS_STABLE_SEEN",
  de="Stand: Stallbesuch am %s", en="As of your stable visit on %s", fr="Selon votre visite à l’écurie du %s",
  es="Según tu visita al establo del %s", pt="Conforme sua visita ao estábulo em %s",
  ru="По данным посещения стойл %s",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="%s = date of the last stable visit.")

T("PETS_REMIND_FOOD",
  de="Dein Begleiter ist nicht mehr glücklich (%s). Füttere ihn mit „%s“. Passendes Futter dabei: %s",
  en="Your pet is no longer happy (%s). Feed it with “%s”. Suitable food with you: %s",
  fr="Votre familier n’est plus heureux (%s). Nourrissez-le avec « %s ». Nourriture adaptée sur vous : %s",
  es="Tu mascota ya no está feliz (%s). Aliméntala con «%s». Comida adecuada que llevas: %s",
  pt="Seu ajudante não está mais feliz (%s). Alimente-o com “%s”. Comida adequada com você: %s",
  ru="Ваш питомец больше не счастлив (%s). Покормите его заклинанием «%s». Подходящий корм при себе: %s",
  uses=["PET_HAPPINESS3"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="%s = happiness (PET_HAPPINESS1/2), %s = Feed Pet from the game, %s = food in the bags.")

T("PETS_REMIND_NO_FOOD",
  de="Dein Begleiter ist nicht mehr glücklich (%s), und du hast kein passendes Futter dabei. Er frisst: %s",
  en="Your pet is no longer happy (%s) and you have no suitable food with you. It eats: %s",
  fr="Votre familier n’est plus heureux (%s) et vous n’avez aucune nourriture adaptée. Il mange : %s",
  es="Tu mascota ya no está feliz (%s) y no llevas comida adecuada. Come: %s",
  pt="Seu ajudante não está mais feliz (%s) e você não tem comida adequada. Ele come: %s",
  ru="Ваш питомец больше не счастлив (%s), а подходящего корма при себе нет. Он ест: %s",
  uses=["PET_HAPPINESS3"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("AMMO_HEADER",
  de="Munition und Köcher", en="Ammo and quiver", fr="Munitions et carquois", es="Munición y carcaj",
  pt="Munição e aljava", ru="Боеприпасы и колчан",
  uses=["AMMOSLOT", "INVTYPE_QUIVER"])

T("AMMO_TITLE", gs="AMMOSLOT")
T("AMMO_BAG_TITLE", gs="INVTYPE_QUIVER")

T("AMMO_NO_WEAPON",
  de="Deine Fernkampfwaffe braucht keine Munition, oder du hast keine angelegt.",
  en="Your ranged weapon needs no ammo, or you have none equipped.",
  fr="Votre arme à distance n’a pas besoin de munitions, ou vous n’en avez pas équipé.",
  es="Tu arma a distancia no necesita munición, o no llevas ninguna equipada.",
  pt="Sua arma de longo alcance não precisa de munição, ou você não tem nenhuma equipada.",
  ru="Вашему оружию дальнего боя не нужны боеприпасы, или оно не надето.",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("AMMO_SUPPLY",
  de="Vorrat: %d", en="Supply: %d", fr="Réserve : %d", es="Reserva: %d", pt="Estoque: %d", ru="Запас: %d",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("AMMO_SUPPLY_STACK",
  de="Vorrat: %d (ein Stapel: %d)", en="Supply: %d (one stack: %d)", fr="Réserve : %d (une pile : %d)",
  es="Reserva: %d (una pila: %d)", pt="Estoque: %d (uma pilha: %d)", ru="Запас: %d (одна пачка: %d)",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("AMMO_NONE_EQUIPPED",
  de="Keine Munition angelegt.", en="No ammo equipped.", fr="Aucune munition équipée.",
  es="No llevas munición equipada.", pt="Nenhuma munição equipada.", ru="Боеприпасы не надеты.",
  uses=["AMMOSLOT"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("AMMO_BETTER_NOW",
  de="Beim Händler gibt es für deine Stufe: %s (ab Stufe %d).",
  en="Merchants sell for your level: %s (from level %d).",
  fr="Les marchands vendent pour votre niveau : %s (dès le niveau %d).",
  es="Los mercaderes venden para tu nivel: %s (desde el nivel %d).",
  pt="Os mercadores vendem para o seu nível: %s (a partir do nível %d).",
  ru="Торговцы продают для вашего уровня: %s (с %d-го уровня).",
  uses=["MERCHANT"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="%s = item name from the game, %d = required level. Facts from the client data, no advice.")

T("AMMO_NEXT",
  de="Ab Stufe %d beim Händler: %s", en="From level %d at merchants: %s", fr="Dès le niveau %d chez les marchands : %s",
  es="Desde el nivel %d en los mercaderes: %s", pt="A partir do nível %d nos mercadores: %s",
  ru="С %d-го уровня у торговцев: %s",
  uses=["MERCHANT"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("AMMO_BAG_SLOTS",
  de="%d Plätze", en="%d slots", fr="%d emplacements", es="%d casillas", pt="%d espaços", ru="Ячеек: %d",
  uses=["CONTAINER_SLOTS"])

T("AMMO_NO_BAG",
  de="Kein Köcher und kein Munitionsbeutel angelegt.", en="No quiver or ammo pouch equipped.",
  fr="Aucun carquois ni giberne équipé.", es="No llevas carcaj ni bolsa de munición.",
  pt="Nenhuma aljava ou bolsa de munição equipada.", ru="Колчан или подсумок не надет.",
  uses=["INVTYPE_QUIVER"], check=["deDE", "frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="Ammo pouch: the client item subclass name (Munitionsbeutel, Ammo Pouch …) still to check.")

T("AMMO_BAG_BETTER_NOW",
  de="Beim Händler für deine Stufe: %s, %d Plätze (ab Stufe %d)",
  en="At merchants for your level: %s, %d slots (from level %d)",
  fr="Chez les marchands pour votre niveau : %s, %d emplacements (dès le niveau %d)",
  es="En los mercaderes para tu nivel: %s, %d casillas (desde el nivel %d)",
  pt="Nos mercadores para o seu nível: %s, %d espaços (a partir do nível %d)",
  ru="У торговцев для вашего уровня: %s, ячеек: %d (с %d-го уровня)",
  uses=["MERCHANT"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("AMMO_BAG_LATER",
  de="Später beim Händler: %s, %d Plätze, ab Stufe %d",
  en="Later at merchants: %s, %d slots, from level %d",
  fr="Plus tard chez les marchands : %s, %d emplacements, dès le niveau %d",
  es="Más adelante en los mercaderes: %s, %d casillas, desde el nivel %d",
  pt="Mais tarde nos mercadores: %s, %d espaços, a partir do nível %d",
  ru="Позже у торговцев: %s, ячеек: %d, с %d-го уровня",
  uses=["MERCHANT"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("AMMO_BAG_CHECK",
  de="Händler laut Classic-Quellen", en="Merchant per Classic sources",
  fr="Marchand d’après les sources Classic", es="Mercader según fuentes de Classic",
  pt="Mercador segundo fontes do Classic", ru="Торговец по данным Classic",
  uses=["MERCHANT"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="Quiver or pouch whose merchant only one source names (or none, only crafting).")

T("AMMO_LOW",
  de="Munition wird knapp: noch %d. Nachschub gibt es beim Händler.",
  en="Ammo is running low: %d left. Merchants sell more.",
  fr="Les munitions s’épuisent : il en reste %d. Les marchands en vendent.",
  es="Te queda poca munición: %d. Los mercaderes venden más.",
  pt="A munição está acabando: restam %d. Os mercadores vendem mais.",
  ru="Боеприпасы на исходе: осталось %d. Их продают торговцы.",
  uses=["MERCHANT"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("AMMO_EMPTY",
  de="Keine Munition mehr dabei. Nachschub gibt es beim Händler.",
  en="You are out of ammo. Merchants sell more.",
  fr="Vous n’avez plus de munitions. Les marchands en vendent.",
  es="Te has quedado sin munición. Los mercaderes venden más.",
  pt="Você está sem munição. Os mercadores vendem mais.",
  ru="Боеприпасы кончились. Их продают торговцы.",
  uses=["SPELL_FAILED_NO_AMMO", "MERCHANT"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("STABLE_HEADER", gs="MINIMAP_TRACKING_STABLEMASTER",
  note="Stable master, verbatim from the client.")

T("STABLE_KNOWN",
  de="Mentor kennt %d Stallmeister. Sie stehen als Markierung auf der Weltkarte.",
  en="Mentor knows %d stable masters. They are marked on the world map.",
  fr="Mentor connaît %d maîtres des écuries. Ils sont indiqués sur la carte du monde.",
  es="Mentor conoce %d maestros de establos. Están marcados en el mapa del mundo.",
  pt="O Mentor conhece %d mestres de estábulo. Eles estão marcados no mapa-múndi.",
  ru="Mentor знает хозяев стойл: %d. Они отмечены на карте мира.",
  uses=["MINIMAP_TRACKING_STABLEMASTER"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("STABLE_KNOWN_ONE",
  de="Mentor kennt einen Stallmeister. Er steht als Markierung auf der Weltkarte.",
  en="Mentor knows one stable master. They are marked on the world map.",
  fr="Mentor connaît un maître des écuries. Il est indiqué sur la carte du monde.",
  es="Mentor conoce un maestro de establos. Está marcado en el mapa del mundo.",
  pt="O Mentor conhece um mestre de estábulo. Ele está marcado no mapa-múndi.",
  ru="Mentor знает одного хозяина стойл. Он отмечен на карте мира.",
  uses=["MINIMAP_TRACKING_STABLEMASTER"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="Singular of STABLE_KNOWN (exactly one stable master).")

T("STABLE_NONE_KNOWN",
  de="Noch kein Stallmeister bekannt. Sprich einen an, dann merkt Mentor ihn sich.",
  en="No stable master known yet. Speak to one and Mentor remembers them.",
  fr="Aucun maître des écuries connu pour l’instant. Parlez à l’un d’eux et Mentor le retient.",
  es="Aún no se conoce ningún maestro de establos. Habla con uno y Mentor lo recordará.",
  pt="Nenhum mestre de estábulo conhecido ainda. Fale com um e o Mentor o guarda.",
  ru="Хозяева стойл пока не известны. Поговорите с одним из них, и Mentor его запомнит.",
  uses=["MINIMAP_TRACKING_STABLEMASTER"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("STABLE_FIND",
  de="Stallmeister finden", en="Find stable master", fr="Trouver un maître des écuries",
  es="Buscar maestro de establos", pt="Encontrar mestre de estábulo", ru="Найти хозяина стойл",
  uses=["MINIMAP_TRACKING_STABLEMASTER"])

T("STABLE_ONLY_HUNTER",
  de="Stallmeister braucht nur der Jäger.", en="Only hunters need stable masters.",
  fr="Seuls les chasseurs ont besoin des maîtres des écuries.", es="Solo los cazadores necesitan maestros de establos.",
  pt="Só caçadores precisam de mestres de estábulo.", ru="Хозяева стойл нужны только охотникам.",
  uses=["MINIMAP_TRACKING_STABLEMASTER"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="Class name fixed as in TRAINER_PET_ONLY_HUNTER.")

T("STABLE_FOUND",
  de="Nächster Stallmeister: %s, %s, %d Meter entfernt.",
  en="Nearest stable master: %s, %s, %d yards away.",
  fr="Maître des écuries le plus proche : %s, %s, à %d mètres.",
  es="Maestro de establos más cercano: %s, %s, a %d metros.",
  pt="Mestre de estábulo mais próximo: %s, %s, a %d metros.",
  ru="Ближайший хозяин стойл: %s, %s, в %d м.",
  uses=["MINIMAP_TRACKING_STABLEMASTER"],
  note="As TRAINER_FOUND: %s = NPC name, %s = zone and coordinates, %d = distance.")

T("STABLE_FOUND_ROUTE",
  de="Nächster Stallmeister: %s, %s.", en="Nearest stable master: %s, %s.",
  fr="Maître des écuries le plus proche : %s, %s.", es="Maestro de establos más cercano: %s, %s.",
  pt="Mestre de estábulo mais próximo: %s, %s.", ru="Ближайший хозяин стойл: %s, %s.",
  uses=["MINIMAP_TRACKING_STABLEMASTER"],
  note="As ROUTE_FOUND; the route steps follow in chat.")

T("STABLE_NONE_ON_CONTINENT",
  de="Auf diesem Kontinent ist kein Stallmeister bekannt. Der nächste ist in %s.",
  en="No stable master is known on this continent. The nearest one is in %s.",
  fr="Aucun maître des écuries n’est connu sur ce continent. Le plus proche est à %s.",
  es="No se conoce ningún maestro de establos en este continente. El más cercano está en %s.",
  pt="Nenhum mestre de estábulo conhecido neste continente. O mais próximo está em %s.",
  ru="На этом континенте хозяин стойл не известен. Ближайший находится здесь: %s.",
  uses=["MINIMAP_TRACKING_STABLEMASTER"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("STABLE_PIN",
  de="Stallmeister: %s", en="Stable master: %s", fr="Maître des écuries : %s", es="Maestro de establos: %s",
  pt="Mestre de estábulo: %s", ru="Хозяин стойл: %s",
  uses=["MINIMAP_TRACKING_STABLEMASTER"])

T("STABLE_SEEN",
  de="Von dir besucht", en="Visited by you", fr="Visité par vous", es="Visitado por ti", pt="Visitado por você",
  ru="Вы его посещали",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("SETTINGS_MAP_STABLE",
  de="Stallmeister auf der Weltkarte (Jäger)", en="Stable masters on the world map (Hunter)",
  fr="Maîtres des écuries sur la carte du monde (Chasseur)", es="Maestros de establos en el mapa del mundo (Cazador)",
  pt="Mestres de estábulo no mapa-múndi (Caçador)", ru="Хозяева стойл на карте мира (Охотник)",
  uses=["MINIMAP_TRACKING_STABLEMASTER"],
  note="Class name in parentheses as in SETTINGS_TAMING_TAB.")

T("SETTINGS_PET_REMIND",
  de="Erinnern, wenn der Begleiter nicht mehr glücklich ist (Jäger)",
  en="Remind me when my pet is no longer happy (Hunter)",
  fr="Me prévenir quand mon familier n’est plus heureux (Chasseur)",
  es="Avisarme cuando mi mascota ya no esté feliz (Cazador)",
  pt="Avisar quando meu ajudante não estiver mais feliz (Caçador)",
  ru="Напоминать, когда питомец больше не счастлив (Охотник)",
  uses=["PET_HAPPINESS3"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("SETTINGS_AMMO_REMIND",
  de="Erinnern, wenn die Munition knapp wird (Jäger)", en="Remind me when ammo runs low (Hunter)",
  fr="Me prévenir quand les munitions s’épuisent (Chasseur)", es="Avisarme cuando quede poca munición (Cazador)",
  pt="Avisar quando a munição estiver acabando (Caçador)", ru="Напоминать, когда боеприпасы на исходе (Охотник)",
  uses=["AMMOSLOT"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("TOOL_STABLE_NAME",
  de="Stallmeister", en="Stable", fr="Écuries", es="Establo", pt="Estábulo", ru="Стойла",
  uses=["STABLES"],
  note="Macro name, at most 16 bytes.")

T("TOOL_STABLE_HINT",
  de="Markiert den nächsten Stallmeister, den Mentor kennt, auf der Karte.",
  en="Marks the nearest stable master Mentor knows on the map.",
  fr="Indique sur la carte le maître des écuries connu de Mentor le plus proche.",
  es="Marca en el mapa el maestro de establos más cercano que conoce Mentor.",
  pt="Marca no mapa o mestre de estábulo mais próximo que o Mentor conhece.",
  ru="Отмечает на карте ближайшего хозяина стойл, известного Mentor.",
  uses=["MINIMAP_TRACKING_STABLEMASTER"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

# ===========================================================================
# core texts (keys from Core/LocaleDefaults.lua, names unchanged)
# ===========================================================================

section("Core: window")

T("WINDOW_TITLE",
  de="Mentor Forever", en="Mentor Forever", fr="Mentor Forever", es="Mentor Forever",
  pt="Mentor Forever", ru="Mentor Forever")

T("WINDOW_HEADER",
  de="Stufe %d · %s", en="Level %d · %s", fr="Niveau %d · %s", es="Nivel %d · %s",
  pt="Nível %d · %s", ru="Уровень %d · %s",
  uses=["UNIT_LEVEL_TEMPLATE"], note="%d = level, %s = name of the guide.")

T("WINDOW_TAB_NOW",
  de="Jetzt", en="Now", fr="Maintenant", es="Ahora", pt="Agora", ru="Сейчас")

T("WINDOW_TAB_LEVELS",
  de="Stufen", en="Levels", fr="Niveaux", es="Niveles", pt="Níveis", ru="Уровни",
  uses=["GUILD_RECRUITMENT_LEVEL"])

T("WINDOW_TAB_MACROS", gs="MACROS")

T("WINDOW_TAB_TIPS",
  de="Tipps", en="Tips", fr="Conseils", es="Consejos", pt="Dicas", ru="Советы")

T("WINDOW_CATCHUP",
  de="Nachholen", en="Catch up", fr="Rattrapage", es="Pendientes", pt="Pendências",
  ru="Пропущенное")

T("WINDOW_PET_WAITING",
  de="Wartet auf deinen Begleiter", en="Waiting for your pet", fr="En attente de votre familier",
  es="Esperando a tu mascota", pt="Aguardando seu ajudante", ru="Ждет вашего питомца",
  uses=["PETS"], note="Heading in the 'Now' tab: pet abilities the pet is still too young for.")

T("WINDOW_NEXT",
  de="Als Nächstes", en="Up next", fr="Ensuite", es="A continuación", pt="A seguir",
  ru="Далее", uses=["NEXT"])

T("WINDOW_TIP",
  de="Tipp", en="Tip", fr="Conseil", es="Consejo", pt="Dica", ru="Совет")

T("WINDOW_SETTINGS", gs="SETTINGS",
  note="Official term: 'Optionen' in the German client.")

T("WINDOW_ALL_DONE",
  de="Alles erledigt bis Stufe %d.", en="Everything done up to level %d.",
  fr="Tout est fait jusqu’au niveau %d.", es="Todo hecho hasta el nivel %d.",
  pt="Tudo feito até o nível %d.", ru="Все выполнено до %d-го уровня.")

T("WINDOW_NO_GUIDE",
  de="Für deine Klasse gibt es noch keinen Guide. In den Optionen kannst du einen importieren oder dir einen erstellen lassen.",
  en="There is no guide for your class yet. In Settings you can import one or have one created.",
  fr="Il n’existe pas encore de guide pour votre classe. Dans les Réglages, vous pouvez en importer un ou en faire créer un.",
  es="Todavía no hay ninguna guía para tu clase. En Configuración puedes importar una o pedir que te creen una.",
  pt="Ainda não há guia para sua classe. Em Configurações, você pode importar um ou pedir que criem um.",
  ru="Для вашего класса пока нет руководства. В параметрах его можно импортировать или создать.",
  uses=["SETTINGS", "CLASS"], note="Must match WINDOW_SETTINGS.")

T("WINDOW_MODULE_OFF",
  de="Das Modul %s ist ausgeschaltet. Schalte es in der Addon-Liste ein und lade die Oberfläche neu.",
  en="The module %s is disabled. Enable it in the AddOn List and reload the UI.",
  fr="Le module %s est désactivé. Activez-le dans la liste des add-ons et rechargez l’interface.",
  es="El módulo %s está desactivado. Actívalo en la lista de addons y vuelve a cargar la interfaz.",
  esMX="El módulo %s está desactivado. Actívalo en Accesorios y recarga la interfaz.",
  pt="O módulo %s está desativado. Ative-o na lista de AddOns e recarregue a interface.",
  ru="Модуль %s отключен. Включите его в списке модификаций и перезагрузите интерфейс.",
  uses=["ADDON_LIST", "ADDON_DISABLED", "RELOADUI"])

T("WINDOW_MODULE_MISSING",
  de="Der eingebaute Guide für deine Klasse steckt im Modul %s. Es gehört zum Download von Mentor Forever, ist aber nicht installiert. Installiere Mentor Forever neu, dann ist es wieder da.",
  en="The built-in guide for your class is in the module %s. It comes with the Mentor Forever download but is not installed. Reinstall Mentor Forever to get it back.",
  fr="Le guide intégré de votre classe se trouve dans le module %s. Il fait partie du téléchargement de Mentor Forever, mais n’est pas installé. Réinstallez Mentor Forever pour le récupérer.",
  es="La guía integrada de tu clase está en el módulo %s. Viene con la descarga de Mentor Forever, pero no está instalado. Vuelve a instalar Mentor Forever para recuperarlo.",
  pt="O guia embutido da sua classe fica no módulo %s. Ele vem no download do Mentor Forever, mas não está instalado. Reinstale o Mentor Forever para recuperá-lo.",
  ru="Встроенное руководство для вашего класса находится в модуле %s. Он входит в загрузку Mentor Forever, но не установлен. Переустановите Mentor Forever, чтобы вернуть его.",
  uses=["CLASS"], note="%s is the folder name, e.g. MentorForever_Hunter.")

T("MODULE_NEEDS_UPDATE",
  de="Das Modul %s braucht eine neuere Version von Mentor Forever und bleibt aus. Bitte aktualisiere Mentor Forever.",
  en="The module %s needs a newer version of Mentor Forever and stays off. Please update Mentor Forever.",
  fr="Le module %s nécessite une version plus récente de Mentor Forever et reste désactivé. Veuillez mettre à jour Mentor Forever.",
  es="El módulo %s necesita una versión más reciente de Mentor Forever y queda desactivado. Actualiza Mentor Forever.",
  pt="O módulo %s precisa de uma versão mais nova do Mentor Forever e fica desativado. Atualize o Mentor Forever.",
  ru="Модулю %s нужна более новая версия Mentor Forever, поэтому он отключен. Обновите Mentor Forever.",
  note="Chat line. %s is the module name, e.g. hunter.")

T("WINDOW_UNKNOWN_HINT",
  de="Das Spiel gibt dazu keine Auskunft. Prüfe es selbst.",
  en="The game provides no information on this. Please check it yourself.",
  fr="Le jeu ne fournit aucune information à ce sujet. Vérifiez par vous-même.",
  es="El juego no da información sobre esto. Compruébalo tú.",
  pt="O jogo não fornece informações sobre isso. Verifique você mesmo.",
  ru="Игра не сообщает этих данных. Проверьте сами.")

T("CLOSE", gs="CLOSE")

T("RESET_DONE",
  de="Fenstergröße und -position zurückgesetzt.", en="Window size and position reset.",
  fr="Taille et position de la fenêtre réinitialisées.",
  es="Se han restablecido el tamaño y la posición de la ventana.",
  esMX="Se restablecieron el tamaño y la posición de la ventana.",
  pt="Tamanho e posição da janela redefinidos.", ru="Размер и положение окна сброшены.",
  uses=["RESET"])

T("COPY_TITLE",
  de="Text kopieren", en="Copy text", fr="Copier le texte", es="Copiar texto",
  pt="Copiar texto", ru="Копировать текст", uses=["MENU_EDIT_COPY"])

T("COPY_HINT",
  de="Der Text ist markiert. Strg+C kopiert ihn (am Mac Cmd+C).",
  en="The text is selected. Press Ctrl+C to copy it (Cmd+C on Mac).",
  fr="Le texte est sélectionné. Appuyez sur Ctrl+C pour le copier (Cmd+C sur Mac).",
  es="El texto está seleccionado. Pulsa Ctrl+C para copiarlo (Cmd+C en Mac).",
  esMX="El texto está seleccionado. Presiona Ctrl+C para copiarlo (Cmd+C en Mac).",
  pt="O texto está selecionado. Pressione Ctrl+C para copiá-lo (Cmd+C no Mac).",
  ru="Текст выделен. Нажмите Ctrl+C, чтобы скопировать его (Cmd+C на Mac).",
  uses=["MENU_EDIT_COPY"], note="Shortcut: German keyboard Strg, otherwise Ctrl, Mac Cmd.")

T("DEBUG_TITLE",
  de="Mentor Forever – Fehlersuche", en="Mentor Forever – Troubleshooting",
  fr="Mentor Forever – Diagnostic", es="Mentor Forever – Diagnóstico",
  pt="Mentor Forever – Diagnóstico", ru="Mentor Forever – Диагностика")

T("SPELL_LOADING",
  de="Zauber %d (lädt)", en="Spell %d (loading)", fr="Sort %d (chargement)",
  es="Hechizo %d (cargando)", pt="Feitiço %d (carregando)", ru="Заклинание %d (загрузка)",
  uses=["SPELLS"])

T("SLASH_HELP",
  de="Befehle: /mentor (Fenster), /mentor import, /mentor optionen, /mentor talente, /mentor lehrer, /mentor tierlehrer, /mentor zaehmen, /mentor feedback, /mentor debug, /mentor reset. Kurzform: /mf",
  en="Commands: /mentor (window), /mentor import, /mentor options, /mentor talents, /mentor trainer, /mentor pettrainer, /mentor tame, /mentor feedback, /mentor debug, /mentor reset. Short form: /mf",
  fr="Commandes : /mentor (fenêtre), /mentor import, /mentor options, /mentor talents, /mentor trainer, /mentor pettrainer, /mentor tame, /mentor feedback, /mentor debug, /mentor reset. Forme courte : /mf",
  es="Comandos: /mentor (ventana), /mentor import, /mentor options, /mentor talents, /mentor trainer, /mentor pettrainer, /mentor tame, /mentor feedback, /mentor debug, /mentor reset. Forma corta: /mf",
  pt="Comandos: /mentor (janela), /mentor import, /mentor options, /mentor talents, /mentor trainer, /mentor pettrainer, /mentor tame, /mentor feedback, /mentor debug, /mentor reset. Forma curta: /mf",
  ru="Команды: /mentor (окно), /mentor import, /mentor options, /mentor talents, /mentor trainer, /mentor pettrainer, /mentor tame, /mentor feedback, /mentor debug, /mentor reset. Коротко: /mf",
  uses=["COMMAND"],
  note="The core understands optionen/options and talente/talents; all languages except German use the English words.")

# ---------------------------------------------------------------------------
section("Core: level and tasks")

T("LEVEL_HEADER", gs="UNIT_LEVEL_TEMPLATE")

T("LEVEL_CURRENT",
  de="deine Stufe", en="your level", fr="votre niveau", es="tu nivel", pt="seu nível",
  ru="ваш уровень")

T("LEVEL_TALENT",
  de="Talent: %s %d/%d", en="Talent: %s %d/%d", fr="Talent : %s %d/%d",
  es="Talento: %s %d/%d", pt="Talento: %s %d/%d", ru="Талант: %s %d/%d",
  uses=["TALENT", "TOOLTIP_TALENT_RANK"], note="%s = talent name, then rank/max rank.")

T("LEVELUP_SUMMARY",
  de="Stufe %d: %s", en="Level %d: %s", fr="Niveau %d : %s", es="Nivel %d: %s",
  pt="Nível %d: %s", ru="Уровень %d: %s",
  uses=["UNIT_LEVEL_TEMPLATE"], note="%s = list made from LEVELUP_TALENT, LEVELUP_TRAINER, LEVELUP_MACRO.")

T("LEVELUP_TALENT",
  de="Talentpunkt in %s", en="talent point in %s", fr="point de talent dans %s",
  es="punto de talento en %s", pt="ponto de talento em %s", ru="очко таланта в «%s»",
  uses=["BONUS_TALENTS"])

T("LEVELUP_TRAINER",
  de="beim Lehrer %s", en="at the trainer: %s", fr="chez le maître : %s",
  es="con el instructor: %s", pt="com o instrutor: %s", ru="у учителя: %s",
  uses=["TUTORIAL_TITLE14"])

T("LEVELUP_MACRO",
  de="Makro %s", en="macro %s", fr="macro %s", es="macro %s", pt="macro %s", ru="макрос %s",
  uses=["MACRO"])

T("LEVELUP_NOTHING",
  de="nichts Neues", en="nothing new", fr="rien de nouveau", es="nada nuevo",
  pt="nada de novo", ru="ничего нового")

T("TASK_TALENT",
  de="Talentpunkt: %s %d/%d", en="Talent point: %s %d/%d", fr="Point de talent : %s %d/%d",
  es="Punto de talento: %s %d/%d", pt="Ponto de talento: %s %d/%d", ru="Очко таланта: %s %d/%d",
  uses=["BONUS_TALENTS"])

T("TASK_TRAINER",
  de="Beim Lehrer erlernen", en="Learn at the trainer", fr="Apprendre auprès du maître",
  es="Aprender con el instructor", pt="Aprender com o instrutor", ru="Изучить у учителя",
  uses=["LEARN", "TUTORIAL_TITLE14"])

T("TASK_PET",
  de="Beim Tierausbilder erlernen", en="Learn at the pet trainer", fr="Apprendre auprès du dresseur de familiers",
  es="Aprender con el instructor de mascotas", pt="Aprender com o instrutor de ajudantes",
  ru="Изучить у дрессировщика питомцев",
  uses=["LEARN", "PETS"], check=["deDE", "frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="Task: pet abilities from the guide. Pet trainer title as in TRAINER_PET.")

T("WINDOW_PET_UNKNOWN_HINT",
  de="Beim Tierausbilder zahlst du mit Geld. Was du schon gekauft hast, erkennt Mentor dort, auch an den Voraussetzungen höherer Ränge.",
  en="At the pet trainer you pay with money. Mentor recognises there what you have already bought, also from the requirements of higher ranks.",
  fr="Chez le dresseur de familiers, vous payez en argent. Mentor y reconnaît ce que vous avez déjà acheté, y compris grâce aux prérequis des rangs supérieurs.",
  es="Con el instructor de mascotas pagas con dinero. Mentor reconoce allí lo que ya has comprado, también por los requisitos de rangos superiores.",
  pt="No instrutor de ajudantes você paga com dinheiro. O Mentor reconhece lá o que você já comprou, também pelos requisitos dos graus superiores.",
  ru="У дрессировщика питомцев вы платите деньгами. Mentor распознает там, что вы уже купили, в том числе по требованиям более высоких рангов.",
  uses=["PETS", "ERR_NOT_ENOUGH_MONEY"], check=["deDE", "frFR", "esES", "esMX", "ptBR", "ruRU"])

T("TASK_PET_TEACH",
  de="Dem Begleiter beibringen", en="Teach your pet", fr="Enseigner à votre familier",
  es="Enseñar a tu mascota", pt="Ensinar ao seu ajudante", ru="Обучить питомца",
  uses=["PETS"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="Task, step 2: teach the bought pet ability via Beast Training.")

T("PET_TEACH_HINT",
  de="Gekauft. Öffne im Zauberbuch die Wildtierausbildung und bring es deinem Begleiter bei; das kostet seine Ausbildungspunkte.",
  en="Bought. Open Beast Training in your spellbook and teach it to your pet; that costs its training points.",
  fr="Acheté. Ouvrez Dressage des bêtes dans votre grimoire et enseignez-le à votre familier ; cela coûte ses points d’entraînement.",
  es="Comprado. Abre Adiestramiento de bestias en tu libro de hechizos y enséñaselo a tu mascota; cuesta sus puntos de entrenamiento.",
  pt="Comprado. Abra Treinamento de Feras no seu grimório e ensine ao seu ajudante; isso custa os pontos de treinamento dele.",
  ru="Куплено. Откройте «Дрессировку» в книге заклинаний и обучите питомца; это стоит его очков обучения.",
  uses=["TRAINING_POINTS_LABEL", "PETS"], check=["deDE", "enUS", "frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="Name of the spell 'Wildtierausbildung' (Beast Training) to check per client.")

T("PET_PREFIX",
  de="Begleiterfähigkeit", en="Pet ability", fr="Technique de familier", es="Habilidad de mascota",
  pt="Habilidade de ajudante", ru="Способность питомца",
  uses=["PET_SPELLS_TEMPLATE", "PETS"],
  note="Level book: marker in front of a pet ability.")

T("PET_FROM_TRAINER",
  de="Beim Tierausbilder", en="From the pet trainer", fr="Auprès du dresseur de familiers",
  es="Con el instructor de mascotas", pt="Com o instrutor de ajudantes", ru="У дрессировщика питомцев",
  uses=["PETS"], check=["deDE", "frFR", "esES", "esMX", "ptBR", "ruRU"])

T("PET_FROM_TAMING",
  de="Durch Zähmen: %s", en="By taming: %s", fr="En domptant : %s", es="Domesticando: %s",
  pt="Domesticando: %s", ru="Приручением: %s",
  uses=["NOT_TAMEABLE"],
  note="%s = list of beasts (PET_TAMER), separated by semicolons.")

T("PET_TAMER",
  de="%s (%s, Stufe %s)", en="%s (%s, level %s)", fr="%s (%s, niveau %s)", es="%s (%s, nivel %s)",
  pt="%s (%s, nível %s)", ru="%s (%s, уровень %s)",
  uses=["UNIT_LEVEL_TEMPLATE"],
  note="Beast, zone, beast level (e.g. 16–17).")

T("PET_FROM_TAMING_NONE",
  de="Durch Zähmen (kein Tier mit bekanntem Ort)", en="By taming (no beast with a known location)",
  fr="En domptant (aucune bête à l’emplacement connu)", es="Domesticando (ninguna bestia con ubicación conocida)",
  pt="Domesticando (nenhuma fera com local conhecido)", ru="Приручением (нет зверя с известным местом)",
  uses=["NOT_TAMEABLE"])

T("PET_LEVEL_TP",
  de="Begleiter ab Stufe %d, %d Ausbildungspunkte", en="Pet level %d, %d training points",
  fr="Familier niveau %d, %d points d’entraînement", es="Mascota de nivel %d, %d puntos de entrenamiento",
  pt="Ajudante nível %d, %d pontos de treinamento", ru="Питомец %d-го уровня, очки обучения: %d",
  uses=["PETS", "UNIT_LEVEL_TEMPLATE", "TRAINING_POINTS_LABEL"])

T("PET_WAIT_LEVEL",
  de="Ab Begleiterstufe %d. Dein Begleiter ist Stufe %d.",
  en="From pet level %d. Your pet is level %d.",
  fr="À partir du niveau %d du familier. Votre familier est niveau %d.",
  es="A partir del nivel %d de la mascota. Tu mascota es de nivel %d.",
  pt="A partir do nível %d do ajudante. Seu ajudante é nível %d.",
  ru="С %d-го уровня питомца. Ваш питомец %d-го уровня.",
  uses=["PETS", "UNIT_LEVEL_TEMPLATE"],
  note="Pet ability waits for the pet level. 1st %d = required pet level, 2nd %d = level of the summoned pet.")

T("PET_CALL_HINT",
  de="Ruf deinen Begleiter, damit Mentor seine Stufe sieht. Noch keiner? Dann zähm zuerst ein Tier.",
  en="Call your pet so Mentor can see its level. None yet? Tame a beast first.",
  fr="Appelez votre familier pour que Mentor voie son niveau. Pas encore de familier ? Domptez d’abord une bête.",
  es="Llama a tu mascota para que Mentor vea su nivel. ¿Aún no tienes? Doma primero una bestia.",
  pt="Chame seu ajudante para que o Mentor veja o nível dele. Ainda não tem? Dome uma fera primeiro.",
  ru="Призовите питомца, чтобы Mentor увидел его уровень. Питомца еще нет? Сначала приручите зверя.",
  uses=["PETS"],
  note="No pet summoned: Mentor does not know its level and so does not send you to the pet trainer.")

T("PET_ONLY_FAMILIES",
  de="Nur: %s", en="Only: %s", fr="Uniquement : %s", es="Solo: %s", pt="Somente: %s", ru="Только: %s",
  note="%s = pet families, names from the game.")

T("PET_NOT_FAMILIES",
  de="Alle außer: %s", en="All except: %s", fr="Toutes sauf : %s", es="Todas excepto: %s",
  pt="Todas exceto: %s", ru="Все, кроме: %s",
  note="%s = pet families, names from the game.")

T("PET_FAMILY_CANNOT",
  de="Dein Begleiter (%s) kann das nicht lernen", en="Your pet (%s) cannot learn this",
  fr="Votre familier (%s) ne peut pas l’apprendre", es="Tu mascota (%s) no puede aprenderlo",
  pt="Seu ajudante (%s) não pode aprender isso", ru="Ваш питомец (%s) не может этому научиться",
  note="%s = family of the summoned pet, name from the game.")

T("PET_CHECK",
  de="Die Quellen nennen unterschiedliche Stufen", en="The sources give different levels",
  fr="Les sources donnent des niveaux différents", es="Las fuentes dan niveles distintos",
  pt="As fontes dão níveis diferentes", ru="Источники называют разные уровни")

T("TASK_MACRO",
  de="Makro anlegen: %s", en="Create macro: %s", fr="Créer la macro : %s",
  es="Crear macro: %s", pt="Criar macro: %s", ru="Создать макрос: %s",
  uses=["MACRO"])

T("TASK_MACRO_PLACE",
  de="Makro auf die Leiste legen: %s", en="Place macro on your bar: %s",
  fr="Placer la macro sur la barre : %s", es="Colocar la macro en la barra: %s",
  pt="Colocar a macro na barra: %s", ru="Поместить макрос на панель: %s",
  uses=["MACRO", "ACTIONBARS_LABEL"])

T("MACRO_PICKUP",
  de="Auf Leiste ziehen", en="Drag to bar", fr="Glisser sur la barre", es="Arrastrar a la barra",
  pt="Arrastar para a barra", ru="На панель",
  uses=["ACTIONBARS_LABEL"])

T("MACRO_PICKUP_HINT",
  de="Klicken: Das Makro hängt am Mauszeiger. Leg es auf einen freien Platz deiner Aktionsleiste.",
  en="Click: the macro sticks to your cursor. Drop it on a free slot of your action bar.",
  fr="Cliquez : la macro suit votre curseur. Déposez-la sur un emplacement libre de votre barre d’actions.",
  es="Haz clic: la macro se queda en el cursor. Suéltala en un hueco libre de tu barra de acción.",
  esMX="Haz clic: la macro se queda en el cursor. Suéltala en un espacio libre de tu barra de acción.",
  pt="Clique: a macro fica presa ao cursor. Solte-a em um espaço livre da sua barra de ação.",
  ru="Щелкните: макрос прикрепится к курсору. Поместите его в свободную ячейку панели команд.",
  uses=["MACRO", "ACTIONBARS_LABEL"])

T("MACRO_NOT_ON_BAR",
  de="Angelegt, aber noch auf keiner Aktionsleiste.",
  en="Created, but not on any action bar yet.",
  fr="Créée, mais pas encore sur une barre d’actions.",
  es="Creada, pero aún no está en ninguna barra de acción.",
  pt="Criada, mas ainda não está em nenhuma barra de ação.",
  ru="Создан, но еще не размещен на панели команд.",
  uses=["MACRO", "ACTIONBARS_LABEL"])

T("STATUS_LEARN", gs="LEARN", note="Official verb: 'Erlernen' in the German client.")

T("STATUS_INFO",
  de="Hinweis", en="Note", fr="Remarque", es="Nota", pt="Observação", ru="Примечание")

T("STATUS_OPEN",
  de="Offen", en="Open", fr="À faire", es="Pendiente", pt="Pendente", ru="Не выполнено")

T("TALENTS_SCAN_TITLE",
  de="Talentbaum aus dem Spiel", en="Talent tree from the game", fr="Arbre de talents du jeu",
  es="Árbol de talentos del juego", pt="Árvore de talentos do jogo", ru="Дерево талантов из игры",
  uses=["TALENTS"])

T("TALENTS_SCAN_NONE",
  de="Das Spiel liefert gerade keine Talentdaten. Öffne einmal das Talentfenster und versuch es erneut.",
  en="The game is not providing talent data right now. Open the talent window once and try again.",
  fr="Le jeu ne fournit pas de données de talents pour le moment. Ouvrez une fois la fenêtre des talents et réessayez.",
  es="El juego no ofrece datos de talentos ahora mismo. Abre una vez la ventana de talentos y vuelve a intentarlo.",
  pt="O jogo não está fornecendo dados de talentos agora. Abra a janela de talentos uma vez e tente novamente.",
  ru="Игра сейчас не передает данные талантов. Откройте окно талантов и попробуйте снова.",
  uses=["TALENTS"])

# ---------------------------------------------------------------------------
section("Core: macros")

T("MACRO_CREATE",
  de="Anlegen", en="Create", fr="Créer", es="Crear", pt="Criar", ru="Создать")

T("MACRO_UPDATE",
  de="Aktualisieren", en="Update", fr="Mettre à jour", es="Actualizar", pt="Atualizar",
  ru="Обновить")

T("MACRO_FROM_LEVEL",
  de="ab Stufe %d", en="from level %d", fr="à partir du niveau %d", es="desde el nivel %d",
  pt="a partir do nível %d", ru="с %d-го уровня",
  uses=["UNIT_LEVEL_TEMPLATE"])

T("MACRO_DONE",
  de="Makro „%s“ ist angelegt. Zieh es in deine Aktionsleiste.",
  en="Macro \"%s\" has been created. Drag it to your action bar.",
  fr="La macro « %s » a été créée. Faites-la glisser sur votre barre d’actions.",
  es="Se ha creado la macro \"%s\". Arrástrala a tu barra de acción.",
  esMX="Se creó la macro \"%s\". Arrástrala a tu barra de acción.",
  pt="A macro \"%s\" foi criada. Arraste-a para sua barra de ação.",
  ru="Макрос «%s» создан. Перетащите его на панель команд.",
  uses=["MACRO", "ACTIONBARS_LABEL"])

T("TOOL_HEADER",
  de="Mentor-Werkzeuge", en="Mentor tools", fr="Outils de Mentor", es="Herramientas de Mentor",
  pt="Ferramentas do Mentor", ru="Инструменты Mentor",
  uses=["MACROS"],
  note="Section in the Macros tab: Mentor functions as macros for the action bar.")

T("TOOL_WINDOW",
  de="Guide-Fenster öffnen", en="Open guide window", fr="Ouvrir la fenêtre du guide",
  es="Abrir la ventana de la guía", pt="Abrir a janela do guia", ru="Открыть окно руководства")

T("TOOL_WINDOW_NAME",
  de="Mentor Forever", en="Mentor Forever", fr="Mentor Forever", es="Mentor Forever", pt="Mentor Forever",
  ru="Mentor Forever",
  note="Macro name, at most 16 bytes. Proper name.")

T("TOOL_TAME",
  de="Reiter Zähmen öffnen", en="Open Taming tab", fr="Ouvrir l’onglet Domptage", es="Abrir la pestaña Doma",
  pt="Abrir a aba Domar", ru="Открыть вкладку «Приручение»",
  uses=["TAMEABLE"],
  note="Tab name as in WINDOW_TAB_TAMING.")

T("TOOL_TAME_NAME",
  de="Zähmen", en="Taming", fr="Domptage", es="Doma", pt="Domar", ru="Звери",
  uses=["TAMEABLE"], check=["ruRU"],
  note="Macro name, at most 16 bytes. Russian: «Приручение» has 20 bytes, hence «Звери» (beasts).")

T("TOOL_TAME_HINT",
  de="Öffnet den Reiter Zähmen: besondere Tiere und welches Tier welche Begleiter-Fähigkeit lehrt.",
  en="Opens the Taming tab: special beasts and which beast teaches which pet ability.",
  fr="Ouvre l’onglet Domptage : bêtes particulières et quelle bête enseigne quelle technique de familier.",
  es="Abre la pestaña Doma: bestias especiales y qué bestia enseña cada habilidad de mascota.",
  pt="Abre a aba Domar: feras especiais e qual fera ensina cada habilidade de ajudante.",
  ru="Открывает вкладку «Приручение»: особые звери и какой зверь учит какой способности питомца.",
  uses=["TAMEABLE", "PETS"])

T("TOOL_ERR_TAKEN",
  de="Es gibt schon ein eigenes Makro namens „%s“. Mentor überschreibt es nicht; benenne es um und versuch es noch einmal.",
  en="You already have your own macro named \"%s\". Mentor won't overwrite it; rename it and try again.",
  fr="Vous avez déjà une macro nommée « %s ». Mentor ne l’écrasera pas ; renommez-la et réessayez.",
  es="Ya tienes una macro propia llamada «%s». Mentor no la sobrescribe; cámbiale el nombre e inténtalo de nuevo.",
  pt="Você já tem uma macro própria chamada \"%s\". O Mentor não a substitui; renomeie-a e tente de novo.",
  ru="У вас уже есть свой макрос «%s». Mentor не перезапишет его; переименуйте его и попробуйте снова.",
  uses=["MACRO"],
  note="%s = macro name.")

T("TOOL_WINDOW_HINT",
  de="Öffnet und schließt das Guide-Fenster.", en="Opens and closes the guide window.",
  fr="Ouvre et ferme la fenêtre du guide.", es="Abre y cierra la ventana de la guía.",
  pt="Abre e fecha a janela do guia.", ru="Открывает и закрывает окно руководства.")

T("TOOL_TRAINER_NAME",
  de="Lehrer", en="Trainer", fr="Maître", es="Instructor", pt="Instrutor", ru="Учитель",
  uses=["MINIMAP_TRACKING_TRAINER_CLASS"],
  note="Macro name, at most 16 bytes.")

T("TOOL_TRAINER_HINT",
  de="Markiert den nächsten Klassenlehrer deiner Fraktion auf der Karte.",
  en="Marks the nearest class trainer of your faction on the map.",
  fr="Indique sur la carte le maître de classe le plus proche de votre faction.",
  es="Marca en el mapa el instructor de clase más cercano de tu facción.",
  pt="Marca no mapa o instrutor de classe mais próximo da sua facção.",
  ru="Отмечает на карте ближайшего учителя класса вашей фракции.",
  uses=["MINIMAP_TRACKING_TRAINER_CLASS"])

T("TOOL_PET_TRAINER_NAME",
  de="Tierausbilder", en="Pet trainer", fr="Dresseur", es="Inst. mascotas", pt="Inst. ajudantes", ru="Питомцы",
  uses=["PETS"], check=["deDE", "frFR", "esES", "esMX", "ptBR", "ruRU"],
  note="Macro name, at most 16 bytes. Russian: Дрессировщик would be too long, hence PETS.")

T("TOOL_PET_TRAINER_HINT",
  de="Markiert den nächsten Tierausbilder deiner Fraktion auf der Karte.",
  en="Marks the nearest pet trainer of your faction on the map.",
  fr="Indique sur la carte le dresseur de familiers le plus proche de votre faction.",
  es="Marca en el mapa el instructor de mascotas más cercano de tu facción.",
  pt="Marca no mapa o instrutor de ajudantes mais próximo da sua facção.",
  ru="Отмечает на карте ближайшего дрессировщика питомцев вашей фракции.",
  uses=["PETS"], check=["deDE", "frFR", "esES", "esMX", "ptBR", "ruRU"])

T("MACRO_DRAG_HINT",
  de="Klicken oder ziehen: Makro anlegen und in die Aktionsleiste ziehen.",
  en="Click or drag: create the macro and drag it to your action bar.",
  fr="Cliquez ou faites glisser : créez la macro et placez-la sur votre barre d’actions.",
  es="Haz clic o arrastra: crea la macro y arrástrala a tu barra de acción.",
  pt="Clique ou arraste: crie a macro e arraste-a para sua barra de ação.",
  ru="Щелкните или перетащите: создайте макрос и перетащите его на панель команд.",
  uses=["ACTIONBARS_LABEL", "DRAG_MODEL"])

T("MACRO_ERR_COMBAT",
  de="Im Kampf kann Mentor Forever keine Makros anlegen.",
  en="Mentor Forever cannot create macros in combat.",
  fr="Mentor Forever ne peut pas créer de macros en combat.",
  es="Mentor Forever no puede crear macros en combate.",
  pt="O Mentor Forever não pode criar macros em combate.",
  ru="Mentor Forever не может создавать макросы в бою.",
  uses=["COMBAT", "MACROS"])

T("MACRO_ERR_FULL",
  de="Kein Platz mehr für Makros. Lösche ein altes Makro.",
  en="No room left for macros. Delete an old macro.",
  fr="Plus de place pour les macros. Supprimez une ancienne macro.",
  es="No queda espacio para macros. Elimina una macro antigua.",
  pt="Não há mais espaço para macros. Exclua uma macro antiga.",
  ru="Места для макросов больше нет. Удалите старый макрос.",
  uses=["MACROS", "DELETE"])

T("MACRO_ERR_TOOLONG",
  de="Das Makro wäre länger als 255 Zeichen.", en="The macro would be longer than 255 characters.",
  fr="La macro dépasserait 255 caractères.", es="La macro superaría los 255 caracteres.",
  pt="A macro ultrapassaria 255 caracteres.", ru="Макрос был бы длиннее 255 символов.",
  uses=["MACROFRAME_CHAR_LIMIT"])

T("MACRO_ERR_LOADING",
  de="Die Zaubernamen werden noch geladen. Versuch es gleich noch einmal.",
  en="Spell names are still loading. Try again in a moment.",
  fr="Les noms des sorts sont encore en cours de chargement. Réessayez dans un instant.",
  es="Los nombres de los hechizos aún se están cargando. Vuelve a intentarlo en un momento.",
  pt="Os nomes dos feitiços ainda estão carregando. Tente novamente em instantes.",
  ru="Названия заклинаний еще загружаются. Повторите попытку чуть позже.",
  uses=["SPELLS"])

T("MACRO_ERR_API",
  de="Das Spiel erlaubt das gerade nicht.", en="The game does not allow that right now.",
  fr="Le jeu ne le permet pas pour le moment.", es="El juego no lo permite ahora mismo.",
  pt="O jogo não permite isso agora.", ru="Сейчас игра этого не позволяет.")

# ---------------------------------------------------------------------------
section("Core: minimap")

T("MINIMAP_LEFT",
  de="Linksklick: Fenster öffnen oder schließen", en="Left-click: open or close the window",
  fr="Clic gauche : ouvrir ou fermer la fenêtre", es="Clic izquierdo: abrir o cerrar la ventana",
  pt="Clique esquerdo: abrir ou fechar a janela", ru="Левый щелчок: открыть или закрыть окно",
  uses=["CLOSE"])

T("MINIMAP_RIGHT",
  de="Rechtsklick: Optionen", en="Right-click: Settings", fr="Clic droit : Réglages",
  es="Clic derecho: Configuración", pt="Clique direito: Configurações",
  ru="Правый щелчок: параметры",
  uses=["SETTINGS", "HELPFRAME_REPORT_PLAYER_RIGHT_CLICK"], note="Must match WINDOW_SETTINGS.")

T("MINIMAP_DRAG",
  de="Ziehen: Knopf verschieben", en="Drag: move the button", fr="Glisser : déplacer le bouton",
  es="Arrastrar: mover el botón", pt="Arrastar: mover o botão",
  ru="Перетаскивание: переместить кнопку", uses=["DRAG_MODEL"])

T("MINIMAP_OPEN_COUNT",
  de="%d offene Aufgaben", en="Open tasks: %d", fr="Tâches en attente : %d",
  es="Tareas pendientes: %d", pt="Tarefas pendentes: %d", ru="Открытые задачи: %d")

# ---------------------------------------------------------------------------
section("Core: options")

T("SETTINGS_GUIDES",
  de="Guides für deine Klasse", en="Guides for your class", fr="Guides pour votre classe",
  es="Guías para tu clase", pt="Guias para sua classe", ru="Руководства для вашего класса",
  uses=["CLASS"])

T("SETTINGS_ACTIVE",
  de="aktiv", en="active", fr="actif", es="activa", pt="ativo", ru="активно",
  note="Refers to a guide (es: la guía, pt: o guia, ru: руководство).")

T("SETTINGS_BUILTIN",
  de="eingebaut", en="built in", fr="intégré", es="integrada", pt="integrado", ru="встроенное")

T("SETTINGS_IMPORTED",
  de="importiert", en="imported", fr="importé", es="importada", pt="importado",
  ru="импортировано")

T("SETTINGS_SHADOWED",
  de="älter als der eingebaute Guide, wird nicht verwendet",
  en="older than the built-in guide, not used",
  fr="plus ancien que le guide intégré, non utilisé",
  es="más antigua que la guía incorporada, no se usa",
  pt="mais antigo que o guia embutido, não é usado",
  ru="старше встроенного руководства, не используется")

T("SETTINGS_USE",
  de="Verwenden", en="Use", fr="Utiliser", es="Usar", pt="Usar", ru="Использовать")

T("SETTINGS_EXPORT",
  de="Als Text", en="As text", fr="En texte", es="Como texto", pt="Como texto", ru="Как текст")

T("EXPORT_ONE_LANGUAGE",
  de="Nur meine Sprache (viel kürzer)", en="Only my language (much shorter)",
  fr="Seulement ma langue (bien plus court)", es="Solo mi idioma (mucho más corto)",
  pt="Só o meu idioma (bem mais curto)", ru="Только мой язык (намного короче)",
  note="Checkbox under the export text. Unticked, the text holds every language of the guide.")

T("SETTINGS_DELETE",
  de="Löschen", en="Delete", fr="Supprimer", es="Eliminar", pt="Excluir", ru="Удалить",
  uses=["DELETE"], note="French written out in full; GlobalStrings abbreviates it ('Suppr.').")

T("SETTINGS_DELETE_CONFIRM",
  de="Guide „%s“ löschen? Das lässt sich nicht rückgängig machen.",
  en="Delete the guide \"%s\"? This cannot be undone.",
  fr="Supprimer le guide « %s » ? Cette action est irréversible.",
  es="¿Eliminar la guía «%s»? No se puede deshacer.",
  pt="Excluir o guia \"%s\"? Isso não pode ser desfeito.",
  ru="Удалить руководство «%s»? Это действие нельзя отменить.",
  uses=["DELETE"], note="Confirmation before deleting an imported guide. %s = title of the guide.")

T("SETTINGS_IMPORT",
  de="Guide importieren …", en="Import guide …", fr="Importer un guide…", es="Importar guía…",
  pt="Importar guia…", ru="Импорт руководства…",
  uses=["HUD_EDIT_MODE_IMPORT_LAYOUT"])

T("SETTINGS_OPEN_ON_LEVEL",
  de="Fenster beim Stufenaufstieg öffnen (nie im Kampf)", en="Open the window on level up (never in combat)",
  fr="Ouvrir la fenêtre lors d’une montée de niveau (jamais en combat)",
  es="Abrir la ventana al subir de nivel (nunca en combate)",
  pt="Abrir a janela ao passar de nível (nunca em combate)",
  ru="Открывать окно при повышении уровня (не в бою)",
  uses=["PLAYER_LEVEL_UP", "COMBAT"], note="Off by default (play test 2026-12-01).")

T("SETTINGS_CREATE_TITLE",
  de="Eigenen Guide erstellen", en="Create your own guide", fr="Créer votre propre guide",
  es="Crear tu propia guía", pt="Criar seu próprio guia", ru="Создать свое руководство")

T("SETTINGS_CREATE_HOWTO",
  de="1. Markiere den Text unten und kopiere ihn mit Strg+C (am Mac Cmd+C).\n2. Füge ihn in einen KI-Chat ein (z. B. Claude) und beantworte die Fragen der KI zu Klasse, Spielweise und Wünschen.\n3. Die KI gibt am Ende einen Import-Text aus, der mit !MENTOR1! beginnt. Kopiere ihn ganz.\n4. Hier auf „Guide importieren …“ klicken, einfügen, prüfen, übernehmen.\nMentor Forever prüft jeden Eintrag gegen das Spiel und zeigt Fehler mit Zeilennummer.",
  en="1. Select the text below and copy it with Ctrl+C (Cmd+C on Mac).\n2. Paste it into an AI chat (e.g. Claude) and answer the AI's questions about class, play style and wishes.\n3. At the end the AI outputs an import text starting with !MENTOR1!. Copy all of it.\n4. Click \"Import guide …\" here, paste, check and apply.\nMentor Forever checks every entry against the game and shows errors with line numbers.",
  fr="1. Sélectionnez le texte ci-dessous et copiez-le avec Ctrl+C (Cmd+C sur Mac).\n2. Collez-le dans une discussion avec une IA (par ex. Claude) et répondez à ses questions sur votre classe, votre style de jeu et vos souhaits.\n3. À la fin, l’IA fournit un texte d’importation qui commence par !MENTOR1!. Copiez-le en entier.\n4. Cliquez ici sur « Importer un guide… », collez le texte, vérifiez-le et appliquez-le.\nMentor Forever vérifie chaque entrée par rapport au jeu et affiche les erreurs avec leur numéro de ligne.",
  es="1. Selecciona el texto de abajo y cópialo con Ctrl+C (Cmd+C en Mac).\n2. Pégalo en un chat con una IA (p. ej. Claude) y responde a sus preguntas sobre tu clase, estilo de juego y preferencias.\n3. Al final, la IA genera un texto de importación que empieza por !MENTOR1!. Cópialo entero.\n4. Haz clic aquí en \"Importar guía…\", pégalo, compruébalo y aplícalo.\nMentor Forever comprueba cada entrada con el juego y muestra los errores con su número de línea.",
  pt="1. Selecione o texto abaixo e copie-o com Ctrl+C (Cmd+C no Mac).\n2. Cole-o em um chat com uma IA (por ex. Claude) e responda às perguntas dela sobre classe, estilo de jogo e preferências.\n3. No final, a IA gera um texto de importação que começa com !MENTOR1!. Copie-o inteiro.\n4. Clique aqui em \"Importar guia…\", cole, verifique e aplique.\nO Mentor Forever verifica cada entrada no jogo e mostra os erros com o número da linha.",
  ru="1. Выделите текст ниже и скопируйте его клавишами Ctrl+C (Cmd+C на Mac).\n2. Вставьте его в чат с ИИ (например, Claude) и ответьте на вопросы ИИ о классе, стиле игры и пожеланиях.\n3. В конце ИИ выдаст текст импорта, который начинается с !MENTOR1!. Скопируйте его целиком.\n4. Нажмите здесь «Импорт руководства…», вставьте текст, проверьте и примените.\nMentor Forever сверяет каждую запись с игрой и показывает ошибки с номерами строк.",
  uses=["MENU_EDIT_COPY", "APPLY"],
  note="Button names must match SETTINGS_IMPORT, IMPORT_CHECK and IMPORT_APPLY.")

T("SETTINGS_PROMPT_SELECT", gs="MENU_EDIT_SELECT_ALL")

T("SETTINGS_PROMPT_COPY_HINT",
  de="Markiert. Jetzt Strg+C drücken (am Mac Cmd+C).",
  en="Selected. Now press Ctrl+C (Cmd+C on Mac).",
  fr="Sélectionné. Appuyez maintenant sur Ctrl+C (Cmd+C sur Mac).",
  es="Seleccionado. Ahora pulsa Ctrl+C (Cmd+C en Mac).",
  esMX="Seleccionado. Ahora presiona Ctrl+C (Cmd+C en Mac).",
  pt="Selecionado. Agora pressione Ctrl+C (Cmd+C no Mac).",
  ru="Выделено. Теперь нажмите Ctrl+C (Cmd+C на Mac).",
  uses=["MENU_EDIT_COPY"])

# ---------------------------------------------------------------------------
section("Core: import")

T("IMPORT_HINT",
  de="Füge den Import-Text ein (er beginnt mit !MENTOR1!). Einfügen mit Strg+V (am Mac Cmd+V), dann „Prüfen“.",
  en="Paste the import text (it starts with !MENTOR1!) with Ctrl+V (Cmd+V on Mac), then click \"Check\".",
  fr="Collez le texte d’importation (il commence par !MENTOR1!) avec Ctrl+V (Cmd+V sur Mac), puis cliquez sur « Vérifier ».",
  es="Pega el texto de importación (empieza por !MENTOR1!) con Ctrl+V (Cmd+V en Mac) y luego pulsa \"Comprobar\".",
  esMX="Pega el texto de importación (empieza por !MENTOR1!) con Ctrl+V (Cmd+V en Mac) y luego haz clic en \"Comprobar\".",
  pt="Cole o texto de importação (ele começa com !MENTOR1!) com Ctrl+V (Cmd+V no Mac) e clique em \"Verificar\".",
  ru="Вставьте текст импорта (он начинается с !MENTOR1!) клавишами Ctrl+V (Cmd+V на Mac), затем нажмите «Проверить».",
  uses=["MENU_EDIT_PASTE"], note="Button name must match IMPORT_CHECK.")

T("IMPORT_APPLY", gs="APPLY")

T("IMPORT_CLEAR",
  de="Leeren", en="Clear", fr="Effacer", es="Borrar", pt="Limpar", ru="Очистить",
  uses=["CLEAR"])

T("IMPORT_REPLACES",
  de="Ersetzt deinen bisherigen Guide mit derselben Kennung.",
  en="Replaces your existing guide with the same ID.",
  fr="Remplace votre guide existant ayant le même identifiant.",
  es="Reemplaza tu guía actual con el mismo identificador.",
  pt="Substitui seu guia atual com o mesmo identificador.",
  ru="Заменяет ваше текущее руководство с тем же идентификатором.",
  uses=["REPLACE"])

T("IMPORT_REPLACES_BUILTIN",
  de="Ersetzt den eingebauten Guide (Stand %s).",
  en="Replaces the built-in guide (dated %s).",
  fr="Remplace le guide intégré (version du %s).",
  es="Reemplaza la guía integrada (versión del %s).",
  pt="Substitui o guia embutido (versão de %s).",
  ru="Заменяет встроенное руководство (версия от %s).",
  uses=["REPLACE"], note="%s = date of the built-in guide (YYYY-MM-DD).")

T("IMPORT_OLDER_THAN_BUILTIN",
  de="Nicht neuer als der eingebaute Guide (Stand %s). Mentor verwendet weiter den eingebauten; gib deinem Guide eine eigene Kennung oder ein neueres Datum.",
  en="Not newer than the built-in guide (dated %s). Mentor keeps using the built-in one; give your guide its own ID or a newer date.",
  fr="Pas plus récent que le guide intégré (version du %s). Mentor continue d’utiliser le guide intégré ; donnez à votre guide son propre identifiant ou une date plus récente.",
  es="No es más reciente que la guía integrada (versión del %s). Mentor sigue usando la integrada; dale a tu guía un identificador propio o una fecha más reciente.",
  pt="Não é mais novo que o guia embutido (versão de %s). O Mentor continua usando o embutido; dê ao seu guia um identificador próprio ou uma data mais recente.",
  ru="Не новее встроенного руководства (версия от %s). Mentor продолжит использовать встроенное; задайте своему руководству собственный идентификатор или более позднюю дату.",
  note="%s = date of the built-in guide (YYYY-MM-DD). The same date counts as not newer.")

T("IMPORT_OK",
  de="Gültig: „%s“ für %s. %d Talentpunkte, %d Lehrer-Stufen, %d Makros.",
  en="Valid: \"%s\" for %s. Talent points: %d, trainer levels: %d, macros: %d.",
  fr="Valide : « %s » pour %s. Points de talent : %d, niveaux avec maître : %d, macros : %d.",
  es="Válida: \"%s\" para %s. Puntos de talento: %d, niveles con instructor: %d, macros: %d.",
  pt="Válido: \"%s\" para %s. Pontos de talento: %d, níveis com instrutor: %d, macros: %d.",
  ru="Проверено: «%s» для класса %s. Очки талантов: %d, уровни с учителем: %d, макросы: %d.",
  uses=["BONUS_TALENTS", "TUTORIAL_TITLE14", "MACROS"],
  note="1st %s = guide title, 2nd %s = class name from the game.")

T("IMPORT_SAVED",
  de="Guide „%s“ ist gespeichert und aktiv.", en="Guide \"%s\" is saved and active.",
  fr="Le guide « %s » est enregistré et actif.", es="La guía \"%s\" está guardada y activa.",
  pt="O guia \"%s\" foi salvo e está ativo.", ru="Руководство «%s» сохранено и активно.")

T("IMPORT_ERRORS",
  de="%d Fehler. So wird der Guide nicht übernommen:",
  en="Errors: %d. The guide cannot be imported like this:",
  fr="Erreurs : %d. Le guide ne peut pas être importé en l’état :",
  es="Errores: %d. La guía no se puede importar así:",
  pt="Erros: %d. O guia não pode ser importado assim:",
  ru="Ошибок: %d. В таком виде руководство не импортируется:")

T("IMPORT_WARNINGS",
  de="%d Hinweise:", en="Notes (%d):", fr="Remarques (%d) :", es="Avisos (%d):",
  pt="Avisos (%d):", ru="Замечания (%d):")

T("IMPORT_LINE",
  de="Zeile %d: %s", en="Line %d: %s", fr="Ligne %d : %s", es="Línea %d: %s",
  pt="Linha %d: %s", ru="Строка %d: %s")

T("GUIDE_REJECTED",
  de="Der eingebaute Guide %s ist fehlerhaft und wurde nicht geladen. Details: /mentor debug",
  en="The built-in guide %s is faulty and was not loaded. Details: /mentor debug",
  fr="Le guide intégré %s contient des erreurs et n’a pas été chargé. Détails : /mentor debug",
  es="La guía integrada %s tiene errores y no se ha cargado. Detalles: /mentor debug",
  esMX="La guía integrada %s tiene errores y no se cargó. Detalles: /mentor debug",
  pt="O guia integrado %s tem erros e não foi carregado. Detalhes: /mentor debug",
  ru="Встроенное руководство %s содержит ошибки и не загружено. Подробности: /mentor debug")

# ---------------------------------------------------------------------------
section("Core: guide version and editions (Core/Guides.lua)")

T("DATE_FORMAT",
  de="{d}.{m}.{y}", en="{y}-{m}-{d}", fr="{d}/{m}/{y}", es="{d}/{m}/{y}", pt="{d}/{m}/{y}", ru="{d}.{m}.{y}",
  note="Order of a date; {d} day, {m} month, {y} year are replaced by Guides.FormatDate.")

T("GUIDE_STAMP",
  de="Stand %s · WoW Forever %s", en="As of %s · WoW Forever %s", fr="Version du %s · WoW Forever %s",
  es="Versión del %s · WoW Forever %s", pt="Versão de %s · WoW Forever %s", ru="Версия от %s · WoW Forever %s",
  note="First %s = date of the guide, second %s = game version it is based on (e.g. 1.60.1).")

T("GUIDE_STAMP_DATE",
  de="Stand %s", en="As of %s", fr="Version du %s", es="Versión del %s", pt="Versão de %s", ru="Версия от %s",
  note="%s = date of the guide; used when the guide names no game version.")

T("GUIDE_STAMP_GAME",
  de="WoW Forever %s", en="WoW Forever %s", fr="WoW Forever %s", es="WoW Forever %s", pt="WoW Forever %s",
  ru="WoW Forever %s", note="%s = game version; used when the guide has no date.")

T("GUIDE_EDITION",
  de="Fassung %d", en="Edition %d", fr="Édition %d", es="Edición %d", pt="Edição %d", ru="Редакция %d",
  note="%d = edition number of the guide (shown from 2 on).")

T("GUIDE_STALE_CLIENT",
  de="Dieser Guide beruht auf WoW Forever %s, dein Spiel ist schon auf %s. Manches kann sich geändert haben.",
  en="This guide is based on WoW Forever %s, your game is already on %s. Some things may have changed.",
  fr="Ce guide est basé sur WoW Forever %s, votre jeu est déjà en %s. Certaines choses ont pu changer.",
  es="Esta guía se basa en WoW Forever %s y tu juego ya está en %s. Puede que algunas cosas hayan cambiado.",
  pt="Este guia é baseado no WoW Forever %s, e o seu jogo já está na %s. Algumas coisas podem ter mudado.",
  ru="Это руководство основано на WoW Forever %s, а ваша игра уже на версии %s. Что-то могло измениться.",
  note="First %s = game version of the guide, second %s = game version of the client.")

T("GUIDE_STALE_AGE",
  de="Dieser Guide ist %d Tage alt (Stand %s). Manches kann sich seitdem geändert haben.",
  en="This guide is %d days old (as of %s). Some things may have changed since.",
  fr="Ce guide a %d jours (version du %s). Certaines choses ont pu changer depuis.",
  es="Esta guía tiene %d días (versión del %s). Puede que algunas cosas hayan cambiado desde entonces.",
  pt="Este guia tem %d dias (versão de %s). Algumas coisas podem ter mudado desde então.",
  ru="Этому руководству %d дн. (версия от %s). С тех пор что-то могло измениться.",
  note="%d = age in days (more than 120), %s = date of the guide.")

T("GUIDE_STALE_UNKNOWN",
  de="Dieser Guide nennt weder Datum noch Spielstand. Ob er noch passt, ist unklar.",
  en="This guide names neither a date nor a game version. It is unclear whether it is still up to date.",
  fr="Ce guide n’indique ni date ni version du jeu. Impossible de savoir s’il est encore à jour.",
  es="Esta guía no indica ni fecha ni versión del juego. No está claro si sigue al día.",
  pt="Este guia não indica nem data nem versão do jogo. Não está claro se ainda está atualizado.",
  ru="В этом руководстве не указаны ни дата, ни версия игры. Неясно, актуально ли оно.")

T("GUIDE_NEW_EDITION",
  de="Neue Fassung %d vom %s ist da. Du spielst weiter mit Fassung %d; wechseln kannst du in den Einstellungen.",
  en="New edition %d from %s is available. You keep playing edition %d; you can switch in the settings.",
  fr="Une nouvelle édition %d du %s est disponible. Vous gardez l’édition %d ; vous pouvez changer dans les options.",
  es="Hay una nueva edición %d del %s. Sigues con la edición %d; puedes cambiar en la configuración.",
  pt="Há uma nova edição %d de %s. Você continua com a edição %d; é possível trocar nas configurações.",
  ru="Доступна новая редакция %d от %s. Вы продолжаете с редакцией %d; сменить можно в настройках.",
  uses=["SETTINGS"],
  note="First %d = new edition, %s = its date, second %d = the edition the character uses.")

T("GUIDE_PIN_MISSING",
  de="Deine eingestellte Fassung %d ist nicht installiert. Mentor zeigt solange Fassung %d.",
  en="Your chosen edition %d is not installed. Mentor shows edition %d for now.",
  fr="L’édition %d que vous avez choisie n’est pas installée. Mentor affiche l’édition %d en attendant.",
  es="La edición %d que elegiste no está instalada. Mentor muestra la edición %d mientras tanto.",
  pt="A edição %d que você escolheu não está instalada. O Mentor mostra a edição %d por enquanto.",
  ru="Выбранная вами редакция %d не установлена. Пока Mentor показывает редакцию %d.",
  note="First %d = pinned edition, second %d = edition shown instead.")

T("SETTINGS_OLD_EDITION",
  de="alte Fassung", en="older edition", fr="ancienne édition", es="edición anterior", pt="edição anterior",
  ru="прежняя редакция")

T("IMPORT_KEEPS_EDITION",
  de="Neue Fassung. Deine bisherige Fassung %d bleibt als alte Fassung erhalten.",
  en="New edition. Your previous edition %d is kept as an older edition.",
  fr="Nouvelle édition. Votre édition précédente %d est conservée comme ancienne édition.",
  es="Nueva edición. Tu edición anterior %d se conserva como edición anterior.",
  pt="Nova edição. A sua edição anterior %d fica guardada como edição anterior.",
  ru="Новая редакция. Ваша прежняя редакция %d сохранится как прежняя.",
  note="%d = edition that is moved to the older editions.")

T("IMPORT_OLDER_EDITION",
  de="Das ist eine ältere Fassung (%d). Sie wird als alte Fassung abgelegt, die aktuelle Fassung %d bleibt.",
  en="This is an older edition (%d). It is kept as an older edition; the current edition %d stays.",
  fr="Il s’agit d’une ancienne édition (%d). Elle est rangée parmi les anciennes ; l’édition actuelle %d reste.",
  es="Es una edición anterior (%d). Se guarda como edición anterior; la edición actual %d se mantiene.",
  pt="É uma edição anterior (%d). Ela fica guardada como edição anterior; a edição atual %d continua.",
  ru="Это прежняя редакция (%d). Она сохранится как прежняя, текущая редакция %d останется.",
  note="First %d = imported edition, second %d = current edition.")


# ---------------------------------------------------------------------------
section("Core: switch preview, trainer gold, key items (Core/Switch.lua)")
# 1.4.0: preview before "Use", gold for the next trainer visit, talents spent differently from the guide.
# Prices come from the player's own trainer visits; until then they are "unknown".

T("TRAINER_GOLD_ABOUT",
  de="Etwa %s (Preise von deinen Lehrerbesuchen), du hast %s.",
  en="About %s (prices from your trainer visits), you have %s.",
  fr="Environ %s (prix relevés chez vos maîtres), vous avez %s.",
  es="Unos %s (precios de tus visitas al instructor), tienes %s.",
  pt="Cerca de %s (preços das suas visitas ao instrutor), você tem %s.",
  ru="Около %s (цены с ваших визитов к наставнику), у вас %s.",
  note="First %s = estimated cost as coins, second %s = the player's money as coins.")

T("TRAINER_GOLD_SOME_UNKNOWN",
  de="%d Preise noch unbekannt.", en="%d prices not known yet.", fr="%d prix encore inconnus.",
  es="%d precios aún desconocidos.", pt="%d preços ainda desconhecidos.", ru="Неизвестно цен: %d.",
  note="%d = number of spells whose price Mentor has not seen yet.")

T("SWITCH_PRICES_UNKNOWN",
  de="Preise noch unbekannt: Mentor merkt sie sich bei deinem nächsten Lehrerbesuch.",
  en="Prices not known yet: Mentor remembers them on your next trainer visit.",
  fr="Prix encore inconnus : Mentor les retiendra lors de votre prochaine visite chez le maître.",
  es="Precios aún desconocidos: Mentor los recordará en tu próxima visita al instructor.",
  pt="Preços ainda desconhecidos: o Mentor vai guardá-los na sua próxima visita ao instrutor.",
  ru="Цены пока неизвестны: Mentor запомнит их при следующем визите к наставнику.")

T("TRAINER_NEXT_VISIT",
  de="Nächster Lehrerbesuch auf Stufe %d", en="Next trainer visit at level %d",
  fr="Prochaine visite chez le maître au niveau %d", es="Próxima visita al instructor en el nivel %d",
  pt="Próxima visita ao instrutor no nível %d", ru="Следующий визит к наставнику на уровне %d",
  note="%d = level.")

T("TASK_ITEM",
  de="Besorgen: %s", en="Get: %s", fr="À obtenir : %s", es="Conseguir: %s", pt="Obter: %s",
  ru="Добыть: %s", note="Key item of the guide. %s = item name from the game.")

T("SWITCH_ITEM_ID",
  de="Gegenstand %d", en="Item %d", fr="Objet %d", es="Objeto %d", pt="Item %d", ru="Предмет %d",
  note="Shown until the game has loaded the item name. %d = item ID.")

T("SWITCH_ITEM_MISSING",
  de="Fehlt: %s", en="Missing: %s", fr="Manquant : %s", es="Falta: %s", pt="Falta: %s", ru="Нет: %s",
  note="Key item the character does not have. %s = item name.")

T("SWITCH_TALENTS_OFF",
  de="%d Talentpunkte liegen anders als im Guide", en="%d talent points differ from the guide",
  fr="%d points de talent diffèrent du guide", es="%d puntos de talento difieren de la guía",
  pt="%d pontos de talento diferem do guia", ru="Очков талантов не по руководству: %d",
  note="%d = points spent beyond the guide.")

T("SWITCH_RESET",
  de="Zurücksetzen: %s", en="Reset: %s", fr="À réinitialiser : %s", es="Restablecer: %s",
  pt="Redefinir: %s", ru="Сбросить: %s", note="%s = list like \"Talent 3 -> 0, Talent 2 -> 1\".")

T("SWITCH_GUIDE_WANTS",
  de="Laut Guide: %s", en="Per the guide: %s", fr="Selon le guide : %s", es="Según la guía: %s",
  pt="Segundo o guia: %s", ru="По руководству: %s", note="%s = list like \"Talent 0 -> 2\".")

T("SWITCH_RANK_CHANGE",
  de="%s %d -> %d", en="%s %d -> %d", fr="%s %d -> %d", es="%s %d -> %d", pt="%s %d -> %d", ru="%s %d -> %d",
  note="%s = talent name, first %d = current rank, second %d = rank per the guide.")

T("SWITCH_MORE",
  de="+ %d weitere", en="+ %d more", fr="+ %d autres", es="+ %d más", pt="+ %d outros", ru="+ ещё %d",
  note="%d = entries not listed.")

T("SWITCH_TALENTS_UNKNOWN",
  de="%d Talente des Guides findet Mentor im Spiel nicht.",
  en="Mentor cannot find %d of the guide's talents in the game.",
  fr="Mentor ne trouve pas %d talents du guide dans le jeu.",
  es="Mentor no encuentra en el juego %d talentos de la guía.",
  pt="O Mentor não encontra %d talentos do guia no jogo.",
  ru="Mentor не находит в игре талантов руководства: %d.")

T("SWITCH_TALENTS_NO_DATA",
  de="Talente: Das Spiel gibt gerade keine Auskunft.",
  en="Talents: the game gives no answer right now.",
  fr="Talents : le jeu ne répond pas pour le moment.",
  es="Talentos: el juego no da respuesta ahora mismo.",
  pt="Talentos: o jogo não responde no momento.",
  ru="Таланты: игра сейчас не отвечает.")

T("SWITCH_TALENTS",
  de="Talente: %d Punkte zurücksetzen, %d Punkte neu verteilen.",
  en="Talents: reset %d points, spend %d points anew.",
  fr="Talents : réinitialiser %d points, en répartir %d de nouveau.",
  es="Talentos: restablecer %d puntos, repartir %d puntos de nuevo.",
  pt="Talentos: redefinir %d pontos, distribuir %d pontos de novo.",
  ru="Таланты: сбросить очков — %d, распределить заново — %d.",
  note="First %d = points to reset, second %d = points the guide has that are not spent.")

T("SWITCH_RESPEC",
  de="Umskillen kostet: %s", en="Resetting talents costs: %s", fr="Réinitialiser les talents coûte : %s",
  es="Restablecer talentos cuesta: %s", pt="Redefinir talentos custa: %s", ru="Сброс талантов стоит: %s",
  note="%s = coins (last price the game asked for) or SWITCH_RESPEC_UNKNOWN.")

T("SWITCH_RESPEC_UNKNOWN",
  de="unbekannt", en="unknown", fr="inconnu",
  es="desconocido", pt="desconhecido", ru="неизвестно")

T("SWITCH_TALENTS_SAME",
  de="Talente: passen schon zum Guide.", en="Talents: already match the guide.",
  fr="Talents : déjà conformes au guide.", es="Talentos: ya coinciden con la guía.",
  pt="Talentos: já combinam com o guia.", ru="Таланты: уже соответствуют руководству.")

T("SWITCH_SPELLS",
  de="Lehrer: %d Zauber fehlen,", en="Trainer: %d spells missing,", fr="Maître : %d sorts manquants,",
  es="Instructor: faltan %d hechizos,", pt="Instrutor: faltam %d feitiços,", ru="Наставник: не хватает заклинаний — %d,",
  note="Followed by SWITCH_GOLD or SWITCH_PRICES_UNKNOWN. %d = number of spells.")

T("SWITCH_GOLD",
  de="etwa %s.", en="about %s.", fr="environ %s.", es="unos %s.", pt="cerca de %s.", ru="около %s.",
  note="%s = coins.")

T("SWITCH_SPELLS_NONE",
  de="Lehrer: Es fehlt kein Zauber.", en="Trainer: no spell missing.", fr="Maître : aucun sort manquant.",
  es="Instructor: no falta ningún hechizo.", pt="Instrutor: não falta nenhum feitiço.",
  ru="Наставник: все заклинания изучены.")

T("SWITCH_CONFIRM",
  de="Zu „%s“ wechseln?\n\n%s", en="Switch to \"%s\"?\n\n%s", fr="Passer à « %s » ?\n\n%s",
  es="¿Cambiar a «%s»?\n\n%s", pt="Mudar para \"%s\"?\n\n%s", ru="Перейти на «%s»?\n\n%s",
  note="Dialog before using a guide. First %s = guide title, second %s = the preview lines.")

T("TALENT_WORD_OFF",
  de="Anders", en="Differs", fr="Diffère", es="Distinto", pt="Diferente", ru="Иначе",
  note="Short word above a talent button whose points differ from the guide.")

T("TALENT_STATUS_OFF",
  de="Anders als der Guide", en="Differs from the guide", fr="Différent du guide", es="Distinto de la guía",
  pt="Diferente do guia", ru="Не по руководству")

T("TALENT_TIP_OFF",
  de="%d Punkte hier, der Guide hat bis Stufe %d hier %d.",
  en="%d points here; up to level %d the guide has %d here.",
  fr="%d points ici ; jusqu’au niveau %d, le guide en prévoit %d ici.",
  es="%d puntos aquí; hasta el nivel %d la guía tiene %d aquí.",
  pt="%d pontos aqui; até o nível %d o guia tem %d aqui.",
  ru="Здесь очков: %d; до уровня %d по руководству здесь %d.",
  note="First %d = points spent, second %d = player level, third %d = points per the guide.")


# ---------------------------------------------------------------------------
section("Core: import errors (Core/Format.lua, Core/Json.lua)")
# Field names in quotes ("do", "key", "format", "talents" ...) and values such as
# learn/skip/optional/info belong to the import format and stay the same in all languages.
# The first %s is usually a location such as trainer[3].items[1].

T("IMPORT_ERR_empty",
  de="Das Feld ist leer.", en="The field is empty.", fr="Le champ est vide.",
  es="El campo está vacío.", pt="O campo está vazio.", ru="Поле пустое.")

T("IMPORT_ERR_header",
  de="Die Kennung !MENTOR1! fehlt. Kopiere den ganzen Text.",
  en="The !MENTOR1! marker is missing. Copy the whole text.",
  fr="L’en-tête !MENTOR1! est manquant. Copiez le texte en entier.",
  es="Falta la marca !MENTOR1!. Copia el texto completo.",
  pt="A marca !MENTOR1! está ausente. Copie o texto inteiro.",
  ru="Нет метки !MENTOR1!. Скопируйте текст целиком.")

T("IMPORT_ERR_json_empty",
  de="Nach der Kennung fehlt der Inhalt.", en="The content after the marker is missing.",
  fr="Le contenu après l’en-tête est manquant.", es="Falta el contenido después de la marca.",
  pt="Falta o conteúdo depois da marca.", ru="После метки нет содержимого.")

T("IMPORT_ERR_json_toolong",
  de="Der Text ist zu lang.", en="The text is too long.", fr="Le texte est trop long.",
  es="El texto es demasiado largo.", pt="O texto é longo demais.", ru="Текст слишком длинный.")

T("IMPORT_ERR_json_string",
  de="Ein Text in Anführungszeichen ist nicht geschlossen.", en="A quoted text is not closed.",
  fr="Un texte entre guillemets n’est pas fermé.", es="Un texto entre comillas no está cerrado.",
  pt="Um texto entre aspas não foi fechado.", ru="Текст в кавычках не закрыт.")

T("IMPORT_ERR_json_newline",
  de="Zeilenumbruch mitten in einem Text. Für einen Umbruch \\n schreiben.",
  en="Line break inside a text. Write \\n for a line break.",
  fr="Saut de ligne au milieu d’un texte. Écrivez \\n pour un saut de ligne.",
  es="Salto de línea dentro de un texto. Escribe \\n para un salto de línea.",
  pt="Quebra de linha no meio de um texto. Escreva \\n para uma quebra de linha.",
  ru="Перенос строки внутри текста. Для переноса пишите \\n.",
  note="\\n is shown literally (backslash and n).")

T("IMPORT_ERR_json_escape",
  de="Ungültiges Zeichen nach \\.", en="Invalid character after \\.",
  fr="Caractère non valide après \\.", es="Carácter no válido después de \\.",
  pt="Caractere inválido depois de \\.", ru="Недопустимый символ после \\.")

T("IMPORT_ERR_json_number",
  de="Ungültige Zahl.", en="Invalid number.", fr="Nombre non valide.", es="Número no válido.",
  pt="Número inválido.", ru="Недопустимое число.")

T("IMPORT_ERR_json_value",
  de="Hier steht kein gültiger Wert.", en="There is no valid value here.",
  fr="Aucune valeur valide ici.", es="Aquí no hay un valor válido.",
  pt="Não há um valor válido aqui.", ru="Здесь нет допустимого значения.")

T("IMPORT_ERR_json_key",
  de="Hier wird ein Feldname in Anführungszeichen erwartet (oder ein Komma zu viel).",
  en="A field name in quotes is expected here (or there is one comma too many).",
  fr="Un nom de champ entre guillemets est attendu ici (ou il y a une virgule en trop).",
  es="Aquí se espera un nombre de campo entre comillas (o sobra una coma).",
  pt="Aqui é esperado um nome de campo entre aspas (ou há uma vírgula a mais).",
  ru="Здесь ожидается имя поля в кавычках (или стоит лишняя запятая).")

T("IMPORT_ERR_json_colon",
  de="Nach dem Feldnamen fehlt der Doppelpunkt.", en="A colon is missing after the field name.",
  fr="Il manque les deux-points après le nom du champ.",
  es="Faltan los dos puntos después del nombre del campo.",
  pt="Faltam os dois-pontos depois do nome do campo.", ru="После имени поля нет двоеточия.")

T("IMPORT_ERR_json_comma",
  de="Hier fehlt ein Komma oder eine schließende Klammer.",
  en="A comma or closing bracket is missing here.",
  fr="Il manque ici une virgule ou un crochet fermant.",
  es="Aquí falta una coma o un corchete de cierre.",
  pt="Falta aqui uma vírgula ou um colchete de fechamento.",
  ru="Здесь не хватает запятой или закрывающей скобки.")

T("IMPORT_ERR_json_duplicate",
  de="Das Feld „%s“ steht doppelt.", en="The field \"%s\" appears twice.",
  fr="Le champ « %s » apparaît deux fois.", es="El campo \"%s\" aparece dos veces.",
  pt="O campo \"%s\" aparece duas vezes.", ru="Поле «%s» указано дважды.")

T("IMPORT_ERR_json_depth",
  de="Zu tief verschachtelt.", en="Nested too deeply.", fr="Imbrication trop profonde.",
  es="Demasiados niveles anidados.", pt="Aninhamento profundo demais.",
  ru="Слишком глубокая вложенность.")

T("IMPORT_ERR_json_eof",
  de="Der Text endet zu früh. Ist er vollständig kopiert?",
  en="The text ends too early. Was it copied completely?",
  fr="Le texte s’arrête trop tôt. A-t-il été copié en entier ?",
  es="El texto termina demasiado pronto. ¿Lo has copiado entero?",
  esMX="El texto termina demasiado pronto. ¿Lo copiaste completo?",
  pt="O texto termina cedo demais. Ele foi copiado inteiro?",
  ru="Текст обрывается слишком рано. Он скопирован полностью?")

T("IMPORT_ERR_json_trailing",
  de="Nach dem Ende des Guides steht noch Text.", en="There is more text after the end of the guide.",
  fr="Du texte suit la fin du guide.", es="Hay más texto después del final de la guía.",
  pt="Há mais texto depois do fim do guia.", ru="После конца руководства есть лишний текст.")

T("IMPORT_ERR_json_internal",
  de="Unerwarteter Fehler beim Lesen.", en="Unexpected error while reading.",
  fr="Erreur inattendue lors de la lecture.", es="Error inesperado al leer.",
  pt="Erro inesperado durante a leitura.", ru="Непредвиденная ошибка при чтении.")

T("IMPORT_ERR_notObject",
  de="Der Guide muss mit { beginnen.", en="The guide must start with {.",
  fr="Le guide doit commencer par {.", es="La guía debe empezar por {.",
  pt="O guia deve começar com {.", ru="Руководство должно начинаться с {.")

T("IMPORT_ERR_format",
  de="„format“ muss \"mentor-guide\" sein.", en="\"format\" must be \"mentor-guide\".",
  fr="« format » doit valoir \"mentor-guide\".", es="\"format\" debe ser \"mentor-guide\".",
  pt="\"format\" deve ser \"mentor-guide\".", ru="«format» должно быть \"mentor-guide\".")

T("IMPORT_ERR_version",
  de="Version %s wird nicht unterstützt (erwartet: 1).",
  en="Version %s is not supported (expected: 1).",
  fr="La version %s n’est pas prise en charge (attendue : 1).",
  es="La versión %s no es compatible (se esperaba: 1).",
  pt="A versão %s não é compatível (esperada: 1).",
  ru="Версия %s не поддерживается (ожидается: 1).",
  uses=["VERSION"])

T("IMPORT_ERR_id",
  de="„id“ fehlt oder ist ungültig (nur Kleinbuchstaben, Ziffern und Bindestriche).",
  en="\"id\" is missing or invalid (only lowercase letters, digits and hyphens).",
  fr="« id » est manquant ou non valide (uniquement des minuscules, des chiffres et des tirets).",
  es="\"id\" falta o no es válido (solo minúsculas, números y guiones).",
  pt="\"id\" está ausente ou é inválido (apenas letras minúsculas, números e hifens).",
  ru="«id» отсутствует или недопустим (только строчные латинские буквы, цифры и дефисы).")

T("IMPORT_ERR_class",
  de="Unbekannte Klasse „%s“.", en="Unknown class \"%s\".", fr="Classe inconnue « %s ».",
  es="Clase desconocida \"%s\".", pt="Classe desconhecida \"%s\".", ru="Неизвестный класс «%s».",
  uses=["CLASS", "UNKNOWN"])

T("IMPORT_ERR_otherClass",
  de="Der Guide ist für %s, nicht für deine Klasse. Er erscheint nur bei passenden Charakteren.",
  en="This guide is for %s, not for your class. It only appears for matching characters.",
  fr="Ce guide est prévu pour %s, pas pour votre classe. Il n’apparaît que pour les personnages concernés.",
  es="Esta guía es para %s, no para tu clase. Solo aparece en los personajes que correspondan.",
  pt="Este guia é para %s, não para sua classe. Ele só aparece para personagens compatíveis.",
  ru="Это руководство для класса «%s», а не для вашего. Оно появится только у подходящих персонажей.",
  uses=["CLASS"], note="%s = class name from the game.")

T("IMPORT_ERR_date",
  de="„%s“ ist kein Datum im Format JJJJ-MM-TT.", en="\"%s\" is not a date in the format YYYY-MM-DD.",
  fr="« %s » n’est pas une date au format AAAA-MM-JJ.",
  es="\"%s\" no es una fecha con el formato AAAA-MM-DD.",
  pt="\"%s\" não é uma data no formato AAAA-MM-DD.",
  ru="«%s» не является датой в формате ГГГГ-ММ-ДД.")

T("IMPORT_ERR_game",
  de="„%s“ ist keine Spielversion im Format 1.60.1.71139.",
  en="\"%s\" is not a game version in the format 1.60.1.71139.",
  fr="« %s » n’est pas une version du jeu au format 1.60.1.71139.",
  es="\"%s\" no es una versión del juego con el formato 1.60.1.71139.",
  pt="\"%s\" não é uma versão do jogo no formato 1.60.1.71139.",
  ru="«%s» не является версией игры в формате 1.60.1.71139.")

T("IMPORT_ERR_missing",
  de="„%s“ fehlt.", en="\"%s\" is missing.", fr="« %s » est manquant.", es="Falta \"%s\".",
  pt="\"%s\" está ausente.", ru="Отсутствует «%s».", uses=["ADDON_MISSING"])

T("IMPORT_ERR_type",
  de="„%s“ hat den falschen Typ (erwartet: %s).", en="\"%s\" has the wrong type (expected: %s).",
  fr="« %s » n’a pas le bon type (attendu : %s).",
  es="\"%s\" tiene un tipo incorrecto (se esperaba: %s).",
  pt="\"%s\" tem o tipo errado (esperado: %s).", ru="У «%s» неверный тип (ожидается: %s).")

T("IMPORT_ERR_emptyText",
  de="„%s“ ist leer.", en="\"%s\" is empty.", fr="« %s » est vide.", es="\"%s\" está vacío.",
  pt="\"%s\" está vazio.", ru="Поле «%s» пустое.")

T("IMPORT_ERR_textNotObject",
  de="„%s“ muss Sprachen enthalten, z. B. { \"de\": \"…\" }.",
  en="\"%s\" must contain languages, e.g. { \"de\": \"…\" }.",
  fr="« %s » doit contenir des langues, par ex. { \"de\": \"…\" }.",
  es="\"%s\" debe contener idiomas, p. ej. { \"de\": \"…\" }.",
  pt="\"%s\" deve conter idiomas, por ex. { \"de\": \"…\" }.",
  ru="«%s» должно содержать языки, например { \"de\": \"…\" }.",
  note="\"de\" is required in the import format, hence the example everywhere.")

T("IMPORT_ERR_tooLong",
  de="„%s“ ist zu lang (höchstens %s Zeichen).", en="\"%s\" is too long (at most %s characters).",
  fr="« %s » est trop long (%s caractères maximum).",
  es="\"%s\" es demasiado largo (máximo %s caracteres).",
  pt="\"%s\" é longo demais (máximo de %s caracteres).",
  ru="«%s» слишком длинное (не более %s символов).")

T("IMPORT_ERR_tooMany",
  de="„%s“ hat zu viele Einträge (höchstens %s).", en="\"%s\" has too many entries (at most %s).",
  fr="« %s » contient trop d’entrées (%s maximum).",
  es="\"%s\" tiene demasiadas entradas (máximo %s).",
  pt="\"%s\" tem entradas demais (máximo de %s).", ru="В «%s» слишком много записей (не более %s).")

T("IMPORT_ERR_range",
  de="„%s“ muss zwischen %s und %s liegen.", en="\"%s\" must be between %s and %s.",
  fr="« %s » doit être compris entre %s et %s.", es="\"%s\" debe estar entre %s y %s.",
  pt="\"%s\" deve estar entre %s e %s.", ru="«%s» должно быть от %s до %s.")

T("IMPORT_ERR_unknownField",
  de="Unbekanntes Feld in %s: „%s“ (wird ignoriert).", en="Unknown field in %s: \"%s\" (ignored).",
  fr="Champ inconnu dans %s : « %s » (ignoré).", es="Campo desconocido en %s: \"%s\" (se ignora).",
  pt="Campo desconhecido em %s: \"%s\" (ignorado).", ru="Неизвестное поле в %s: «%s» (пропущено).")

T("IMPORT_ERR_unknownLanguage",
  de="Unbekannte Sprache in %s: „%s“ (wird ignoriert).",
  en="Unknown language in %s: \"%s\" (ignored).",
  fr="Langue inconnue dans %s : « %s » (ignorée).",
  es="Idioma desconocido en %s: \"%s\" (se ignora).",
  pt="Idioma desconhecido em %s: \"%s\" (ignorado).",
  ru="Неизвестный язык в %s: «%s» (пропущен).", uses=["LANGUAGE"])

T("IMPORT_ERR_key",
  de="%s: „key“ fehlt oder ist ungültig.", en="%s: \"key\" is missing or invalid.",
  fr="%s : « key » est manquant ou non valide.", es="%s: \"key\" falta o no es válido.",
  pt="%s: \"key\" está ausente ou é inválido.", ru="%s: «key» отсутствует или недопустим.")

T("IMPORT_ERR_duplicateKey",
  de="%s: Kennung „%s“ gibt es schon.", en="%s: the key \"%s\" already exists.",
  fr="%s : l’identifiant « %s » existe déjà.", es="%s: el identificador \"%s\" ya existe.",
  pt="%s: o identificador \"%s\" já existe.", ru="%s: идентификатор «%s» уже существует.")

T("IMPORT_ERR_duplicateLevel",
  de="%s: Stufe %s gibt es schon.", en="%s: level %s already exists.",
  fr="%s : le niveau %s existe déjà.", es="%s: el nivel %s ya existe.",
  pt="%s: o nível %s já existe.", ru="%s: уровень %s уже есть.",
  uses=["UNIT_LEVEL_TEMPLATE"])

T("IMPORT_ERR_sameCell",
  de="%s liegt auf demselben Feld wie „%s“.", en="%s is on the same slot as \"%s\".",
  fr="%s se trouve sur la même case que « %s ».", es="%s está en la misma casilla que \"%s\".",
  pt="%s está na mesma posição que \"%s\".", ru="%s занимает ту же ячейку, что и «%s».",
  note="Two talents in the same spot of the talent tree.")

T("IMPORT_ERR_overMax",
  de="%s: „%s“ hat mehr Punkte als %s Ränge.", en="%s: \"%s\" has more points than its %s ranks.",
  fr="%s : « %s » a plus de points que ses %s rangs.",
  es="%s: \"%s\" tiene más puntos que sus %s rangos.",
  pt="%s: \"%s\" tem mais pontos do que seus %s graus.",
  ru="%s: у «%s» больше очков, чем уровней (%s).",
  uses=["TOOLTIP_TALENT_RANK"], note="Rank is called 'Grau' (pt) and 'Уровень' (ru) in the talent tooltip.")

T("IMPORT_ERR_unknownTalent",
  de="%s: Talent „%s“ steht nicht in „talents“.", en="%s: talent \"%s\" is not listed in \"talents\".",
  fr="%s : le talent « %s » ne figure pas dans « talents ».",
  es="%s: el talento \"%s\" no está en \"talents\".",
  pt="%s: o talento \"%s\" não está em \"talents\".",
  ru="%s: таланта «%s» нет в «talents».", uses=["TALENT"])

T("IMPORT_ERR_talentNotFound",
  de="Talent „%s“ wurde im Talentbaum nicht gefunden. Es wird nicht automatisch abgehakt.",
  en="Talent \"%s\" was not found in the talent tree. It will not be checked off automatically.",
  fr="Le talent « %s » est introuvable dans l’arbre de talents. Il ne sera pas coché automatiquement.",
  es="No se ha encontrado el talento \"%s\" en el árbol de talentos. No se marcará automáticamente.",
  esMX="No se encontró el talento \"%s\" en el árbol de talentos. No se marcará automáticamente.",
  pt="O talento \"%s\" não foi encontrado na árvore de talentos. Ele não será marcado automaticamente.",
  ru="Талант «%s» не найден в дереве талантов. Он не будет отмечаться автоматически.",
  uses=["TALENT"])

T("IMPORT_ERR_do",
  de="%s: „do“ muss learn, skip, optional oder info sein, nicht „%s“.",
  en="%s: \"do\" must be learn, skip, optional or info, not \"%s\".",
  fr="%s : « do » doit valoir learn, skip, optional ou info, pas « %s ».",
  es="%s: \"do\" debe ser learn, skip, optional o info, no \"%s\".",
  pt="%s: \"do\" deve ser learn, skip, optional ou info, não \"%s\".",
  ru="%s: «do» должно быть learn, skip, optional или info, а не «%s».")

T("IMPORT_ERR_needsSpells",
  de="%s: Zum Lernen oder Überspringen braucht es Zauber-IDs. Sonst „do“: \"info\" mit Text.",
  en="%s: learning or skipping needs spell IDs. Otherwise use \"do\": \"info\" with a text.",
  fr="%s : apprendre ou passer nécessite des ID de sort. Sinon, utilisez \"do\": \"info\" avec un texte.",
  es="%s: para aprender u omitir hacen falta ID de hechizo. Si no, usa \"do\": \"info\" con un texto.",
  pt="%s: aprender ou pular exige IDs de feitiço. Caso contrário, use \"do\": \"info\" com um texto.",
  ru="%s: для изучения или пропуска нужны ID заклинаний. Иначе укажите \"do\": \"info\" с текстом.",
  uses=["LEARN", "RENOWN_LEVEL_UP_SKIP_BUTTON", "SPELLS"])

T("IMPORT_ERR_spellId",
  de="%s: „%s“ ist keine Zauber-ID.", en="%s: \"%s\" is not a spell ID.",
  fr="%s : « %s » n’est pas un ID de sort.", es="%s: \"%s\" no es un ID de hechizo.",
  pt="%s: \"%s\" não é um ID de feitiço.", ru="%s: «%s» не является ID заклинания.",
  uses=["SPELLS"])

T("IMPORT_ERR_noSuchSpell",
  de="%s: Zauber-ID %s gibt es im Spiel nicht.", en="%s: spell ID %s does not exist in the game.",
  fr="%s : l’ID de sort %s n’existe pas dans le jeu.",
  es="%s: el ID de hechizo %s no existe en el juego.",
  pt="%s: o ID de feitiço %s não existe no jogo.", ru="%s: заклинания с ID %s нет в игре.",
  uses=["SPELLS"])

T("IMPORT_ERR_noSuchItem",
  de="%s: Gegenstand-ID %s gibt es im Spiel nicht.", en="%s: item ID %s does not exist in the game.",
  fr="%s : l’ID d’objet %s n’existe pas dans le jeu.", es="%s: el ID de objeto %s no existe en el juego.",
  pt="%s: o ID de item %s não existe no jogo.", ru="%s: предмета с ID %s нет в игре.")

T("IMPORT_ERR_token",
  de="%s: Platzhalter {%s} ist ungültig. Erlaubt ist nur {spell:ID}.",
  en="%s: placeholder {%s} is invalid. Only {spell:ID} is allowed.",
  fr="%s : l’espace réservé {%s} n’est pas valide. Seul {spell:ID} est autorisé.",
  es="%s: el marcador {%s} no es válido. Solo se permite {spell:ID}.",
  pt="%s: o marcador {%s} é inválido. Só {spell:ID} é permitido.",
  ru="%s: подстановка {%s} недопустима. Разрешена только {spell:ID}.")

T("IMPORT_ERR_replaces",
  de="%s: ersetzt ein Makro, das es nicht gibt („%s“).",
  en="%s: replaces a macro that does not exist (\"%s\").",
  fr="%s : remplace une macro qui n’existe pas (« %s »).",
  es="%s: reemplaza una macro que no existe (\"%s\").",
  pt="%s: substitui uma macro que não existe (\"%s\").",
  ru="%s: заменяет несуществующий макрос («%s»).", uses=["MACRO", "REPLACE"])

T("IMPORT_ERR_icon",
  de="%s: Symbol ungültig (wird ignoriert).", en="%s: invalid icon (ignored).",
  fr="%s : icône non valide (ignorée).", es="%s: icono no válido (se ignora).",
  pt="%s: ícone inválido (ignorado).", ru="%s: недопустимый значок (пропущен).")

T("IMPORT_HINT_LINK",
  de="Oder einen Talent-Link von talentsforever.com: Er ersetzt die Talente deines Guides.",
  en="Or a talent link from talentsforever.com: it replaces the talents of your guide.",
  fr="Ou un lien de talents de talentsforever.com : il remplace les talents de votre guide.",
  es="O un enlace de talentos de talentsforever.com: sustituye los talentos de tu guía.",
  pt="Ou um link de talentos do talentsforever.com: ele substitui os talentos do seu guia.",
  ru="Или ссылку на таланты с talentsforever.com: она заменит таланты вашего руководства.")

T("LINK_POINTS",
  de="Talente aus dem Link: %d / %d / %d Punkte.",
  en="Talents from the link: %d / %d / %d points.",
  fr="Talents du lien : %d / %d / %d points.",
  es="Talentos del enlace: %d / %d / %d puntos.",
  pt="Talentos do link: %d / %d / %d pontos.",
  ru="Таланты из ссылки: %d / %d / %d очков.")

T("LINK_ORDER_GUESSED",
  de="Der Link enthält keine Reihenfolge. Mentor verteilt die Punkte Baum für Baum von oben nach unten; prüfe die Reihenfolge im Reiter Stufen.",
  en="The link has no order. Mentor spends the points tree by tree from top to bottom; check the order on the Levels tab.",
  fr="Le lien ne contient pas d’ordre. Mentor répartit les points arbre par arbre, de haut en bas ; vérifiez l’ordre dans l’onglet Niveaux.",
  es="El enlace no tiene orden. Mentor reparte los puntos árbol por árbol de arriba abajo; revisa el orden en la pestaña Niveles.",
  pt="O link não tem ordem. O Mentor distribui os pontos árvore por árvore, de cima para baixo; confira a ordem na aba Níveis.",
  ru="В ссылке нет порядка. Mentor распределяет очки по деревьям сверху вниз; проверьте порядок на вкладке «Уровни».",
  note="Tab name must match TAB_LEVELS.")

T("LINK_ORDER_PARTIAL",
  de="Die Reihenfolge im Link ist unvollständig. Die restlichen Punkte verteilt Mentor Baum für Baum von oben nach unten.",
  en="The order in the link is incomplete. Mentor spends the remaining points tree by tree from top to bottom.",
  fr="L’ordre du lien est incomplet. Mentor répartit les points restants arbre par arbre, de haut en bas.",
  es="El orden del enlace está incompleto. Mentor reparte los puntos restantes árbol por árbol de arriba abajo.",
  pt="A ordem no link está incompleta. O Mentor distribui os pontos restantes árvore por árvore, de cima para baixo.",
  ru="Порядок в ссылке неполный. Оставшиеся очки Mentor распределяет по деревьям сверху вниз.")

T("LINK_BASE",
  de="Lehrer, Makros, Tipps und Notizen bleiben aus „%s“.",
  en="Trainer, macros, tips and notes stay from \"%s\".",
  fr="Maître, macros, conseils et notes restent ceux de « %s ».",
  es="Instructor, macros, consejos y notas se mantienen de \"%s\".",
  pt="Instrutor, macros, dicas e notas continuam de \"%s\".",
  ru="Наставник, макросы, советы и заметки остаются из «%s».")

T("LINK_NO_BASE",
  de="Für diese Klasse gibt es keinen Guide. Der neue Guide enthält nur die Talente.",
  en="There is no guide for this class. The new guide only has the talents.",
  fr="Il n’y a pas de guide pour cette classe. Le nouveau guide ne contient que les talents.",
  es="No hay guía para esta clase. La nueva guía solo contiene los talentos.",
  pt="Não há guia para esta classe. O novo guia contém apenas os talentos.",
  ru="Для этого класса нет руководства. Новое руководство содержит только таланты.")

T("IMPORT_ERR_link_bad",
  de="Das ist kein Talent-Link von talentsforever.com. Kopiere den Link aus der Adresszeile der Seite.",
  en="This is not a talentsforever.com talent link. Copy the link from the page's address bar.",
  fr="Ce n’est pas un lien de talents talentsforever.com. Copiez le lien depuis la barre d’adresse de la page.",
  es="No es un enlace de talentos de talentsforever.com. Copia el enlace de la barra de direcciones de la página.",
  pt="Este não é um link de talentos do talentsforever.com. Copie o link da barra de endereço da página.",
  ru="Это не ссылка на таланты talentsforever.com. Скопируйте ссылку из адресной строки страницы.")

T("IMPORT_ERR_link_class",
  de="Der Link nennt keine bekannte Klasse.",
  en="The link does not name a known class.",
  fr="Le lien ne contient aucune classe connue.",
  es="El enlace no indica una clase conocida.",
  pt="O link não indica uma classe conhecida.",
  ru="В ссылке нет известного класса.")

T("IMPORT_ERR_link_oldVersion",
  de="Der Link stammt von älteren Talentbäumen. Öffne ihn auf talentsforever.com und kopiere den Link danach neu aus der Adresszeile.",
  en="The link was made for older talent trees. Open it on talentsforever.com, then copy the link again from the address bar.",
  fr="Le lien a été créé pour d’anciens arbres de talents. Ouvrez-le sur talentsforever.com, puis recopiez le lien depuis la barre d’adresse.",
  es="El enlace es de árboles de talentos antiguos. Ábrelo en talentsforever.com y vuelve a copiar el enlace de la barra de direcciones.",
  pt="O link é de árvores de talentos antigas. Abra-o no talentsforever.com e copie o link novamente da barra de endereço.",
  ru="Ссылка создана для старых деревьев талантов. Откройте её на talentsforever.com и снова скопируйте ссылку из адресной строки.")

T("IMPORT_ERR_link_tooMany",
  de="Der Link verteilt mehr als 51 Talentpunkte.",
  en="The link spends more than 51 talent points.",
  fr="Le lien répartit plus de 51 points de talent.",
  es="El enlace reparte más de 51 puntos de talento.",
  pt="O link distribui mais de 51 pontos de talento.",
  ru="В ссылке распределено больше 51 очка талантов.")

T("IMPORT_ERR_link_empty",
  de="Im Link ist kein Talentpunkt verteilt.",
  en="The link has no talent points spent.",
  fr="Le lien ne contient aucun point de talent.",
  es="El enlace no tiene puntos de talento asignados.",
  pt="O link não tem pontos de talento distribuídos.",
  ru="В ссылке не распределено ни одного очка талантов.")

T("IMPORT_ERR_link_combat",
  de="Im Kampf kann Mentor die Talentdaten nicht laden. Versuch es nach dem Kampf noch einmal.",
  en="Mentor cannot load the talent data in combat. Try again after combat.",
  fr="Mentor ne peut pas charger les données de talents en combat. Réessayez après le combat.",
  es="Mentor no puede cargar los datos de talentos en combate. Inténtalo de nuevo tras el combate.",
  pt="O Mentor não consegue carregar os dados de talentos em combate. Tente de novo depois do combate.",
  ru="В бою Mentor не может загрузить данные талантов. Повторите после боя.")

T("IMPORT_ERR_link_data",
  de="Die Talentdaten fehlen. Ist das Addon „Mentor Forever – Daten“ installiert und aktiv?",
  en="The talent data is missing. Is the addon \"Mentor Forever – Data\" installed and enabled?",
  fr="Les données de talents sont absentes. L’addon « Mentor Forever – Data » est-il installé et activé ?",
  es="Faltan los datos de talentos. ¿Está instalado y activado el addon «Mentor Forever – Data»?",
  esMX="Faltan los datos de talentos. ¿Está instalado y activado el accesorio «Mentor Forever – Data»?",
  pt="Os dados de talentos estão faltando. O addon \"Mentor Forever – Data\" está instalado e ativado?",
  ru="Нет данных о талантах. Модификация «Mentor Forever – Data» установлена и включена?",
  uses=["ADDON_LIST"], note="Like TRAINER_ERR_DATA.")

T("IMPORT_ERR_link_noTalents",
  de="Für diese Klasse fehlen im Datenmodul die Talentbäume. Bitte Mentor Forever aktualisieren.",
  en="The data module has no talent trees for this class. Please update Mentor Forever.",
  fr="Le module de données ne contient pas les arbres de talents de cette classe. Veuillez mettre Mentor Forever à jour.",
  es="Al módulo de datos le faltan los árboles de talentos de esta clase. Actualiza Mentor Forever.",
  pt="O módulo de dados não tem as árvores de talentos desta classe. Atualize o Mentor Forever.",
  ru="В модуле данных нет деревьев талантов этого класса. Обновите Mentor Forever.")

T("IMPORT_ERR_race",
  de="%s: unbekanntes Volk „%s“ (erlaubt: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE). Der Eintrag wird bei keinem Volk gezeigt.",
  en="%s: unknown race \"%s\" (allowed: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE). The entry is not shown for any race.",
  fr="%s : peuple inconnu « %s » (autorisés : HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE). L’entrée n’est affichée pour aucun peuple.",
  es="%s: raza desconocida \"%s\" (permitidas: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE). La entrada no se muestra para ninguna raza.",
  pt="%s: raça desconhecida \"%s\" (permitidas: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE). A entrada não é mostrada para nenhuma raça.",
  ru="%s: неизвестная раса «%s» (допустимо: HUMAN, DWARF, NIGHTELF, GNOME, ORC, UNDEAD, TAUREN, TROLL, SKYBORNE). Запись не показывается ни для одной расы.")

T("IMPORT_ERR_wowhead",
  de="„wowhead“ ist kein Wowhead-Link (wird ignoriert).",
  en="\"wowhead\" is not a Wowhead link (ignored).",
  fr="« wowhead » n’est pas un lien Wowhead (ignoré).",
  es="\"wowhead\" no es un enlace de Wowhead (se ignora).",
  pt="\"wowhead\" não é um link do Wowhead (ignorado).",
  ru="«wowhead» не является ссылкой Wowhead (пропущено).")

# ---------------------------------------------------------------------------
section("Core: feedback (Core/Feedback.lua, UI/Feedback.lua)")

T("FEEDBACK_BUTTON",
  de="Feedback", en="Feedback", fr="Commentaires", es="Comentarios", pt="Comentários",
  ru="Отзыв", uses=["HELPFRAME_SUGGESTION_BUTTON_DESCRIPTION"],
  note="Button in the window and in the options. Word as in Blizzard's description 'Vorschläge sowie Feedback'.")

T("FEEDBACK_TITLE",
  de="Mentor Forever – Feedback", en="Mentor Forever – Feedback", fr="Mentor Forever – Commentaires",
  es="Mentor Forever – Comentarios", pt="Mentor Forever – Comentários", ru="Mentor Forever – Отзыв",
  note="Must match FEEDBACK_BUTTON.")

T("FEEDBACK_TOOLTIP",
  de="Fehler melden, Ideen oder Lob schicken.",
  en="Report a bug, send an idea or praise.",
  fr="Signaler un bug, envoyer une idée ou un compliment.",
  es="Informar de un error, enviar una idea o un elogio.",
  pt="Comunicar um erro, enviar uma ideia ou um elogio.",
  ru="Сообщить об ошибке, предложить идею или похвалить.",
  uses=["BUG_BUTTON", "HELPFRAME_BUG_BUTTON_DESCRIPTION"])

T("FEEDBACK_INTRO",
  de="Das Spiel kann keine Links öffnen. Markiere einen Link, kopiere ihn mit Strg+C (am Mac Cmd+C) und füge ihn im Browser ein.",
  en="The game cannot open links. Select a link, copy it with Ctrl+C (Cmd+C on Mac) and paste it into your browser.",
  fr="Le jeu ne peut pas ouvrir de liens. Sélectionnez un lien, copiez-le avec Ctrl+C (Cmd+C sur Mac) et collez-le dans votre navigateur.",
  es="El juego no puede abrir enlaces. Selecciona un enlace, cópialo con Ctrl+C (Cmd+C en Mac) y pégalo en tu navegador.",
  pt="O jogo não consegue abrir links. Selecione um link, copie-o com Ctrl+C (Cmd+C no Mac) e cole-o no seu navegador.",
  ru="Игра не умеет открывать ссылки. Выделите ссылку, скопируйте ее (Ctrl+C, на Mac Cmd+C) и вставьте в браузер.",
  uses=["MENU_EDIT_COPY"], note="Shortcut as in COPY_HINT.")

T("FEEDBACK_FORM",
  de="Formular (ohne Anmeldung)", en="Form (no sign-in needed)", fr="Formulaire (sans connexion)",
  es="Formulario (sin iniciar sesión)", pt="Formulário (sem login)", ru="Форма (без входа в аккаунт)")

T("FEEDBACK_FORM_MISSING",
  de="Das Formular ist noch nicht eingerichtet. Nutze bis dahin bitte GitHub.",
  en="The form is not set up yet. Please use GitHub until then.",
  fr="Le formulaire n’est pas encore prêt. Utilisez GitHub en attendant.",
  es="El formulario aún no está listo. Mientras tanto, usa GitHub.",
  pt="O formulário ainda não está pronto. Até lá, use o GitHub.",
  ru="Форма еще не готова. Пока используйте GitHub.")

T("FEEDBACK_GITHUB",
  de="GitHub (mit GitHub-Konto)", en="GitHub (with a GitHub account)", fr="GitHub (avec un compte GitHub)",
  es="GitHub (con una cuenta de GitHub)", pt="GitHub (com uma conta do GitHub)", ru="GitHub (нужен аккаунт GitHub)")

T("FEEDBACK_INFO",
  de="Infoblock: Version, Klasse, Stufe, Volk, Sprache und Guide, keine Charakternamen",
  en="Info block: version, class, level, race, language and guide, no character names",
  fr="Bloc d’infos : version, classe, niveau, race, langue et guide, sans noms de personnage",
  es="Bloque de información: versión, clase, nivel, raza, idioma y guía, sin nombres de personaje",
  pt="Bloco de informações: versão, classe, nível, raça, idioma e guia, sem nomes de personagem",
  ru="Блок сведений: версия, класс, уровень, раса, язык и руководство, без имен персонажей",
  uses=["VERSION", "CLASS", "GUILD_RECRUITMENT_LEVEL", "RACE", "LANGUAGE"])

T("FEEDBACK_INFO_PASTE",
  de="Füge ihn bei einem Fehler ins Formular oder Issue ein. So können wir den Fehler nachvollziehen.",
  en="If you report a bug, paste it into the form or issue. It helps us reproduce the bug.",
  fr="Si vous signalez un bug, collez-le dans le formulaire ou le ticket. Cela nous aide à reproduire le bug.",
  es="Si informas de un error, pégalo en el formulario o en la incidencia. Así podemos reproducir el error.",
  pt="Se for comunicar um erro, cole-o no formulário ou no issue. Assim conseguimos reproduzir o erro.",
  ru="Если сообщаете об ошибке, вставьте его в форму или issue. Так мы сможем воспроизвести ошибку.",
  uses=["BUG_BUTTON"])

T("FEEDBACK_INFO_IN_LINK",
  de="Im Formular-Link steckt er schon. Für GitHub markiere und kopiere ihn hier.",
  en="The form link already contains it. For GitHub, select and copy it here.",
  fr="Le lien du formulaire le contient déjà. Pour GitHub, sélectionnez-le et copiez-le ici.",
  es="El enlace del formulario ya lo incluye. Para GitHub, selecciónalo y cópialo aquí.",
  pt="O link do formulário já o inclui. Para o GitHub, selecione e copie-o aqui.",
  ru="Ссылка на форму уже содержит его. Для GitHub выделите и скопируйте его здесь.",
  uses=["MENU_EDIT_COPY"])

# ---------------------------------------------------------------------------
section("Core: playstyle, rotation, stats, gear (1.7.0, UI/Playstyle.lua)")

T("WINDOW_TAB_PLAYSTYLE",
  de="Spielweise", en="Playstyle", fr="Style de jeu", es="Estilo", pt="Estilo", ru="Стиль игры",
  note="Tab title; short, the window has up to six tabs.")

T("PLAYSTYLE_NONE",
  de="Dieser Guide hat noch keine Spielweise", en="This guide has no playstyle yet",
  fr="Ce guide n’a pas encore de style de jeu", es="Esta guía aún no tiene estilo de juego",
  pt="Este guia ainda não tem estilo de jogo", ru="В этом руководстве пока нет стиля игры")

T("PLAYSTYLE_NONE_HINT",
  de="Rotation, Werte und Ausrüstung kommen aus dem Guide. Eingebaute Guides haben sie; bei importierten Guides fragt der Ersteller sie mit dem KI-Prompt dazu an.",
  en="Rotation, stats and gear come from the guide. Built-in guides have them; for imported guides the author can add them with the AI prompt.",
  fr="La rotation, les caractéristiques et l’équipement viennent du guide. Les guides intégrés les ont ; pour un guide importé, son auteur peut les ajouter avec le prompt IA.",
  es="La rotación, los atributos y el equipo vienen de la guía. Las guías integradas los tienen; en las importadas, su autor puede añadirlos con el prompt de IA.",
  pt="Rotação, atributos e equipamento vêm do guia. Os guias embutidos já os têm; nos importados, o autor pode adicioná-los com o prompt de IA.",
  ru="Ротация, характеристики и снаряжение берутся из руководства. Во встроенных они есть; в импортированных автор может добавить их через запрос к ИИ.")

T("PLAYSTYLE_ABOUT",
  de="So spielst du", en="How you play", fr="Comment jouer", es="Cómo se juega", pt="Como jogar",
  ru="Как играть")

T("PLAYSTYLE_ROTATION",
  de="Rotation und Prioritäten", en="Rotation and priorities", fr="Rotation et priorités",
  es="Rotación y prioridades", pt="Rotação e prioridades", ru="Ротация и приоритеты")

T("PLAYSTYLE_NOW",
  de="jetzt", en="now", fr="maintenant", es="ahora", pt="agora", ru="сейчас",
  note="Marks the rotation and stat entry for the player's level.")

T("PLAYSTYLE_STATS",
  de="Werte-Reihenfolge", en="Stat priority", fr="Priorité des caractéristiques", es="Prioridad de atributos",
  pt="Prioridade de atributos", ru="Приоритет характеристик",
  uses=["STAT_CATEGORY_ATTRIBUTES"])

T("PLAYSTYLE_FROM_LEVEL",
  de="Ab Stufe %d", en="From level %d", fr="À partir du niveau %d", es="Desde el nivel %d", pt="A partir do nível %d",
  ru="С %d-го уровня")

T("PLAYSTYLE_GEAR",
  de="Ausrüstung: %s (%d/%d angelegt)", en="Gear: %s (%d/%d worn)", fr="Équipement : %s (%d/%d porté)",
  es="Equipo: %s (%d/%d puesto)", pt="Equipamento: %s (%d/%d equipado)", ru="Снаряжение: %s (надето %d/%d)",
  note="%s = group title, %d = items worn, %d = items in the group.")

T("PLAYSTYLE_GEAR_LATER",
  de="Gilt ab Stufe %d", en="Applies from level %d", fr="S’applique à partir du niveau %d",
  es="Se aplica desde el nivel %d", pt="Vale a partir do nível %d", ru="Действует с %d-го уровня")

T("PLAYSTYLE_GEAR_NOW",
  de="Das ist deine Ausrüstung für jetzt", en="This is your gear for now", fr="Voici votre équipement actuel",
  es="Este es tu equipo para ahora", pt="Este é o seu equipamento para agora", ru="Это ваше снаряжение на сейчас")

T("PLAYSTYLE_GEAR_HINT",
  de="Gold: angelegt · Silber: Alternative oder Gleichwertiges angelegt · Grün: in der Tasche oder Bank, anlegen · Orange: fehlt noch. Umschalt-Klick verlinkt im Chat, Strg-Klick zeigt das Teil in der Anprobe.",
  en="Gold: worn · Silver: alternative or something as good worn · Green: in your bags or bank, put it on · Orange: still missing. Shift-click links it in chat, Ctrl-click shows it in the dressing room.",
  fr="Or : porté · Argent : alternative ou équivalent porté · Vert : dans vos sacs ou à la banque, à équiper · Orange : manquant. Maj-clic pour le lier dans la discussion, Ctrl-clic pour l’essayer dans la cabine d’essayage.",
  es="Oro: puesto · Plata: alternativa o algo igual puesto · Verde: en tus bolsas o en el banco, póntelo · Naranja: aún falta. Mayús-clic lo enlaza en el chat, Ctrl-clic lo muestra en el probador.",
  pt="Dourado: equipado · Prateado: alternativa ou algo igual equipado · Verde: nas bolsas ou no banco, equipe · Laranja: ainda falta. Shift-clique cria o link no bate-papo, Ctrl-clique mostra no provador.",
  ru="Золото: надето · Серебро: надета замена или не хуже · Зеленый: в сумках или банке, наденьте · Оранжевый: еще нет. Shift-щелчок — ссылка в чат, Ctrl-щелчок — примерочная.",
  uses=["DRESSUP_FRAME"], check=["fr", "es", "pt", "ru"],
  note="Colours of the gear rows. Dressing room: name of the game's DressUpFrame.")

T("PLAYSTYLE_SOURCES_HEADER",
  de="Quellen", en="Sources", fr="Sources", es="Fuentes", pt="Fontes", ru="Источники")

T("PLAYSTYLE_SOURCES",
  de="Rotation, Werte und Ausrüstung stammen aus diesen Guide-Seiten und wurden an WoW Forever angepasst. Teile mit dem Vermerk „eigene Ableitung“ sind aus Spieldaten abgeleitet, weil es dafür keine guten Quellen gab.",
  en="Rotation, stats and gear come from these guide sites and were adapted to WoW Forever. Items marked “own derivation” were derived from game data because there were no good sources for them.",
  fr="La rotation, les caractéristiques et l’équipement viennent de ces sites de guides et ont été adaptés à WoW Forever. Les objets marqués « déduction propre » ont été déduits des données du jeu, faute de bonnes sources.",
  es="La rotación, los atributos y el equipo provienen de estas webs de guías y se adaptaron a WoW Forever. Los objetos marcados como «deducción propia» se dedujeron de los datos del juego porque no había buenas fuentes.",
  pt="Rotação, atributos e equipamento vêm destes sites de guias e foram adaptados ao WoW Forever. Itens marcados como “dedução própria” foram deduzidos dos dados do jogo por falta de boas fontes.",
  ru="Ротация, характеристики и снаряжение взяты с этих сайтов с руководствами и адаптированы под WoW Forever. Предметы с пометкой «собственный вывод» выведены из игровых данных, потому что хороших источников не было.")

T("GEAR_STATE_EQUIPPED", gs="EQUIPPED")

T("GEAR_STATE_ALT",
  de="Alternative angelegt", en="Alternative worn", fr="Alternative portée", es="Alternativa puesta",
  pt="Alternativa equipada", ru="Надета замена")

T("GEAR_STATE_BAGS",
  de="In Tasche oder Bank: anlegen", en="In your bags or bank: put it on", fr="Dans vos sacs ou à la banque : à équiper",
  es="En tus bolsas o en el banco: póntelo", pt="Nas bolsas ou no banco: equipe", ru="В сумках или банке: наденьте")

T("GEAR_STATE_MISSING",
  de="Fehlt noch", en="Still missing", fr="Manquant", es="Aún falta", pt="Ainda falta", ru="Еще нет")

T("GEAR_STATE_BETTER",
  de="Du trägst schon Gleichwertiges oder Besseres", en="You already wear something as good or better",
  fr="Vous portez déjà un équivalent ou mieux", es="Ya llevas algo igual o mejor", pt="Você já usa algo igual ou melhor",
  ru="Уже надето не хуже", check=["fr", "es", "pt", "ru"],
  note="Gear row: the worn item has at least the item level of the recommendation; “: <item name>” follows.")

T("GEAR_CRAFT_BUY",
  de="Hergestellt: Ohne den Beruf bekommst du es von einem Handwerker oder im Auktionshaus.",
  en="Crafted: without the profession, get it from a crafter or the auction house.",
  fr="Fabriqué : sans le métier, obtenez-le auprès d’un artisan ou à l’hôtel des ventes.",
  es="Fabricado: sin la profesión, consíguelo de un artesano o en la casa de subastas.",
  pt="Fabricado: sem a profissão, consiga com um artesão ou na casa de leilões.",
  ru="Создается профессией: без нее возьмите у ремесленника или на аукционе.", check=["fr", "es", "pt", "ru"],
  note="Gear row of a crafted item the player does not have: the profession is a source, not a requirement.")

T("GEAR_ALTERNATIVES",
  de="Alternativen: %s", en="Alternatives: %s", fr="Alternatives : %s", es="Alternativas: %s", pt="Alternativas: %s",
  ru="Замены: %s")

T("GEAR_DERIVED",
  de="Eigene Ableitung aus Spieldaten (keine gute Quelle gefunden)",
  en="Own derivation from game data (no good source found)",
  fr="Déduction propre à partir des données du jeu (aucune bonne source trouvée)",
  es="Deducción propia a partir de los datos del juego (no se encontró una buena fuente)",
  pt="Dedução própria a partir dos dados do jogo (nenhuma boa fonte encontrada)",
  ru="Собственный вывод из игровых данных (хорошего источника не нашлось)")

T("GEAR_TOOLTIP_SLOT",
  de="Mentor empfiehlt hier:", en="Mentor recommends here:", fr="Mentor recommande ici :", es="Mentor recomienda aquí:",
  pt="O Mentor recomenda aqui:", ru="Mentor рекомендует сюда:")

T("GEAR_TOOLTIP_BETTER",
  de="Du trägst hier schon Gleichwertiges oder Besseres als die Empfehlung.",
  en="What you wear here is as good as the recommendation or better.",
  fr="Ce que vous portez ici vaut la recommandation ou mieux.",
  es="Lo que llevas aquí es igual o mejor que la recomendación.",
  pt="O que você usa aqui é igual ou melhor que a recomendação.",
  ru="Надетый здесь предмет не хуже рекомендации.", check=["fr", "es", "pt", "ru"],
  note="Character slot tooltip when the worn item has at least the item level of every recommendation.")

T("GEAR_TOOLTIP_RECOMMENDED",
  de="Guide-Empfehlung: %s", en="Guide recommendation: %s", fr="Recommandation du guide : %s",
  es="Recomendación de la guía: %s", pt="Recomendação do guia: %s", ru="Совет руководства: %s",
  check=["fr", "es", "pt", "ru"], note="%s = item names, below GEAR_TOOLTIP_BETTER.")

T("GEAR_TOOLTIP_BIS",
  de="empfohlen für %s (%s)", en="recommended for %s (%s)", fr="recommandé pour %s (%s)", es="recomendado para %s (%s)",
  pt="recomendado para %s (%s)", ru="рекомендуется: %s (%s)",
  note="%s = slot, %s = gear group, e.g. “recommended for Head (Pre-raid)”.")

T("GEAR_TOOLTIP_ALT",
  de="Alternative für %s (%s)", en="alternative for %s (%s)", fr="alternative pour %s (%s)",
  es="alternativa para %s (%s)", pt="alternativa para %s (%s)", ru="замена: %s (%s)")

T("GEAR_BADGE_HINT",
  de="Die Häkchen an den Plätzen zeigen, was der Guide empfiehlt. Klick öffnet die Spielweise.",
  en="The marks on the slots show what the guide recommends. Click to open the playstyle.",
  fr="Les marques sur les emplacements montrent ce que recommande le guide. Cliquez pour ouvrir le style de jeu.",
  es="Las marcas en las ranuras muestran lo que recomienda la guía. Haz clic para abrir el estilo de juego.",
  pt="As marcas nos espaços mostram o que o guia recomenda. Clique para abrir o estilo de jogo.",
  ru="Значки на ячейках показывают, что советует руководство. Щелкните, чтобы открыть стиль игры.")

T("GEAR_CHAT_NEW",
  de="%s liegt in deiner Tasche und ist für %s empfohlen. Leg es an!",
  en="%s is in your bags and recommended for %s. Put it on!",
  fr="%s est dans vos sacs et recommandé pour %s. Équipez-le !",
  es="%s está en tus bolsas y se recomienda para %s. ¡Póntelo!",
  pt="%s está nas suas bolsas e é recomendado para %s. Equipe!",
  ru="%s лежит в сумке и рекомендуется для ячейки «%s». Наденьте!",
  note="%s = item link, %s = slot.")

T("SETTINGS_GEAR_HINTS",
  de="Empfohlene Ausrüstung im Charakterfenster, in Tooltips und im Chat zeigen",
  en="Show recommended gear in the character frame, tooltips and chat",
  fr="Afficher l’équipement recommandé dans la fenêtre du personnage, les infobulles et la discussion",
  es="Mostrar el equipo recomendado en la ventana de personaje, los tooltips y el chat",
  pt="Mostrar o equipamento recomendado na janela do personagem, nas dicas e no bate-papo",
  ru="Показывать рекомендуемое снаряжение в окне персонажа, подсказках и чате",
  uses=["CHARACTER_INFO"])

T("GEAR_HOW_DROP", gs="BATTLE_PET_SOURCE_1")
T("GEAR_HOW_QUEST", gs="TRANSMOG_SOURCE_2")
T("GEAR_HOW_CRAFT", gs="TRANSMOG_SOURCE_6")
T("GEAR_HOW_VENDOR", gs="TRANSMOG_SOURCE_3")
T("GEAR_HOW_REPUTATION", gs="REPUTATION")
T("GEAR_HOW_WORLD", gs="TRANSMOG_SOURCE_4")
T("GEAR_HOW_PVP", gs="PVP")

T("SLOT_HEAD", gs="INVTYPE_HEAD")
T("SLOT_NECK", gs="INVTYPE_NECK")
T("SLOT_SHOULDER", gs="INVTYPE_SHOULDER")
T("SLOT_BACK", gs="INVTYPE_CLOAK")
T("SLOT_CHEST", gs="INVTYPE_CHEST")
T("SLOT_WRIST", gs="INVTYPE_WRIST")
T("SLOT_HANDS", gs="INVTYPE_HAND")
T("SLOT_WAIST", gs="INVTYPE_WAIST")
T("SLOT_LEGS", gs="INVTYPE_LEGS")
T("SLOT_FEET", gs="INVTYPE_FEET")
T("SLOT_FINGER", gs="INVTYPE_FINGER")
T("SLOT_TRINKET", gs="INVTYPE_TRINKET")
T("SLOT_MAINHAND", gs="INVTYPE_WEAPONMAINHAND")
T("SLOT_OFFHAND", gs="INVTYPE_WEAPONOFFHAND")
T("SLOT_TWOHAND", gs="INVTYPE_2HWEAPON")
T("SLOT_SHIELD", gs="SHIELDSLOT")
T("SLOT_HOLDABLE", gs="INVTYPE_HOLDABLE")
T("SLOT_RANGED", gs="INVTYPE_RANGED")
T("SLOT_RELIC", gs="INVTYPE_RELIC")

T("STAT_STR", gs="SPELL_STAT1_NAME")
T("STAT_AGI", gs="SPELL_STAT2_NAME")
T("STAT_STA", gs="SPELL_STAT3_NAME")
T("STAT_INT", gs="SPELL_STAT4_NAME")
T("STAT_SPI", gs="SPELL_STAT5_NAME")
T("STAT_AP", gs="STAT_ATTACK_POWER")
T("STAT_RAP", gs="ITEM_MOD_RANGED_ATTACK_POWER_SHORT")
T("STAT_SP", gs="ITEM_MOD_SPELL_POWER_SHORT")
T("STAT_SPELLDMG", gs="STAT_SPELLDAMAGE")
T("STAT_HEAL", gs="STAT_SPELLHEALING")
T("STAT_HIT", gs="STAT_HIT_CHANCE")
T("STAT_SPELLHIT", gs="STAT_SPELL_HIT_CHANCE")
T("STAT_CRIT", gs="STAT_CRITICAL_STRIKE")
T("STAT_SPELLCRIT", gs="ITEM_MOD_CRIT_SPELL_RATING_SHORT")
T("STAT_HASTE", gs="STAT_HASTE")
T("STAT_MP5", gs="ITEM_MOD_MANA_REGENERATION_SHORT")
T("STAT_DEF", gs="ITEM_MOD_DEFENSE_SKILL_RATING_SHORT")
T("STAT_DODGE", gs="STAT_DODGE")
T("STAT_PARRY", gs="STAT_PARRY")
T("STAT_BLOCK", gs="STAT_BLOCK")
T("STAT_ARMOR", gs="STAT_ARMOR")
T("STAT_WEAPONDPS", gs="DAMAGE_PER_SECOND")
T("STAT_WEAPONSKILL", gs="STAT_CATEGORY_WEAPON_SKILLS")
T("STAT_FIRERES", gs="RESISTANCE2_NAME")
T("STAT_NATURERES", gs="RESISTANCE3_NAME")
T("STAT_FROSTRES", gs="RESISTANCE4_NAME")
T("STAT_SHADOWRES", gs="RESISTANCE5_NAME")
T("STAT_ARCANERES", gs="RESISTANCE6_NAME")

T("GUIDE_HOWTO_HEADER",
  de="So funktioniert der Guide", en="How the guide works", fr="Fonctionnement du guide", es="Cómo funciona la guía",
  pt="Como o guia funciona", ru="Как устроено руководство")

T("GUIDE_HOWTO_TITLE",
  de="Alles nach Stufen, Mentor hakt selbst ab", en="Everything by level, Mentor ticks things off itself",
  fr="Tout par niveau, Mentor coche tout seul", es="Todo por niveles, Mentor marca solo lo hecho",
  pt="Tudo por nível, o Mentor marca sozinho", ru="Все по уровням, Mentor сам отмечает сделанное")

T("GUIDE_HOWTO",
  de="„Jetzt“ zeigt, was auf deiner Stufe zu tun ist: Talentpunkt, Lehrer, Makros, Tipps. „Stufen“ ist das ganze Buch von 1 bis 60; was du verpasst hast, steht orange als Nachholen. „Spielweise“ erklärt, wie der Guide spielt: Rotation je Stufenabschnitt, Werte-Reihenfolge und empfohlene Ausrüstung, mit Häkchen im Charakterfenster. Mentor liest Talente, Zauber, Makros und Ausrüstung aus dem Spiel und hakt Erledigtes selbst ab. Rahmen: Gold erledigt, Grün jetzt, Orange nachholen, Silber optional, Rot überspringen, Grau später.",
  en="“Now” shows what to do at your level: talent point, trainer, macros, tips. “Levels” is the whole book from 1 to 60; anything you missed is orange as catch-up. “Playstyle” explains how the guide plays: rotation per level range, stat priority and recommended gear, with marks in the character frame. Mentor reads talents, spells, macros and gear from the game and ticks off what is done. Borders: gold done, green now, orange catch up, silver optional, red skip, grey later.",
  fr="« Maintenant » montre quoi faire à votre niveau : point de talent, maître, macros, conseils. « Niveaux » est le livre complet de 1 à 60 ; ce que vous avez manqué apparaît en orange à rattraper. « Style de jeu » explique comment joue le guide : rotation par tranche de niveaux, priorité des caractéristiques et équipement recommandé, avec des marques dans la fenêtre du personnage. Mentor lit talents, sorts, macros et équipement dans le jeu et coche ce qui est fait. Cadres : or fait, vert maintenant, orange à rattraper, argent facultatif, rouge à ignorer, gris plus tard.",
  es="«Ahora» muestra qué hacer en tu nivel: punto de talento, instructor, macros, consejos. «Niveles» es el libro completo del 1 al 60; lo que te saltaste aparece en naranja para recuperarlo. «Estilo» explica cómo juega la guía: rotación por tramo de niveles, prioridad de atributos y equipo recomendado, con marcas en la ventana de personaje. Mentor lee talentos, hechizos, macros y equipo del juego y marca solo lo hecho. Marcos: oro hecho, verde ahora, naranja recuperar, plata opcional, rojo omitir, gris más tarde.",
  pt="“Agora” mostra o que fazer no seu nível: ponto de talento, instrutor, macros, dicas. “Níveis” é o livro completo do 1 ao 60; o que você perdeu aparece em laranja para recuperar. “Estilo” explica como o guia joga: rotação por faixa de níveis, prioridade de atributos e equipamento recomendado, com marcas na janela do personagem. O Mentor lê talentos, feitiços, macros e equipamento do jogo e marca sozinho o que foi feito. Molduras: dourado feito, verde agora, laranja recuperar, prateado opcional, vermelho pular, cinza depois.",
  ru="«Сейчас» показывает, что делать на вашем уровне: очко талантов, учитель, макросы, советы. «Уровни» — вся книга с 1 по 60; пропущенное помечено оранжевым. «Стиль игры» объясняет, как играет руководство: ротация по диапазонам уровней, приоритет характеристик и рекомендуемое снаряжение со значками в окне персонажа. Mentor читает таланты, заклинания, макросы и снаряжение из игры и сам отмечает сделанное. Рамки: золото — готово, зеленый — сейчас, оранжевый — наверстать, серебро — по желанию, красный — пропустить, серый — позже.",
  note="Tab names must match WINDOW_TAB_NOW, WINDOW_TAB_LEVELS and WINDOW_TAB_PLAYSTYLE in each language.")

T("IMPORT_ERR_badValue",
  de="%s: unbekannter Wert „%s“.", en="%s: unknown value “%s”.", fr="%s : valeur inconnue « %s ».",
  es="%s: valor desconocido «%s».", pt="%s: valor desconhecido “%s”.", ru="%s: неизвестное значение «%s».",
  note="%s = place in the guide such as playstyle.stats[1].order, %s = the value.")

# ---------------------------------------------------------------------------
section("Core: class quests (Core/ClassQuests.lua)")

T("WINDOW_TAB_QUESTS", gs="QUESTS_LABEL",
  note="Tab name, keep it short (about 80 pixels).")

T("CLASSQUEST_TITLE",
  de="Klassenquests", en="Class quests", fr="Quêtes de classe", es="Misiones de clase",
  pt="Missões de classe", ru="Классовые задания",
  uses=["QUESTS_LABEL", "CLASS"])

T("CLASSQUEST_INTRO",
  de="Die Questreihen deiner Klasse nach Stufe, Schritt für Schritt. Den Fortschritt liest Mentor aus deinem Questlog. „Ziel setzen“ markiert, wohin du als Nächstes musst.",
  en="Your class's quest lines by level, step by step. Mentor reads your progress from your quest log. “Set waypoint” marks where you need to go next.",
  fr="Les suites de quêtes de votre classe par niveau, étape par étape. Mentor lit votre progression dans votre journal des quêtes. « Destination » marque où aller ensuite.",
  es="Las cadenas de misiones de tu clase por nivel, paso a paso. Mentor lee tu progreso en tu registro de misiones. «Marcar destino» marca adónde ir después.",
  pt="As sequências de missões da sua classe por nível, passo a passo. O Mentor lê o seu progresso no seu registro de missões. “Marcar destino” marca para onde ir em seguida.",
  ru="Цепочки заданий вашего класса по уровням, шаг за шагом. Mentor берет прогресс из вашего журнала заданий. «Отметить цель» показывает, куда идти дальше.",
  uses=["QUEST_LOG", "MAP_PIN"])

T("CLASSQUEST_NONE",
  de="Für deine Klasse und dein Volk sind noch keine Klassenquests hinterlegt.",
  en="There are no class quests for your class and race yet.",
  fr="Aucune quête de classe n’est encore enregistrée pour votre classe et votre race.",
  es="Todavía no hay misiones de clase para tu clase y raza.",
  pt="Ainda não há missões de classe para a sua classe e raça.",
  ru="Для вашего класса и расы классовых заданий пока нет.",
  uses=["CLASS", "RACE"])

T("CLASSQUEST_HEADER",
  de="Stufe %d · %s", en="Level %d · %s", fr="Niveau %d · %s", es="Nivel %d · %s", pt="Nível %d · %s",
  ru="%d-й уровень · %s",
  uses=["UNIT_LEVEL_TEMPLATE"], note="%d = level, %s = quest name from the game.")

T("CLASSQUEST_FROM_LEVEL",
  de="Ab Stufe %d", en="From level %d", fr="À partir du niveau %d", es="Desde el nivel %d",
  pt="A partir do nível %d", ru="С %d-го уровня",
  uses=["UNIT_LEVEL_TEMPLATE"])

T("CLASSQUEST_ACCEPT",
  de="Annehmen bei %s", en="Accept from %s", fr="À accepter auprès de %s", es="Acéptala de %s",
  pt="Aceite com %s", ru="Взять у NPC: %s",
  note="%s = NPC name from the game.")

T("CLASSQUEST_TALK",
  de="Sprich mit %s", en="Talk to %s", fr="Parlez à %s", es="Habla con %s", pt="Fale com %s",
  ru="Поговорите: %s",
  note="%s = NPC name from the game.")

T("CLASSQUEST_TURNIN",
  de="Abgeben bei %s", en="Turn in to %s", fr="À rendre à %s", es="Entrégala a %s", pt="Entregue para %s",
  ru="Сдать задание: %s",
  uses=["TURN_IN_QUEST"], note="%s = NPC name from the game.")

T("CLASSQUEST_TAME",
  de="Zähme: %s", en="Tame: %s", fr="Domptez : %s", es="Doma: %s", pt="Dome: %s", ru="Приручите: %s",
  uses=["TAMEABLE"], note="%s = beast name from the game.")

T("CLASSQUEST_ITEMS",
  de="Besorge: %s", en="Get: %s", fr="Obtenez : %s", es="Consigue: %s", pt="Obtenha: %s", ru="Добудьте: %s",
  uses=["ITEMS"], note="%s = list of items, e.g. 2 × name.")

T("CLASSQUEST_ITEM_COUNT",
  de="%d × %s", en="%d × %s", fr="%d × %s", es="%d × %s", pt="%d × %s", ru="%d × %s",
  note="%d = count, %s = item name from the game.")

T("CLASSQUEST_ITEM_ID",
  de="Gegenstand %d", en="Item %d", fr="Objet %d", es="Objeto %d", pt="Item %d", ru="Предмет %d",
  uses=["ITEMS"], note="Shown until the game has loaded the item name; %d = item ID.")

T("CLASSQUEST_KILL",
  de="Besiege die Ziele, die dein Questlog nennt.",
  en="Defeat the targets your quest log names.",
  fr="Vainquez les cibles indiquées dans votre journal des quêtes.",
  es="Derrota a los objetivos que indica tu registro de misiones.",
  pt="Derrote os alvos indicados no seu registro de missões.",
  ru="Победите цели, указанные в журнале заданий.",
  uses=["QUEST_LOG"])

T("CLASSQUEST_START_ITEM",
  de="Beginnt mit dem Gegenstand %s.", en="Starts with the item %s.", fr="Commence avec l’objet %s.",
  es="Empieza con el objeto %s.", pt="Começa com o item %s.", ru="Начинается с предмета: %s.",
  uses=["ITEMS"], note="%s = item name from the game.")

T("CLASSQUEST_FROM_TRAINER",
  de="Die Quest gibt es bei den Lehrern deiner Klasse.",
  en="Your class trainers give this quest.",
  fr="Les maîtres de votre classe donnent cette quête.",
  es="Los instructores de tu clase dan esta misión.",
  pt="Os instrutores da sua classe dão esta missão.",
  ru="Это задание дают учителя вашего класса.",
  uses=["CLASS"])

T("CLASSQUEST_DUNGEON",
  de="Ein Schritt führt in einen Dungeon.", en="One step takes you into a dungeon.",
  fr="Une étape vous mène dans un donjon.", es="Un paso te lleva a una mazmorra.",
  esMX="Un paso te lleva a un calabozo.", pt="Uma etapa leva você a uma masmorra.",
  ru="Один из этапов проходит в подземелье.",
  uses=["LFG_TYPE_DUNGEON"])

T("CLASSQUEST_REWARDS",
  de="Belohnungen zur Wahl: %s", en="Rewards to choose from: %s", fr="Récompenses au choix : %s",
  es="Recompensas a elegir: %s", pt="Recompensas à escolha: %s", ru="Награды на выбор: %s",
  uses=["REWARDS"], note="%s = item names from the game.")

T("CLASSQUEST_DONE", gs="QUEST_COMPLETE")

T("CLASSQUEST_FINISHED", gs="GOAL_COMPLETED", note="Header above the finished quest lines.")

T("CLASSQUEST_CHAIN_DONE",
  de="Alle Schritte erledigt (Stufe %d).", en="All steps done (level %d).",
  fr="Toutes les étapes sont faites (niveau %d).", es="Todos los pasos hechos (nivel %d).",
  pt="Todas as etapas concluídas (nível %d).", ru="Все этапы пройдены (%d-й уровень).",
  uses=["UNIT_LEVEL_TEMPLATE"])

T("CLASSQUEST_CLOSED",
  de="Noch nicht spielbar: Der nötige Schlachtzug ist in WoW Forever noch nicht geöffnet (Stand %s).",
  en="Not playable yet: the raid it needs is not open in WoW Forever yet (as of %s).",
  fr="Pas encore jouable : le raid nécessaire n’est pas encore ouvert dans WoW Forever (au %s).",
  es="Aún no se puede jugar: la banda necesaria todavía no está abierta en WoW Forever (a %s).",
  pt="Ainda não jogável: o raide necessário ainda não está aberto no WoW Forever (em %s).",
  ru="Пока недоступно: нужный рейд в WoW Forever еще не открыт (на %s).",
  uses=["RAID"], note="%s = date of the statement (YYYY-MM-DD).")

T("CLASSQUEST_STEP_COUNT",
  de="Quests in dieser Reihe: %d", en="Quests in this chain: %d", fr="Quêtes de cette suite : %d",
  es="Misiones de esta cadena: %d", pt="Missões desta série: %d", ru="Заданий в цепочке: %d",
  uses=["QUESTS_LABEL"], check=["frFR", "esES", "esMX", "ptBR", "ruRU"])

T("CLASSQUEST_SHOW_STEPS", gs="SHOW", note="Button: unfolds the steps of a chain for later levels.")

T("CLASSQUEST_HIDE_STEPS",
  de="Ausblenden", en="Hide", fr="Masquer", es="Ocultar", pt="Ocultar", ru="Скрыть",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"], note="Button: folds the steps again.")

T("CLASSQUEST_NAME_EN",
  de="%s (englischer Name)", en="%s", fr="%s (nom anglais)", es="%s (nombre en inglés)",
  pt="%s (nome em inglês)", ru="%s (название на английском)",
  note="A quest or NPC name the game could not give yet; %s is the English name from the data.",
  check=["frFR", "esES", "esMX", "ptBR", "ruRU"])
