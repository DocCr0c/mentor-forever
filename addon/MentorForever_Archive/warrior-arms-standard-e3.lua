-- Mentor Forever: edition 3 of the built-in guide warrior-arms-standard, kept so players can stay on it.
-- Written by tools/guides/archive_guide.py from MentorForever_Warrior/Guide.lua; do not edit by hand.
MentorForever.RegisterArchivedGuide({
  format = "mentor-guide",
  version = 1,
  id = "warrior-arms-standard",
  class = "WARRIOR",
  title = { de = "Krieger: Waffen 1–60", en = "Warrior: Arms 1–60", fr = "Guerrier : Armes 1–60", es = "Guerrero: Armas 1–60", pt = "Guerreiro: Armas 1–60", ru = "Воин: Оружие 1–60" },
  author = "Mentor Forever",
  updated = "2026-12-08",
  game = "1.60.1.71139", -- rule W2: game version this guide is based on
  edition = 3,
  talents = {
    {
      key = "ir",
      tree = 1,
      row = 1,
      col = 3,
      max = 3,
      name = { de = "Verbessertes Verwunden", en = "Improved Rend", fr = "Pourfendre amélioré", es = "Desgarrar mejorado", pt = "Dilacerar Aprimorado", ru = "Улучшенное кровопускание" },
      spell = 12286,
      note = { de = "+12/23/35 % Blutungsschaden von Verwunden. Verwunden skaliert in Forever stark mit der Angriffskraft. Voraussetzung für Tiefe Wunden.", en = "+12/23/35% bleed damage from Rend. In Forever Rend scales strongly with Attack Power. Required for Deep Wounds.", fr = "+12/23/35 % de dégâts de saignement de Pourfendre. Dans Forever, Pourfendre profite fortement de la puissance d’attaque. Requis pour Blessures profondes.", es = "+12/23/35 % de daño de sangrado de Desgarrar. En Forever, Desgarrar escala mucho con el poder de ataque. Requisito de Heridas profundas.", pt = "+12/23/35% de dano de sangramento de Dilacerar. No Forever, Dilacerar escala bastante com o Poder de Ataque. Requisito de Feridas Profundas.", ru = "+12/23/35% к урону от кровотечения «Кровопускание». В Forever «Кровопускание» сильно зависит от силы атаки. Нужен для «Глубокие раны»." }
    },
    {
      key = "defl",
      tree = 1,
      row = 1,
      col = 2,
      max = 5,
      name = { de = "Abwehr", en = "Deflection", fr = "Déviation", es = "Desvío", pt = "Deflexão", ru = "Отражение" },
      spell = 16462,
      note = { de = "+1 % Parierchance pro Rang (5/5: +5 %). Weniger Treffer, die dich erreichen; die Quellen ziehen es Verbesserter heldenhafter Stoß vor.", en = "+1% Parry chance per rank (5/5: +5%). Fewer hits get through; the sources prefer it to Improved Heroic Strike.", fr = "+1 % de chances de parer par rang (5/5 : +5 %). Moins de coups vous atteignent ; les sources le préfèrent à Frappe héroïque améliorée.", es = "+1 % de probabilidad de parar por rango (5/5: +5 %). Te llegan menos golpes; las fuentes lo prefieren a Golpe heroico mejorado.", pt = "+1% de chance de aparar por grau (5/5: +5%). Menos golpes chegam a você; as fontes o preferem a Golpe Heroico Aprimorado.", ru = "+1% к шансу парировать за ранг (5/5: +5%). До вас доходит меньше ударов; источники берут его вместо «Улучшенный удар героя»." }
    },
    {
      key = "iop",
      tree = 1,
      row = 2,
      col = 4,
      max = 2,
      name = { de = "Verbessertes Überwältigen", en = "Improved Overpower", fr = "Fulgurance améliorée", es = "Abrumar mejorado", pt = "Subjugar Aprimorado", ru = "Улучшенное превосходство" },
      spell = 12290,
      note = { de = "+25 % kritische Trefferchance für Überwältigen pro Rang (2/2: +50 %). Macht Überwältigen zum günstigen, harten Schlag (5 Wut).", en = "+25% critical strike chance for Overpower per rank (2/2: +50%). Makes Overpower a cheap, hard hit (5 Rage).", fr = "+25 % de chances de coup critique pour Fulgurance par rang (2/2 : +50 %). Fulgurance devient un coup puissant et bon marché (5 points de rage).", es = "+25 % de probabilidad de golpe crítico para Abrumar por rango (2/2: +50 %). Abrumar pasa a ser un golpe barato y fuerte (5 de ira).", pt = "+25% de chance de acerto crítico em Subjugar por grau (2/2: +50%). Subjugar vira um golpe barato e forte (5 de raiva).", ru = "+25% к шансу крит. удара «Превосходство» за ранг (2/2: +50%). «Превосходство» становится дешевым и сильным ударом (5 ед. ярости)." }
    },
    {
      key = "itm",
      tree = 1,
      row = 2,
      col = 2,
      max = 3,
      name = { de = "Verbesserter Taktiker", en = "Improved Tactical Mastery", fr = "Maîtrise tactique améliorée", es = "Maestría táctica mejorada", pt = "Proficiência Tática Aprimorada", ru = "Улучшенное тактическое превосходство" },
      spell = 12295,
      note = { de = "+5 Wut pro Rang, die beim Haltungswechsel bleiben (3/3: +15, mit Taktiker 25). Voraussetzung für Aggressionskontrolle.", en = "+5 Rage per rank kept when you change stances (3/3: +15, 25 with Tactical Mastery). Required for Anger Management.", fr = "+5 points de rage conservés par rang en changeant de posture (3/3 : +15, 25 avec Maîtrise tactique). Requis pour Maîtrise de la Rage.", es = "+5 de ira por rango que conservas al cambiar de actitud (3/3: +15, 25 con Maestría táctica). Requisito de Control de furia.", pt = "+5 de raiva por grau mantidos ao trocar de postura (3/3: +15, 25 com Proficiência Tática). Requisito de Controle de Raiva.", ru = "+5 ед. ярости за ранг сохраняются при смене стойки (3/3: +15, вместе с «Тактическое превосходство» 25). Нужен для «Управление злостью»." }
    },
    {
      key = "am",
      tree = 1,
      row = 3,
      col = 2,
      max = 1,
      name = { de = "Aggressionskontrolle", en = "Anger Management", fr = "Maîtrise de la Rage", es = "Control de furia", pt = "Controle de Raiva", ru = "Управление злостью" },
      spell = 12296,
      note = { de = "Im Kampf 1 Wut alle 3 Sek., außerhalb des Kampfes 30 % weniger Wutverlust. Hilft, Wut von einem Gegner zum nächsten mitzunehmen.", en = "1 Rage every 3 sec in combat and 30% less Rage loss out of combat. Helps you carry Rage from one pull to the next.", fr = "1 point de rage toutes les 3 s en combat et 30 % de perte de rage en moins hors combat. Aide à garder la rage d’un combat à l’autre.", es = "1 de ira cada 3 s en combate y un 30 % menos de pérdida de ira fuera de combate. Ayuda a llevar ira de un combate al siguiente.", pt = "1 de raiva a cada 3 s em combate e 30% menos perda de raiva fora de combate. Ajuda a levar raiva de um combate para o próximo.", ru = "1 ед. ярости каждые 3 сек. в бою и на 30% меньше потерь ярости вне боя. Помогает переносить ярость от боя к бою." }
    },
    {
      key = "dw",
      tree = 1,
      row = 3,
      col = 3,
      max = 3,
      name = { de = "Tiefe Wunden", en = "Deep Wounds", fr = "Blessures profondes", es = "Heridas profundas", pt = "Feridas Profundas", ru = "Глубокие раны" },
      spell = 12834,
      note = { de = "Kritische Treffer lassen bluten: 20/40/60 % des durchschnittlichen Waffenschadens über 12 Sek. Voraussetzung für Durchbohren.", en = "Critical strikes cause a bleed: 20/40/60% of your weapon’s average damage over 12 sec. Required for Impale.", fr = "Les coups critiques font saigner : 20/40/60 % des dégâts moyens de l’arme en 12 s. Requis pour Empaler.", es = "Los golpes críticos causan sangrado: 20/40/60 % del daño medio del arma en 12 s. Requisito de Clavar.", pt = "Acertos críticos causam sangramento: 20/40/60% do dano médio da arma em 12 s. Requisito de Empalar.", ru = "Крит. удары вызывают кровотечение: 20/40/60% среднего урона оружия за 12 сек. Нужен для «Прокалывание»." }
    },
    {
      key = "ths",
      tree = 1,
      row = 4,
      col = 2,
      max = 3,
      name = { de = "Zweihandwaffen-Spezialisierung", en = "Two-Handed Weapon Specialization", fr = "Spécialisation Arme 2M", es = "Especialización en armas de dos manos", pt = "Especialização em Arma de Duas Mãos", ru = "Специализация на двуручном оружии" },
      spell = 12163,
      note = { de = "+2 % Schaden mit Zweihandwaffen pro Rang (3/3: +6 %). Waffen setzt auf eine langsame Zweihandwaffe.", en = "+2% damage with two-handed weapons per rank (3/3: +6%). Arms is built around a slow two-handed weapon.", fr = "+2 % de dégâts avec les armes à deux mains par rang (3/3 : +6 %). Armes repose sur une arme à deux mains lente.", es = "+2 % de daño con armas de dos manos por rango (3/3: +6 %). Armas se basa en un arma lenta de dos manos.", pt = "+2% de dano com armas de duas mãos por grau (3/3: +6%). Armas se apoia em uma arma lenta de duas mãos.", ru = "+2% к урону двуручным оружием за ранг (3/3: +6%). «Оружие» строится вокруг медленного двуручного оружия." }
    },
    {
      key = "imp",
      tree = 1,
      row = 4,
      col = 3,
      max = 2,
      name = { de = "Durchbohren", en = "Impale", fr = "Empaler", es = "Clavar", pt = "Empalar", ru = "Прокалывание" },
      spell = 16493,
      note = { de = "+10 % Bonusschaden kritischer Treffer deiner Fähigkeiten pro Rang (2/2: +20 %). Mit Verbessertes Überwältigen und Tödlicher Stoß sehr stark.", en = "+10% critical strike damage bonus for your abilities per rank (2/2: +20%). Strong with Improved Overpower and Mortal Strike.", fr = "+10 % de bonus aux dégâts critiques de vos techniques par rang (2/2 : +20 %). Très fort avec Fulgurance améliorée et Frappe mortelle.", es = "+10 % de bonificación de daño crítico de tus facultades por rango (2/2: +20 %). Muy fuerte con Abrumar mejorado y Golpe mortal.", pt = "+10% de bônus de dano crítico das suas habilidades por grau (2/2: +20%). Muito forte com Subjugar Aprimorado e Golpe Mortal.", ru = "+10% к бонусу крит. урона ваших способностей за ранг (2/2: +20%). Особенно хорош с «Улучшенное превосходство» и «Смертельный удар»." }
    },
    {
      key = "ss",
      tree = 1,
      row = 5,
      col = 2,
      max = 1,
      name = { de = "Weitreichende Stöße", en = "Sweeping Strikes", fr = "Attaques circulaires", es = "Golpes de barrido", pt = "Golpes a Esmo", ru = "Размашистые удары" },
      spell = 12292,
      note = { de = "Die nächsten 5 Nahkampfangriffe treffen einen weiteren Gegner (30 Wut, 30 Sek. Abklingzeit, Kampfhaltung). Dein wichtigstes Werkzeug gegen Gruppen; Voraussetzung für Tödlicher Stoß.", en = "Your next 5 melee attacks hit an extra nearby enemy (30 Rage, 30 sec cooldown, Battle Stance). Your main tool against groups; required for Mortal Strike.", fr = "Vos 5 prochaines attaques de mêlée touchent un ennemi proche de plus (30 points de rage, 30 s de recharge, Posture de combat). Votre principal outil contre les groupes ; requis pour Frappe mortelle.", es = "Tus 5 siguientes ataques cuerpo a cuerpo golpean a otro enemigo cercano (30 de ira, 30 s de reutilización, Actitud de batalla). Tu herramienta principal contra grupos; requisito de Golpe mortal.", pt = "Seus 5 próximos ataques corpo a corpo atingem mais um inimigo próximo (30 de raiva, 30 s de recarga, Postura de Batalha). Sua principal ferramenta contra grupos; requisito de Golpe Mortal.", ru = "Следующие 5 атак ближнего боя задевают еще одного врага рядом (30 ед. ярости, восстановление 30 сек., «Боевая стойка»). Главный инструмент против групп; нужен для «Смертельный удар»." }
    },
    {
      key = "bt",
      tree = 1,
      row = 5,
      col = 1,
      max = 2,
      name = { de = "Rausch des Blutes", en = "Bloodthrill", fr = "Exaltation sanguinaire", es = "Fragor de la sangre", pt = "Euforia Sanguínea", ru = "Кровавый восторг" },
      spell = 1289682,
      note = { de = "10/20 % Chance, dass deine Waffenhand-Angriffe gegen Ziele mit deinem Verwunden Überwältigen freischalten. Laut den Guides das Talent, das Waffen in Forever trägt.", en = "10/20% chance for your main-hand attacks against targets with your Rend to enable Overpower. The guides call it the talent that makes Arms work in Forever.", fr = "10/20 % de chances que vos attaques de main droite contre une cible affectée par votre Pourfendre permettent Fulgurance. Selon les guides, le talent qui porte Armes dans Forever.", es = "10/20 % de probabilidad de que tus ataques con la mano principal contra objetivos con tu Desgarrar permitan Abrumar. Según las guías, el talento que sostiene Armas en Forever.", pt = "10/20% de chance de seus ataques com a mão principal contra alvos com seu Dilacerar liberarem Subjugar. Segundo os guias, o talento que sustenta Armas no Forever.", ru = "10/20% шанс, что атаки основной рукой по цели с вашим «Кровопускание» откроют «Превосходство». По мнению гайдов, именно этот талант делает «Оружие» сильным в Forever." }
    },
    {
      key = "wm",
      tree = 1,
      row = 5,
      col = 3,
      max = 5,
      name = { de = "Waffenmeister", en = "Weaponmaster", fr = "Maître d’armes", es = "Maestro de armas", pt = "Mestre de Armas", ru = "Мастер боя" },
      spell = 1290261,
      note = { de = "Bonus je Waffenart, pro Rang ein Fünftel (5/5): Axt/Stangenwaffe +5 % kritische Trefferchance, Streitkolben/Stab ignoriert 15 % Rüstung, Schwert 5 % Chance auf einen Extraangriff. Die Guides empfehlen Äxte und Stangenwaffen.", en = "A bonus by weapon type, one fifth per rank (5/5): axe/polearm +5% critical strike chance, mace/staff ignores 15% armor, sword 5% chance for an extra attack. The guides recommend axes and polearms.", fr = "Bonus selon le type d’arme, un cinquième par rang (5/5) : hache/arme d’hast +5 % de chances de coup critique, masse/bâton ignore 15 % de l’armure, épée 5 % de chances d’attaque supplémentaire. Les guides conseillent haches et armes d’hast.", es = "Bonificación según el tipo de arma, una quinta parte por rango (5/5): hacha/arma de asta +5 % de probabilidad de golpe crítico, maza/bastón ignora un 15 % de armadura, espada 5 % de probabilidad de ataque adicional. Las guías recomiendan hachas y armas de asta.", pt = "Bônus por tipo de arma, um quinto por grau (5/5): machado/arma de haste +5% de chance de acerto crítico, maça/cajado ignora 15% da armadura, espada 5% de chance de ataque extra. Os guias recomendam machados e armas de haste.", ru = "Бонус по типу оружия, пятая часть за ранг (5/5): топор/древковое +5% к шансу крит. удара, булава/посох игнорирует 15% брони, меч 5% шанс на дополнительную атаку. Гайды советуют топоры и древковое оружие." }
    },
    {
      key = "isl",
      tree = 1,
      row = 6,
      col = 1,
      max = 2,
      name = { de = "Verbessertes Zerschmettern", en = "Improved Slam", fr = "Heurtoir amélioré", es = "Embate mejorado", pt = "Batida Aprimorada", ru = "Улучшенное сокрушение" },
      spell = 12862,
      note = { de = "Pro Rang 2,5 Sek. weniger Abklingzeit und 0,25 Sek. weniger Zauberzeit und globale Abklingzeit für Zerschmettern (2/2: 5 Sek. und 0,5 Sek.). Schon ab Rang 1 unterbricht Zerschmettern den Schwung nicht mehr.", en = "Per rank 2.5 sec less cooldown and 0.25 sec less cast time and global cooldown for Slam (2/2: 5 sec and 0.5 sec). From rank 1 Slam no longer interrupts your swing.", fr = "Par rang, 2,5 s de recharge et 0,25 s d’incantation et de temps global de recharge en moins pour Heurtoir (2/2 : 5 s et 0,5 s). Dès le rang 1, Heurtoir n’interrompt plus votre attaque.", es = "Por rango, 2,5 s menos de reutilización y 0,25 s menos de lanzamiento y tiempo de reutilización global para Embate (2/2: 5 s y 0,5 s). Desde el rango 1, Embate ya no interrumpe tu golpe.", pt = "Por grau, 2,5 s a menos de recarga e 0,25 s a menos de conjuração e recarga global em Batida (2/2: 5 s e 0,5 s). Desde o grau 1, Batida não interrompe mais seu golpe.", ru = "За ранг на 2,5 сек. меньше восстановление и на 0,25 сек. меньше время применения и общее восстановление «Мощный удар» (2/2: 5 сек. и 0,5 сек.). Уже с 1 ранга «Мощный удар» не прерывает ваш удар." }
    },
    {
      key = "ms",
      tree = 1,
      row = 7,
      col = 2,
      max = 1,
      name = { de = "Tödlicher Stoß", en = "Mortal Strike", fr = "Frappe mortelle", es = "Golpe mortal", pt = "Golpe Mortal", ru = "Смертельный удар" },
      spell = 12294,
      note = { de = "Waffenschaden +85, senkt Heilung am Ziel 10 Sek. um 50 % (30 Wut, 6 Sek. Abklingzeit). Ab Stufe 40 auf Abklingzeit nutzen; Ränge 2–4 beim Lehrer.", en = "Weapon damage +85 and 50% less healing on the target for 10 sec (30 Rage, 6 sec cooldown). Use it on cooldown from level 40; ranks 2–4 from the trainer.", fr = "Dégâts de l’arme +85 et soins reçus par la cible réduits de 50 % pendant 10 s (30 points de rage, 6 s de recharge). À utiliser dès qu’il est prêt à partir du niveau 40 ; rangs 2 à 4 chez le maître.", es = "Daño de arma +85 y un 50 % menos de sanación en el objetivo durante 10 s (30 de ira, 6 s de reutilización). Úsalo siempre que esté listo desde el nivel 40; rangos 2–4 con el instructor.", pt = "Dano da arma +85 e 50% menos cura no alvo por 10 s (30 de raiva, 6 s de recarga). Use sempre que estiver pronto a partir do nível 40; graus 2–4 com o instrutor.", ru = "Урон оружия +85 и на 50% меньше исцеления цели на 10 сек. (30 ед. ярости, восстановление 6 сек.). С 40 уровня применяйте при каждой возможности; ранги 2–4 у учителя." }
    },
    {
      key = "cru",
      tree = 2,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Grausamkeit", en = "Cruelty", fr = "Cruauté", es = "Crueldad", pt = "Crueldade", ru = "Безжалостность" },
      spell = 12320,
      note = { de = "+1 % kritische Trefferchance im Nahkampf pro Rang (5/5: +5 %). Mehr Krits heißt mehr Tiefe Wunden und stärkere Treffer durch Durchbohren.", en = "+1% melee critical strike chance per rank (5/5: +5%). More crits mean more Deep Wounds and bigger hits through Impale.", fr = "+1 % de chances de coup critique en mêlée par rang (5/5 : +5 %). Plus de critiques, donc plus de Blessures profondes et des coups plus forts grâce à Empaler.", es = "+1 % de probabilidad de golpe crítico cuerpo a cuerpo por rango (5/5: +5 %). Más críticos significa más Heridas profundas y golpes más fuertes con Clavar.", pt = "+1% de chance de acerto crítico corpo a corpo por grau (5/5: +5%). Mais críticos significam mais Feridas Profundas e golpes mais fortes com Empalar.", ru = "+1% к шансу крит. удара в ближнем бою за ранг (5/5: +5%). Больше критов — больше «Глубокие раны» и сильнее удары благодаря «Прокалывание»." }
    },
    {
      key = "spst",
      tree = 1,
      row = 4,
      col = 1,
      max = 1,
      name = { de = "Aufspießender Stoß", en = "Spearing Strike", fr = "Frappe transperçante", es = "Lanzazo", pt = "Golpe Lanceador", ru = "Пробивающий удар" },
      spell = 1310222,
      note = { de = "75 % Waffenschaden, gegen Riesen, Drachkin und berittene Ziele weitere 75 % (15 Wut, 20 Sek. Abklingzeit, Kampfhaltung). Füller und vor allem gegen diese Gegnerarten.", en = "75% weapon damage, another 75% against Giants, Dragonkin and mounted targets (15 Rage, 20 sec cooldown, Battle Stance). A filler, best against those enemy types.", fr = "75 % des dégâts de l’arme, 75 % de plus contre les géants, les draconiens et les cibles montées (15 points de rage, 20 s de recharge, Posture de combat). Bouche-trou, surtout contre ces types d’ennemis.", es = "75 % del daño de arma, otro 75 % contra gigantes, dragonantes y objetivos montados (15 de ira, 20 s de reutilización, Actitud de batalla). Relleno, sobre todo contra esos tipos de enemigo.", pt = "75% do dano da arma, mais 75% contra gigantes, dracônicos e alvos montados (15 de raiva, 20 s de recarga, Postura de Batalha). Golpe de preenchimento, sobretudo contra esses tipos de inimigo.", ru = "75% урона оружия и еще 75% против великанов, драконов и всадников (15 ед. ярости, восстановление 20 сек., «Боевая стойка»). Удар-заполнитель, особенно против этих противников." }
    },
    {
      key = "uw",
      tree = 2,
      row = 2,
      col = 3,
      max = 5,
      name = { de = "Entfesselter Zorn", en = "Unbridled Wrath", fr = "Colère déchaînée", es = "Cólera desbocada", pt = "Ira Descontrolada", ru = "Необузданный гнев" },
      spell = 12322,
      note = { de = "12/24/36/48/60 % Chance auf 1 zusätzliche Wut, wenn du mit einer Waffe Nahkampfschaden machst. Kleiner Wutgewinn, öffnet die nächste Reihe im Furor-Baum.", en = "12/24/36/48/60% chance to gain 1 extra Rage when you deal melee damage with a weapon. A small Rage gain that opens the next Fury row.", fr = "12/24/36/48/60 % de chances de gagner 1 point de rage supplémentaire quand vous infligez des dégâts de mêlée avec une arme. Petit gain de rage qui ouvre la rangée suivante de Fureur.", es = "12/24/36/48/60 % de probabilidad de obtener 1 de ira adicional al infligir daño cuerpo a cuerpo con un arma. Poca ira extra, pero abre la siguiente fila de Furia.", pt = "12/24/36/48/60% de chance de gerar 1 de raiva extra ao causar dano corpo a corpo com uma arma. Pouca raiva a mais, mas abre a próxima fileira de Fúria.", ru = "12/24/36/48/60% шанс получить 1 доп. ед. ярости при уроне оружием в ближнем бою. Небольшой прирост ярости, открывает следующий ряд «Неистовства»." }
    },
    {
      key = "enr",
      tree = 2,
      row = 3,
      col = 4,
      max = 5,
      name = { de = "Wutanfall", en = "Enrage", fr = "Enrager", es = "Enfurecer", pt = "Enfurecer", ru = "Исступление" },
      spell = 12317,
      note = { de = "Nach einem erlittenen Treffer 30 % Chance auf +2 % körperlichen Schaden pro Rang für 12 Sek. (5/5: +10 %). Beim Leveln wirst du ständig getroffen.", en = "After you are hit, 30% chance for +2% Physical damage per rank for 12 sec (5/5: +10%). While levelling you are hit all the time.", fr = "Après avoir subi un coup, 30 % de chances d’obtenir +2 % de dégâts physiques par rang pendant 12 s (5/5 : +10 %). En montée de niveau, vous êtes frappé sans cesse.", es = "Tras recibir un golpe, 30 % de probabilidad de +2 % de daño físico por rango durante 12 s (5/5: +10 %). Al subir de nivel recibes golpes constantemente.", pt = "Ao ser atingido, 30% de chance de +2% de dano físico por grau por 12 s (5/5: +10%). Ao subir de nível você apanha o tempo todo.", ru = "После полученного удара 30% шанс на +2% к физическому урону за ранг на 12 сек. (5/5: +10%). При прокачке вас бьют постоянно." }
    },
    {
      key = "rs",
      tree = 2,
      row = 4,
      col = 2,
      max = 1,
      name = { de = "Tollkühne Schwünge", en = "Reckless Swings", fr = "Frappes téméraires", es = "Golpes temerarios", pt = "Golpes Imprudentes", ru = "Безрассудные удары" },
      spell = 1329555,
      note = { de = "Die nächsten 4 Nahkampfangriffe erzeugen je 5 Wut mehr (8 Sek., 15 Sek. Abklingzeit). Mehr Wut für Tödlicher Stoß und Zerschmettern.", en = "Your next 4 melee attacks generate 5 extra Rage each (8 sec, 15 sec cooldown). More Rage for Mortal Strike and Slam.", fr = "Vos 4 prochaines attaques de mêlée génèrent chacune 5 points de rage de plus (8 s, 15 s de recharge). Plus de rage pour Frappe mortelle et Heurtoir.", es = "Tus 4 siguientes ataques cuerpo a cuerpo generan 5 de ira más cada uno (8 s, 15 s de reutilización). Más ira para Golpe mortal y Embate.", pt = "Seus 4 próximos ataques corpo a corpo geram 5 de raiva a mais cada (8 s, 15 s de recarga). Mais raiva para Golpe Mortal e Batida.", ru = "Следующие 4 атаки ближнего боя дают по 5 доп. ед. ярости (8 сек., восстановление 15 сек.). Больше ярости для «Смертельный удар» и «Мощный удар»." }
    },
    {
      key = "bc",
      tree = 2,
      row = 3,
      col = 3,
      max = 3,
      name = { de = "Blutwahnsinn", en = "Blood Craze", fr = "Folie sanguinaire", es = "Manía sangrienta", pt = "Fervor Sangrento", ru = "Мания крови" },
      spell = 16487,
      note = { de = "1/3: Du regenerierst 1 % deiner Gesundheit über 6 Sek., nachdem dich ein kritischer Treffer oder ein Treffer über 20 % deiner Gesundheit erwischt. Der letzte Punkt.", en = "1/3: regenerate 1% of your health over 6 sec after a critical strike or a hit over 20% of your health lands on you. The last point.", fr = "1/3 : vous régénérez 1 % de votre vie en 6 s après avoir subi un coup critique ou un coup de plus de 20 % de votre vie. Le dernier point.", es = "1/3: regeneras un 1 % de tu salud en 6 s tras recibir un golpe crítico o un golpe de más del 20 % de tu salud. El último punto.", pt = "1/3: você regenera 1% da vida em 6 s após sofrer um acerto crítico ou um golpe de mais de 20% da sua vida. O último ponto.", ru = "1/3: восполняет 1% здоровья за 6 сек. после полученного крит. удара или удара больше 20% вашего здоровья. Последнее очко." }
    }
  },
  talentOrder = { "ir", "ir", "ir", "defl", "defl", "iop", "iop", "itm", "itm", "itm", "am", "dw", "dw", "dw", "defl", "ths", "ths", "ths", "imp", "imp", "ss", "bt", "bt", "wm", "wm", "isl", "wm", "wm", "wm", "isl", "ms", "cru", "cru", "cru", "cru", "cru", "spst", "defl", "defl", "uw", "uw", "uw", "uw", "uw", "enr", "enr", "enr", "enr", "enr", "rs", "bc" },
  trainer = {
    {
      level = 1,
      items = {
        {
          ["do"] = "learn",
          spells = { 6673 }
        },
        {
          ["do"] = "learn",
          spells = { 2457 }
        },
        {
          ["do"] = "learn",
          spells = { 78 }
        }
      }
    },
    {
      level = 4,
      items = {
        {
          ["do"] = "learn",
          spells = { 100 }
        },
        {
          ["do"] = "learn",
          spells = { 772 }
        }
      }
    },
    {
      level = 6,
      items = {
        {
          ["do"] = "learn",
          spells = { 6343 }
        }
      }
    },
    {
      level = 8,
      items = {
        {
          ["do"] = "learn",
          spells = { 1715 }
        },
        {
          ["do"] = "learn",
          spells = { 284 }
        }
      }
    },
    {
      level = 10,
      items = {
        {
          ["do"] = "learn",
          spells = { 2687 }
        },
        {
          ["do"] = "info",
          note = { de = "Verteidigungshaltung lernst du über eine Klassenquest, nicht beim Lehrer. Die Quest ab Stufe 10 beginnt in deinem Startgebiet; sie bringt auch Spott und Rüstung zerreißen, eine Folgequest eine Einhandwaffe zur Wahl.", en = "Defensive Stance is learned from a class quest, not from the trainer. The quest from level 10 starts in your starting area; it also teaches Taunt and Sunder Armor, and a follow-up quest gives a one-handed weapon of your choice.", fr = "Posture défensive s’apprend par une quête de classe, pas auprès du maître. La quête à partir du niveau 10 commence dans votre zone de départ ; elle apprend aussi Provocation et Fracasser armure, et une quête suivante donne une arme à une main au choix.", es = "Actitud defensiva se aprende con una misión de clase, no con el instructor. La misión desde el nivel 10 empieza en tu zona inicial; también enseña Irritar y Hender armadura, y una misión posterior da un arma de una mano a elegir.", pt = "Postura de Defesa é aprendido em uma missão de classe, não com o instrutor. A missão a partir do nível 10 começa na sua área inicial; ela também ensina Provocar e Fender Armadura, e uma missão seguinte dá uma arma de uma mão à escolha.", ru = "Оборонительная стойка изучается в классовом задании, а не у учителя. Задание с 10 уровня начинается в вашей стартовой зоне; оно также дает «Провокация» и «Раскол брони», а следующее задание — одноручное оружие на выбор." }
        },
        {
          ["do"] = "learn",
          spells = { 6546 }
        },
        {
          ["do"] = "info",
          note = { de = "Rüstung zerreißen lernst du über eine Klassenquest, nicht beim Lehrer. Kommt mit der Quest für Verteidigungshaltung; die weiteren Ränge gibt es beim Lehrer.", en = "Sunder Armor is learned from a class quest, not from the trainer. Comes with the Defensive Stance quest; the trainer sells the later ranks.", fr = "Fracasser armure s’apprend par une quête de classe, pas auprès du maître. Vient avec la quête de Posture défensive ; le maître vend les rangs suivants.", es = "Hender armadura se aprende con una misión de clase, no con el instructor. Llega con la misión de Actitud defensiva; el instructor enseña los rangos siguientes.", pt = "Fender Armadura é aprendido em uma missão de classe, não com o instrutor. Vem com a missão de Postura de Defesa; o instrutor ensina os graus seguintes.", ru = "Раскол брони изучается в классовом задании, а не у учителя. Дается вместе с заданием на «Оборонительная стойка»; следующие ранги — у учителя." }
        },
        {
          ["do"] = "info",
          note = { de = "Spott lernst du über eine Klassenquest, nicht beim Lehrer. Kommt mit der Quest für Verteidigungshaltung.", en = "Taunt is learned from a class quest, not from the trainer. Comes with the Defensive Stance quest.", fr = "Provocation s’apprend par une quête de classe, pas auprès du maître. Vient avec la quête de Posture défensive.", es = "Irritar se aprende con una misión de clase, no con el instructor. Llega con la misión de Actitud defensiva.", pt = "Provocar é aprendido em uma missão de classe, não com o instrutor. Vem com a missão de Postura de Defesa.", ru = "Провокация изучается в классовом задании, а не у учителя. Дается вместе с заданием на «Оборонительная стойка»." }
        },
        {
          ["do"] = "info",
          note = { de = "Neue Waffenarten lernst du beim Waffenlehrer in den Hauptstädten. Eine neue Waffe zuerst an leichteren Gegnern üben: die Waffenfertigkeit bestimmt deine Trefferchance.", en = "You learn new weapon types from the weapon master in the capitals. Practise a new weapon on easier enemies first: weapon skill sets your hit chance.", fr = "Les nouveaux types d’armes s’apprennent auprès du maître d’armes des capitales. Entraînez une nouvelle arme d’abord sur des ennemis faciles : la compétence d’arme détermine vos chances de toucher.", es = "Los nuevos tipos de arma se aprenden con el maestro de armas de las capitales. Practica un arma nueva primero con enemigos fáciles: la habilidad con el arma determina tu probabilidad de golpe.", pt = "Novos tipos de arma são aprendidos com o mestre de armas nas capitais. Treine uma arma nova primeiro em inimigos mais fracos: a perícia com a arma define sua chance de acerto.", ru = "Новые типы оружия изучаются у мастера оружия в столицах. Сначала потренируйте новое оружие на слабых врагах: навык владения влияет на меткость." }
        }
      }
    },
    {
      level = 12,
      items = {
        {
          ["do"] = "learn",
          spells = { 5242 }
        },
        {
          ["do"] = "learn",
          spells = { 7384 }
        },
        {
          ["do"] = "optional",
          spells = { 72 },
          note = { de = "Braucht einen Schild (Kampfhaltung oder Verteidigungshaltung). Lohnt sich, wenn du einen Schild zum Unterbrechen mitnimmst; sonst unterbrichst du ab 38 mit Zuschlagen.", en = "Needs a shield (Battle Stance or Defensive Stance). Worth it if you carry a shield to interrupt; otherwise you interrupt with Pummel from 38.", fr = "Nécessite un bouclier (Posture de combat ou Posture défensive). Utile si vous gardez un bouclier pour interrompre ; sinon, vous interrompez avec Volée de coups dès le niveau 38.", es = "Requiere escudo (Actitud de batalla o Actitud defensiva). Merece la pena si llevas un escudo para interrumpir; si no, interrumpes con Zurrar desde el 38.", pt = "Requer escudo (Postura de Batalha ou Postura de Defesa). Vale a pena se você leva um escudo para interromper; senão, interrompa com Murro a partir do 38.", ru = "Нужен щит («Боевая стойка» или «Оборонительная стойка»). Полезно, если носите с собой щит для прерывания; иначе с 38 уровня прерывайте «Зуботычина»." }
        }
      }
    },
    {
      level = 14,
      items = {
        {
          ["do"] = "learn",
          spells = { 1160 }
        },
        {
          ["do"] = "optional",
          spells = { 6572 },
          note = { de = "Nur in Verteidigungshaltung nach Blocken, Ausweichen oder Parieren. Lernen, wenn du in Gruppen tankst.", en = "Only in Defensive Stance after a block, dodge or parry. Learn it if you tank in groups.", fr = "Seulement en Posture défensive après un blocage, une esquive ou une parade. À apprendre si vous tankez en groupe.", es = "Solo en Actitud defensiva tras bloquear, esquivar o parar. Apréndelo si tanqueas en grupo.", pt = "Só na Postura de Defesa após bloquear, esquivar ou aparar. Aprenda se você tanqueia em grupo.", ru = "Только в «Оборонительная стойка» после блока, уклонения или парирования. Учите, если танкуете в группах." }
        },
        {
          ["do"] = "learn",
          spells = { 1310185 }
        }
      }
    },
    {
      level = 16,
      items = {
        {
          ["do"] = "learn",
          spells = { 285 }
        },
        {
          ["do"] = "optional",
          spells = { 694 },
          note = { de = "Zwingt das Ziel 6 Sek. lang, dich anzugreifen. Nur nützlich, wenn du in Gruppen tankst.", en = "Forces the target to attack you for 6 sec. Only useful if you tank in groups.", fr = "Force la cible à vous attaquer pendant 6 s. Utile seulement si vous tankez en groupe.", es = "Obliga al objetivo a atacarte durante 6 s. Solo útil si tanqueas en grupo.", pt = "Força o alvo a atacar você por 6 s. Só é útil se você tanqueia em grupo.", ru = "Заставляет цель атаковать вас 6 сек. Полезно, только если вы танкуете в группах." }
        },
        {
          ["do"] = "optional",
          spells = { 2565 },
          note = { de = "Nur mit Schild in Verteidigungshaltung: blockt 7 Sek. lang bis zu 2 Angriffe. Zum Tanken; mit Zweihandwaffe nutzlos.", en = "Only with a shield in Defensive Stance: blocks up to 2 attacks within 7 sec. For tanking; useless with a two-hander.", fr = "Seulement avec un bouclier en Posture défensive : bloque jusqu’à 2 attaques en 7 s. Pour tanker ; inutile avec une arme à deux mains.", es = "Solo con escudo en Actitud defensiva: bloquea hasta 2 ataques en 7 s. Para tanquear; inútil con un arma de dos manos.", pt = "Só com escudo na Postura de Defesa: bloqueia até 2 ataques em 7 s. Para tanquear; inútil com arma de duas mãos.", ru = "Только со щитом в «Оборонительная стойка»: блокирует до 2 атак за 7 сек. Для танкования; с двуручным оружием бесполезно." }
        }
      }
    },
    {
      level = 18,
      items = {
        {
          ["do"] = "learn",
          spells = { 676 }
        },
        {
          ["do"] = "learn",
          spells = { 8198 }
        }
      }
    },
    {
      level = 20,
      items = {
        {
          ["do"] = "learn",
          spells = { 845 }
        },
        {
          ["do"] = "learn",
          spells = { 6547 }
        },
        {
          ["do"] = "learn",
          spells = { 20230 }
        },
        {
          ["do"] = "learn",
          spells = { 1240193 }
        },
        {
          ["do"] = "learn",
          spells = { 402927 }
        }
      }
    },
    {
      level = 22,
      items = {
        {
          ["do"] = "learn",
          spells = { 6192 }
        },
        {
          ["do"] = "learn",
          spells = { 5246 }
        },
        {
          ["do"] = "learn",
          spells = { 7405 }
        }
      }
    },
    {
      level = 24,
      items = {
        {
          ["do"] = "learn",
          spells = { 6190 }
        },
        {
          ["do"] = "learn",
          spells = { 5308 }
        },
        {
          ["do"] = "learn",
          spells = { 1608 }
        },
        {
          ["do"] = "optional",
          spells = { 6574 },
          note = { de = "Nur in Verteidigungshaltung nach Blocken, Ausweichen oder Parieren. Lernen, wenn du in Gruppen tankst.", en = "Only in Defensive Stance after a block, dodge or parry. Learn it if you tank in groups.", fr = "Seulement en Posture défensive après un blocage, une esquive ou une parade. À apprendre si vous tankez en groupe.", es = "Solo en Actitud defensiva tras bloquear, esquivar o parar. Apréndelo si tanqueas en grupo.", pt = "Só na Postura de Defesa após bloquear, esquivar ou aparar. Aprenda se você tanqueia em grupo.", ru = "Только в «Оборонительная стойка» после блока, уклонения или парирования. Учите, если танкуете в группах." }
        }
      }
    },
    {
      level = 26,
      items = {
        {
          ["do"] = "optional",
          spells = { 1161 },
          note = { de = "Zwingt alle Gegner in 10 Metern 6 Sek. lang, dich anzugreifen (10 Min. Abklingzeit). Nur zum Tanken.", en = "Forces all enemies within 10 yards to attack you for 6 sec (10 min cooldown). Only for tanking.", fr = "Force tous les ennemis à 10 mètres à vous attaquer pendant 6 s (10 min de recharge). Seulement pour tanker.", es = "Obliga a todos los enemigos a 10 m a atacarte durante 6 s (10 min de reutilización). Solo para tanquear.", pt = "Força todos os inimigos a 10 m a atacar você por 6 s (10 min de recarga). Só para tanquear.", ru = "Заставляет всех врагов в радиусе 10 м атаковать вас 6 сек. (восстановление 10 мин.). Только для танкования." }
        },
        {
          ["do"] = "learn",
          spells = { 6178 }
        },
        {
          ["do"] = "optional",
          spells = { 7400 },
          note = { de = "Zwingt das Ziel 6 Sek. lang, dich anzugreifen. Nur nützlich, wenn du in Gruppen tankst.", en = "Forces the target to attack you for 6 sec. Only useful if you tank in groups.", fr = "Force la cible à vous attaquer pendant 6 s. Utile seulement si vous tankez en groupe.", es = "Obliga al objetivo a atacarte durante 6 s. Solo útil si tanqueas en grupo.", pt = "Força o alvo a atacar você por 6 s. Só é útil se você tanqueia em grupo.", ru = "Заставляет цель атаковать вас 6 сек. Полезно, только если вы танкуете в группах." }
        }
      }
    },
    {
      level = 28,
      items = {
        {
          ["do"] = "learn",
          spells = { 7887 }
        },
        {
          ["do"] = "optional",
          spells = { 871 },
          note = { de = "Nur mit Schild in Verteidigungshaltung: 60 % weniger Schaden für 12 Sek., 15 Min. Abklingzeit. Ein Notknopf, wenn du einen Schild dabeihast oder tankst.", en = "Only with a shield in Defensive Stance: 60% less damage taken for 12 sec, 15 min cooldown. An emergency button if you carry a shield or tank.", fr = "Seulement avec un bouclier en Posture défensive : 60 % de dégâts subis en moins pendant 12 s, 15 min de recharge. Bouton d’urgence si vous portez un bouclier ou tankez.", es = "Solo con escudo en Actitud defensiva: un 60 % menos de daño recibido durante 12 s, 15 min de reutilización. Botón de emergencia si llevas escudo o tanqueas.", pt = "Só com escudo na Postura de Defesa: 60% menos dano sofrido por 12 s, 15 min de recarga. Botão de emergência se você leva escudo ou tanqueia.", ru = "Только со щитом в «Оборонительная стойка»: на 60% меньше урона на 12 сек., восстановление 15 мин. Экстренная кнопка, если носите щит или танкуете." }
        },
        {
          ["do"] = "learn",
          spells = { 8204 }
        }
      }
    },
    {
      level = 30,
      items = {
        {
          ["do"] = "learn",
          spells = { 18499 }
        },
        {
          ["do"] = "info",
          note = { de = "Berserkerhaltung lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 30 schickt dich der Kriegerlehrer deiner Hauptstadt auf eine Insel vor der Küste von Brachland. Dort kämpfst du in einer Arena gegen mehrere Gegner bis Stufe 33 unter Zeitdruck. Die Quest bringt auch Abfangen.", en = "Berserker Stance is learned from a class quest, not from the trainer. From level 30 the warrior trainer in your capital sends you to an island off the coast of The Barrens. There you fight several enemies up to level 33 in an arena against the clock. The quest also teaches Intercept.", fr = "Posture berserker s’apprend par une quête de classe, pas auprès du maître. À partir du niveau 30, le maître guerrier de votre capitale vous envoie sur une île au large de Les Tarides. Vous y affrontez plusieurs ennemis jusqu’au niveau 33 dans une arène, en temps limité. La quête apprend aussi Interception.", es = "Actitud rabiosa se aprende con una misión de clase, no con el instructor. Desde el nivel 30, el instructor de guerreros de tu capital te envía a una isla frente a la costa de Los Baldíos. Allí luchas en una arena contra varios enemigos de hasta nivel 33 con tiempo limitado. La misión también enseña Interceptar.", pt = "Postura de Berserker é aprendido em uma missão de classe, não com o instrutor. A partir do nível 30, o instrutor de guerreiros da sua capital envia você a uma ilha na costa de Sertões. Lá você enfrenta vários inimigos até o nível 33 numa arena, contra o relógio. A missão também ensina Interceptar.", ru = "Стойка берсерка изучается в классовом задании, а не у учителя. С 30 уровня учитель воинов в вашей столице отправляет вас на остров у побережья «Степи». Там вы на время сражаетесь на арене с несколькими врагами до 33 уровня. Задание также дает «Перехват»." }
        },
        {
          ["do"] = "learn",
          spells = { 7369 }
        },
        {
          ["do"] = "info",
          note = { de = "Abfangen lernst du über eine Klassenquest, nicht beim Lehrer. Kommt mit der Quest für Berserkerhaltung; Rang 2 und 3 beim Lehrer.", en = "Intercept is learned from a class quest, not from the trainer. Comes with the Berserker Stance quest; ranks 2 and 3 from the trainer.", fr = "Interception s’apprend par une quête de classe, pas auprès du maître. Vient avec la quête de Posture berserker ; rangs 2 et 3 chez le maître.", es = "Interceptar se aprende con una misión de clase, no con el instructor. Llega con la misión de Actitud rabiosa; rangos 2 y 3 con el instructor.", pt = "Interceptar é aprendido em uma missão de classe, não com o instrutor. Vem com a missão de Postura de Berserker; graus 2 e 3 com o instrutor.", ru = "Перехват изучается в классовом задании, а не у учителя. Дается вместе с заданием на «Стойка берсерка»; ранги 2 и 3 — у учителя." }
        },
        {
          ["do"] = "learn",
          spells = { 6548 }
        },
        {
          ["do"] = "learn",
          spells = { 1464 }
        },
        {
          ["do"] = "info",
          note = { de = "Nach der Arena-Quest geht es weiter zu den Wirbelwind-Waffen: in den Alteracgebirge brauchst du 8 Lebenswurz, 30 Hauer der Bloodscalp von Trollen im Norden des Schlingendorntal und eine Essenz der Verbannung aus Brennender Glücksbringer, Donnernder Glücksbringer und Schäumender Glücksbringer von Elementaren im Arathihochland. Danach ein Elitegegner der Stufe 40; Belohnung zur Wahl: Wirbelaxt, Wirbelschwert oder Wirbelkriegshammer.", en = "After the arena quest the chain goes on to the Whirlwind weapons: in the Alterac Mountains you need 8 Liferoot, 30 Bloodscalp Tusk from trolls in northern Stranglethorn Vale and an Essence of the Exile made from Burning Charm, Thundering Charm and Cresting Charm from elementals in the Arathi Highlands. Then a level 40 elite; reward of your choice: Whirlwind Axe, Whirlwind Sword or Whirlwind Warhammer.", fr = "Après la quête de l’arène, la suite mène aux armes Tourbillon : dans Montagnes d'Alterac, il faut 8 Vietérule, 30 Défense de Bloodscalp sur les trolls du nord de Vallée de Strangleronce et une Essence d'exil faite de Charme ardent, Charme de tonnerre et Charme armorié sur les élémentaires de Hautes-terres Arathies. Ensuite, un élite de niveau 40 ; récompense au choix : Hache de tourbillon, Epée de tourbillon ou Marteau de tourbillon.", es = "Tras la misión de la arena, la cadena sigue hacia las armas Torbellino: en Montañas de Alterac necesitas 8 Vidarraíz, 30 Colmillo Sangrapellejo de los trols del norte de Vega de Tuercespina y una Esencia del exilio hecha con Talismán ardiente, Talismán del trueno y Talismán blasonado de elementales de Tierras Altas de Arathi. Después, un élite de nivel 40; recompensa a elegir: Hacha espirálica, Espada espirálica o Martillo de guerra espirálico.", pt = "Depois da missão da arena, a cadeia segue para as armas Redemoinho: em Montanhas de Alterac você precisa de 8 Raiz-da-vida, 30 Presa de Sanguescalpo dos trolls do norte de Selva do Espinhaço e uma Essência dos Exilados feita de Patuá Ardente, Patuá Trovejante e Patuá Pontudo de elementais de Planalto Arathi. Depois, um elite de nível 40; recompensa à escolha: Machado Redemoinho, Espada Redemoinho ou Martelo de Guerra Redemoinho.", ru = "После задания на арене цепочка ведет к оружию Вихря: в «Альтеракские горы» нужны 8 «Жизнекорень», 30 «Клык тролля из клана Кровавый Скальп» с троллей на севере «Тернистая долина» и «Субстанция Изгнанников» из «Пылающий оберег», «Громовой оберег» и «Оберег Гребня» с элементалей в «Нагорье Арати». Затем элитный враг 40 уровня; награда на выбор: «Топор Смерча», «Меч Смерча» или «Боевой молот Сердца Вихря»." }
        }
      }
    },
    {
      level = 32,
      items = {
        {
          ["do"] = "learn",
          spells = { 11549 }
        },
        {
          ["do"] = "learn",
          spells = { 20658 }
        },
        {
          ["do"] = "learn",
          spells = { 7372 }
        },
        {
          ["do"] = "learn",
          spells = { 11564 }
        },
        {
          ["do"] = "optional",
          spells = { 1671 },
          note = { de = "Braucht einen Schild (Kampfhaltung oder Verteidigungshaltung). Lohnt sich, wenn du einen Schild zum Unterbrechen mitnimmst; sonst unterbrichst du ab 38 mit Zuschlagen.", en = "Needs a shield (Battle Stance or Defensive Stance). Worth it if you carry a shield to interrupt; otherwise you interrupt with Pummel from 38.", fr = "Nécessite un bouclier (Posture de combat ou Posture défensive). Utile si vous gardez un bouclier pour interrompre ; sinon, vous interrompez avec Volée de coups dès le niveau 38.", es = "Requiere escudo (Actitud de batalla o Actitud defensiva). Merece la pena si llevas un escudo para interrumpir; si no, interrumpes con Zurrar desde el 38.", pt = "Requer escudo (Postura de Batalha ou Postura de Defesa). Vale a pena se você leva um escudo para interromper; senão, interrompa com Murro a partir do 38.", ru = "Нужен щит («Боевая стойка» или «Оборонительная стойка»). Полезно, если носите с собой щит для прерывания; иначе с 38 уровня прерывайте «Зуботычина»." }
        }
      }
    },
    {
      level = 34,
      items = {
        {
          ["do"] = "learn",
          spells = { 11554 }
        },
        {
          ["do"] = "optional",
          spells = { 7379 },
          note = { de = "Nur in Verteidigungshaltung nach Blocken, Ausweichen oder Parieren. Lernen, wenn du in Gruppen tankst.", en = "Only in Defensive Stance after a block, dodge or parry. Learn it if you tank in groups.", fr = "Seulement en Posture défensive après un blocage, une esquive ou une parade. À apprendre si vous tankez en groupe.", es = "Solo en Actitud defensiva tras bloquear, esquivar o parar. Apréndelo si tanqueas en grupo.", pt = "Só na Postura de Defesa após bloquear, esquivar ou aparar. Aprenda se você tanqueia em grupo.", ru = "Только в «Оборонительная стойка» после блока, уклонения или парирования. Учите, если танкуете в группах." }
        },
        {
          ["do"] = "learn",
          spells = { 8380 }
        }
      }
    },
    {
      level = 36,
      items = {
        {
          ["do"] = "optional",
          spells = { 7402 },
          note = { de = "Zwingt das Ziel 6 Sek. lang, dich anzugreifen. Nur nützlich, wenn du in Gruppen tankst.", en = "Forces the target to attack you for 6 sec. Only useful if you tank in groups.", fr = "Force la cible à vous attaquer pendant 6 s. Utile seulement si vous tankez en groupe.", es = "Obliga al objetivo a atacarte durante 6 s. Solo útil si tanqueas en grupo.", pt = "Força o alvo a atacar você por 6 s. Só é útil se você tanqueia em grupo.", ru = "Заставляет цель атаковать вас 6 сек. Полезно, только если вы танкуете в группах." }
        },
        {
          ["do"] = "learn",
          spells = { 1680 }
        }
      }
    },
    {
      level = 38,
      items = {
        {
          ["do"] = "learn",
          spells = { 6552 }
        },
        {
          ["do"] = "learn",
          spells = { 8820 }
        },
        {
          ["do"] = "learn",
          spells = { 8205 }
        }
      }
    },
    {
      level = 40,
      items = {
        {
          ["do"] = "learn",
          spells = { 11608 }
        },
        {
          ["do"] = "learn",
          spells = { 20660 }
        },
        {
          ["do"] = "learn",
          spells = { 11565 }
        },
        {
          ["do"] = "learn",
          spells = { 11572 }
        }
      }
    },
    {
      level = 42,
      items = {
        {
          ["do"] = "learn",
          spells = { 11550 }
        },
        {
          ["do"] = "learn",
          spells = { 20616 }
        }
      }
    },
    {
      level = 44,
      items = {
        {
          ["do"] = "learn",
          spells = { 11555 }
        },
        {
          ["do"] = "learn",
          spells = { 11584 }
        },
        {
          ["do"] = "optional",
          spells = { 11600 },
          note = { de = "Nur in Verteidigungshaltung nach Blocken, Ausweichen oder Parieren. Lernen, wenn du in Gruppen tankst.", en = "Only in Defensive Stance after a block, dodge or parry. Learn it if you tank in groups.", fr = "Seulement en Posture défensive après un blocage, une esquive ou une parade. À apprendre si vous tankez en groupe.", es = "Solo en Actitud defensiva tras bloquear, esquivar o parar. Apréndelo si tanqueas en grupo.", pt = "Só na Postura de Defesa após bloquear, esquivar ou aparar. Aprenda se você tanqueia em grupo.", ru = "Только в «Оборонительная стойка» после блока, уклонения или парирования. Учите, если танкуете в группах." }
        }
      }
    },
    {
      level = 46,
      items = {
        {
          ["do"] = "learn",
          spells = { 11578 }
        },
        {
          ["do"] = "optional",
          spells = { 20559 },
          note = { de = "Zwingt das Ziel 6 Sek. lang, dich anzugreifen. Nur nützlich, wenn du in Gruppen tankst.", en = "Forces the target to attack you for 6 sec. Only useful if you tank in groups.", fr = "Force la cible à vous attaquer pendant 6 s. Utile seulement si vous tankez en groupe.", es = "Obliga al objetivo a atacarte durante 6 s. Solo útil si tanqueas en grupo.", pt = "Força o alvo a atacar você por 6 s. Só é útil se você tanqueia em grupo.", ru = "Заставляет цель атаковать вас 6 сек. Полезно, только если вы танкуете в группах." }
        },
        {
          ["do"] = "learn",
          spells = { 11604 }
        },
        {
          ["do"] = "learn",
          spells = { 11596 }
        }
      }
    },
    {
      level = 48,
      items = {
        {
          ["do"] = "learn",
          spells = { 20661 }
        },
        {
          ["do"] = "learn",
          spells = { 11566 }
        },
        {
          ["do"] = "learn",
          spells = { 21551 }
        },
        {
          ["do"] = "learn",
          spells = { 11580 }
        }
      }
    },
    {
      level = 50,
      items = {
        {
          ["do"] = "learn",
          spells = { 11609 }
        },
        {
          ["do"] = "learn",
          spells = { 1719 }
        },
        {
          ["do"] = "learn",
          spells = { 11573 }
        }
      }
    },
    {
      level = 52,
      items = {
        {
          ["do"] = "learn",
          spells = { 11551 }
        },
        {
          ["do"] = "learn",
          spells = { 20617 }
        },
        {
          ["do"] = "optional",
          spells = { 1672 },
          note = { de = "Braucht einen Schild (Kampfhaltung oder Verteidigungshaltung). Lohnt sich, wenn du einen Schild zum Unterbrechen mitnimmst; sonst unterbrichst du ab 38 mit Zuschlagen.", en = "Needs a shield (Battle Stance or Defensive Stance). Worth it if you carry a shield to interrupt; otherwise you interrupt with Pummel from 38.", fr = "Nécessite un bouclier (Posture de combat ou Posture défensive). Utile si vous gardez un bouclier pour interrompre ; sinon, vous interrompez avec Volée de coups dès le niveau 38.", es = "Requiere escudo (Actitud de batalla o Actitud defensiva). Merece la pena si llevas un escudo para interrumpir; si no, interrumpes con Zurrar desde el 38.", pt = "Requer escudo (Postura de Batalha ou Postura de Defesa). Vale a pena se você leva um escudo para interromper; senão, interrompa com Murro a partir do 38.", ru = "Нужен щит («Боевая стойка» или «Оборонительная стойка»). Полезно, если носите с собой щит для прерывания; иначе с 38 уровня прерывайте «Зуботычина»." }
        }
      }
    },
    {
      level = 54,
      items = {
        {
          ["do"] = "learn",
          spells = { 11556 }
        },
        {
          ["do"] = "learn",
          spells = { 7373 }
        },
        {
          ["do"] = "learn",
          spells = { 21552 }
        },
        {
          ["do"] = "optional",
          spells = { 11601 },
          note = { de = "Nur in Verteidigungshaltung nach Blocken, Ausweichen oder Parieren. Lernen, wenn du in Gruppen tankst.", en = "Only in Defensive Stance after a block, dodge or parry. Learn it if you tank in groups.", fr = "Seulement en Posture défensive après un blocage, une esquive ou une parade. À apprendre si vous tankez en groupe.", es = "Solo en Actitud defensiva tras bloquear, esquivar o parar. Apréndelo si tanqueas en grupo.", pt = "Só na Postura de Defesa após bloquear, esquivar ou aparar. Aprenda se você tanqueia em grupo.", ru = "Только в «Оборонительная стойка» после блока, уклонения или парирования. Учите, если танкуете в группах." }
        },
        {
          ["do"] = "learn",
          spells = { 11605 }
        }
      }
    },
    {
      level = 56,
      items = {
        {
          ["do"] = "learn",
          spells = { 20662 }
        },
        {
          ["do"] = "learn",
          spells = { 11567 }
        },
        {
          ["do"] = "optional",
          spells = { 20560 },
          note = { de = "Zwingt das Ziel 6 Sek. lang, dich anzugreifen. Nur nützlich, wenn du in Gruppen tankst.", en = "Forces the target to attack you for 6 sec. Only useful if you tank in groups.", fr = "Force la cible à vous attaquer pendant 6 s. Utile seulement si vous tankez en groupe.", es = "Obliga al objetivo a atacarte durante 6 s. Solo útil si tanqueas en grupo.", pt = "Força o alvo a atacar você por 6 s. Só é útil se você tanqueia em grupo.", ru = "Заставляет цель атаковать вас 6 сек. Полезно, только если вы танкуете в группах." }
        }
      }
    },
    {
      level = 58,
      items = {
        {
          ["do"] = "learn",
          spells = { 6554 }
        },
        {
          ["do"] = "learn",
          spells = { 11597 }
        },
        {
          ["do"] = "learn",
          spells = { 11581 }
        }
      }
    },
    {
      level = 60,
      items = {
        {
          ["do"] = "learn",
          spells = { 25289 }
        },
        {
          ["do"] = "learn",
          spells = { 20569 }
        },
        {
          ["do"] = "learn",
          spells = { 25286 }
        },
        {
          ["do"] = "learn",
          spells = { 21553 }
        },
        {
          ["do"] = "learn",
          spells = { 11585 }
        },
        {
          ["do"] = "learn",
          spells = { 11574 }
        },
        {
          ["do"] = "optional",
          spells = { 25288 },
          note = { de = "Nur in Verteidigungshaltung nach Blocken, Ausweichen oder Parieren. Lernen, wenn du in Gruppen tankst.", en = "Only in Defensive Stance after a block, dodge or parry. Learn it if you tank in groups.", fr = "Seulement en Posture défensive après un blocage, une esquive ou une parade. À apprendre si vous tankez en groupe.", es = "Solo en Actitud defensiva tras bloquear, esquivar o parar. Apréndelo si tanqueas en grupo.", pt = "Só na Postura de Defesa após bloquear, esquivar ou aparar. Aprenda se você tanqueia em grupo.", ru = "Только в «Оборонительная стойка» после блока, уклонения или парирования. Учите, если танкуете в группах." }
        }
      }
    }
  },
  macros = {
    {
      key = "M01",
      level = 1,
      name = { de = "Angriff", en = "Attack", fr = "Attaque", es = "Ataque", pt = "Ataque", ru = "Атака" },
      body = "#showtooltip\n/startattack\n/cast {spell:78}",
      icon = 132282,
      note = { de = "Startet den Nahkampfangriff und setzt Heldenhafter Stoß auf den nächsten Schlag. Nur mit überschüssiger Wut drücken: der Schlag ersetzt einen normalen Schlag und dessen Wut.", en = "Starts auto attack and queues Heroic Strike on your next swing. Only press it with spare Rage: it replaces a normal swing and its Rage.", fr = "Lance l’attaque automatique et place Frappe héroïque sur le prochain coup. À n’utiliser qu’avec de la rage en trop : il remplace un coup normal et sa rage.", es = "Inicia el ataque automático y pone Golpe heroico en tu siguiente golpe. Úsalo solo con ira de sobra: sustituye un golpe normal y su ira.", pt = "Inicia o ataque automático e coloca Golpe Heroico no próximo golpe. Só use com raiva sobrando: ele substitui um golpe normal e a raiva dele.", ru = "Начинает автоатаку и ставит «Удар героя» на следующий удар. Жмите только при лишней ярости: он заменяет обычный удар и его ярость." }
    },
    {
      key = "M02",
      level = 4,
      name = { de = "Sturm", en = "Engage", fr = "Engager", es = "Entrar", pt = "Investir", ru = "Рывок" },
      body = "#showtooltip\n/startattack\n/cast [stance:1] {spell:100}; {spell:2457}",
      icon = 132337,
      note = { de = "Sturmangriff aus Kampfhaltung und Angriff starten; in einer anderen Haltung wechselt der erste Druck in Kampfhaltung, der zweite stürmt.", en = "Charge from Battle Stance and start attacking; in another stance the first press switches to Battle Stance, the second charges.", fr = "Charge depuis Posture de combat et lance l’attaque ; dans une autre posture, le premier appui passe en Posture de combat, le second charge.", es = "Embestir desde Actitud de batalla e inicia el ataque; en otra actitud, la primera pulsación cambia a Actitud de batalla y la segunda embiste.", pt = "Investida a partir da Postura de Batalha e inicia o ataque; em outra postura, o primeiro toque muda para Postura de Batalha e o segundo investe.", ru = "«Рывок» из «Боевая стойка» и начало атаки; в другой стойке первое нажатие включает «Боевая стойка», второе — рывок." }
    },
    {
      key = "M03",
      level = 12,
      name = { de = "Überwältigen", en = "Overpower", fr = "Fulgurance", es = "Abrumar", pt = "Sobrepujar", ru = "Превосх." },
      body = "#showtooltip\n/startattack\n/cast [stance:1] {spell:7384}; {spell:2457}",
      icon = 132223,
      note = { de = "Überwältigen nach einem Ausweichen des Gegners (später auch über Rausch des Blutes); wechselt bei Bedarf zuerst in Kampfhaltung.", en = "Overpower after the enemy dodges (later also through Bloodthrill); switches to Battle Stance first if needed.", fr = "Fulgurance après une esquive de l’ennemi (plus tard aussi via Exaltation sanguinaire) ; passe d’abord en Posture de combat si besoin.", es = "Abrumar tras una esquiva del enemigo (más tarde también con Fragor de la sangre); cambia antes a Actitud de batalla si hace falta.", pt = "Subjugar depois que o inimigo se esquiva (mais tarde também via Euforia Sanguínea); muda antes para Postura de Batalha se preciso.", ru = "«Превосходство» после уклонения врага (позже и через «Кровавый восторг»); при необходимости сначала включает «Боевая стойка»." }
    },
    {
      key = "M04",
      level = 20,
      name = { de = "Angriff", en = "Attack", fr = "Attaque", es = "Ataque", pt = "Ataque", ru = "Атака" },
      body = "#showtooltip\n/startattack\n/cast [mod:shift] {spell:845}; {spell:78}",
      icon = 132338,
      replaces = "M01",
      note = { de = "Ersetzt M01: normal Heldenhafter Stoß, mit Umschalttaste Spalten gegen zwei Gegner.", en = "Replaces M01: Heroic Strike normally, Cleave with SHIFT key against two enemies.", fr = "Remplace M01 : Frappe héroïque normalement, Enchaînement avec la touche MAJ contre deux ennemis.", es = "Sustituye a M01: Golpe heroico normalmente, Mellar con Mayús contra dos enemigos.", pt = "Substitui M01: Golpe Heroico normalmente, Cutilada com a tecla SHIFT contra dois inimigos.", ru = "Заменяет M01: обычно «Удар героя», с SHIFT — «Рассекающий удар» против двух врагов." }
    },
    {
      key = "M05",
      level = 30,
      name = { de = "Sturm", en = "Engage", fr = "Engager", es = "Entrar", pt = "Investir", ru = "Рывок" },
      body = "#showtooltip\n/startattack\n/cast [combat,stance:3] {spell:20252}; [combat] {spell:2458}; [stance:1] {spell:100}; {spell:2457}",
      icon = 132307,
      replaces = "M02",
      note = { de = "Ersetzt M02: außerhalb des Kampfes Sturmangriff, im Kampf Abfangen (nur in Berserkerhaltung). Wechselt beim ersten Druck die Haltung.", en = "Replaces M02: Charge out of combat, Intercept in combat (only in Berserker Stance). The first press switches stance.", fr = "Remplace M02 : Charge hors combat, Interception en combat (seulement en Posture berserker). Le premier appui change de posture.", es = "Sustituye a M02: Embestir fuera de combate, Interceptar en combate (solo en Actitud rabiosa). La primera pulsación cambia de actitud.", pt = "Substitui M02: Investida fora de combate, Interceptar em combate (só na Postura de Berserker). O primeiro toque muda a postura.", ru = "Заменяет M02: вне боя «Рывок», в бою «Перехват» (только в «Стойка берсерка»). Первое нажатие меняет стойку." }
    },
    {
      key = "M06",
      level = 36,
      name = { de = "Wirbelwind", en = "Whirlwind", fr = "Tourbillon", es = "Torbellino", pt = "Redemoinho", ru = "Вихрь" },
      body = "#showtooltip\n/cast [stance:3] {spell:1680}; {spell:2458}",
      icon = 132369,
      note = { de = "Wirbelwind gegen Gruppen (25 Wut, bis zu 4 Gegner); wechselt bei Bedarf zuerst in Berserkerhaltung. Bis zu 25 Wut nimmst du dank Taktiker und Verbesserter Taktiker mit.", en = "Whirlwind against groups (25 Rage, up to 4 enemies); switches to Berserker Stance first if needed. Thanks to Tactical Mastery and Improved Tactical Mastery you keep up to 25 Rage.", fr = "Tourbillon contre les groupes (25 points de rage, jusqu’à 4 ennemis) ; passe d’abord en Posture berserker si besoin. Grâce à Maîtrise tactique et Maîtrise tactique améliorée, vous gardez jusqu’à 25 points de rage.", es = "Huracán contra grupos (25 de ira, hasta 4 enemigos); cambia antes a Actitud rabiosa si hace falta. Gracias a Maestría táctica y Maestría táctica mejorada conservas hasta 25 de ira.", pt = "Redemoinho contra grupos (25 de raiva, até 4 inimigos); muda antes para Postura de Berserker se preciso. Com Proficiência Tática e Proficiência Tática Aprimorada você mantém até 25 de raiva.", ru = "«Вихрь» против групп (25 ед. ярости, до 4 врагов); при необходимости сначала включает «Стойка берсерка». Благодаря «Тактическое превосходство» и «Улучшенное тактическое превосходство» сохраняется до 25 ед. ярости." }
    },
    {
      key = "M07",
      level = 38,
      name = { de = "Unterbrechen", en = "Interrupt", fr = "Interrompre", es = "Interrumpir", pt = "Interromper", ru = "Прерыв." },
      body = "#showtooltip {spell:6552}\n/cast [nostance:3] {spell:2458}; [@mouseover,harm,nodead][] {spell:6552}",
      icon = 132938,
      note = { de = "Zuschlagen auf den Gegner unter dem Mauszeiger, sonst auf dein Ziel; wechselt bei Bedarf zuerst in Berserkerhaltung.", en = "Pummel on the enemy under your cursor, otherwise on your target; switches to Berserker Stance first if needed.", fr = "Volée de coups sur l’ennemi sous le curseur, sinon sur votre cible ; passe d’abord en Posture berserker si besoin.", es = "Zurrar al enemigo bajo el cursor o, si no, a tu objetivo; cambia antes a Actitud rabiosa si hace falta.", pt = "Murro no inimigo sob o cursor, senão no seu alvo; muda antes para Postura de Berserker se preciso.", ru = "«Зуботычина» по врагу под курсором, иначе по цели; при необходимости сначала включает «Стойка берсерка»." }
    },
    {
      key = "M08",
      level = 50,
      name = { de = "Tollkühnheit", en = "Burst", fr = "Témérité", es = "Temeridad", pt = "Ímpeto", ru = "Порыв" },
      body = "#showtooltip {spell:1719}\n/cast [stance:3] {spell:1719}; {spell:2458}",
      icon = 132109,
      note = { de = "Tollkühnheit für schwere Gegner; wechselt bei Bedarf zuerst in Berserkerhaltung. Du nimmst dabei 20 % mehr Schaden.", en = "Recklessness for tough enemies; switches to Berserker Stance first if needed. You take 20% more damage meanwhile.", fr = "Témérité contre les ennemis coriaces ; passe d’abord en Posture berserker si besoin. Vous subissez alors 20 % de dégâts en plus.", es = "Temeridad contra enemigos duros; cambia antes a Actitud rabiosa si hace falta. Mientras tanto recibes un 20 % más de daño.", pt = "Temeridade contra inimigos difíceis; muda antes para Postura de Berserker se preciso. Enquanto isso, você sofre 20% mais dano.", ru = "«Безрассудство» против сильных врагов; при необходимости сначала включает «Стойка берсерка». В это время вы получаете на 20% больше урона." }
    }
  },
  tips = {
    {
      level = 1,
      text = { de = "Halte Schlachtruf immer aktiv. Heldenhafter Stoß nur mit überschüssiger Wut.", en = "Keep Battle Shout up at all times. Heroic Strike only with spare Rage.", fr = "Gardez Cri de guerre actif en permanence. Frappe héroïque seulement avec de la rage en trop.", es = "Mantén Grito de guerra siempre activo. Golpe heroico solo con ira de sobra.", pt = "Mantenha Brado de Batalha sempre ativo. Golpe Heroico só com raiva sobrando.", ru = "Всегда поддерживайте «Боевой крик». «Удар героя» — только при лишней ярости." }
    },
    {
      level = 4,
      text = { de = "Kampfbeginn mit Sturmangriff (M02): bringt Wut und betäubt kurz, geht aber nur außerhalb des Kampfes. Verwunden nur auf Gegner, die ein paar Ticks überleben.", en = "Open with Charge (M02): it gives Rage and a short stun, but only works out of combat. Rend only on enemies that survive a few ticks.", fr = "Ouvrez avec Charge (M02) : elle donne de la rage et étourdit brièvement, mais seulement hors combat. Pourfendre seulement sur les ennemis qui survivent quelques tics.", es = "Empieza con Embestir (M02): da ira y aturde un momento, pero solo fuera de combate. Desgarrar solo a enemigos que aguanten unos cuantos tics.", pt = "Comece com Investida (M02): gera raiva e atordoa por pouco tempo, mas só fora de combate. Dilacerar só em inimigos que sobrevivem a alguns pulsos.", ru = "Начинайте бой с «Рывок» (M02): дает ярость и краткое оглушение, но только вне боя. «Кровопускание» — только на врагов, которые переживут несколько тиков." }
    },
    {
      level = 6,
      text = { de = "Donnerknall gegen zwei oder mehr Gegner: verlangsamt ihre Angriffe um 20 % (in Kampfhaltung oder Verteidigungshaltung).", en = "Thunder Clap against two or more enemies: slows their attacks by 20% (in Battle Stance or Defensive Stance).", fr = "Coup de tonnerre contre deux ennemis ou plus : ralentit leurs attaques de 20 % (en Posture de combat ou Posture défensive).", es = "Trueno contra dos o más enemigos: ralentiza sus ataques un 20 % (en Actitud de batalla o Actitud defensiva).", pt = "Trovoada contra dois ou mais inimigos: deixa os ataques deles 20% mais lentos (na Postura de Batalha ou Postura de Defesa).", ru = "«Удар грома» против двух и более врагов: замедляет их атаки на 20% (в «Боевая стойка» или «Оборонительная стойка»)." }
    },
    {
      level = 8,
      text = { de = "Kniesehne hält fliehende Gegner auf.", en = "Hamstring stops fleeing enemies.", fr = "Brise-genou retient les ennemis qui fuient.", es = "Seccionar frena a los enemigos que huyen.", pt = "Cortar Tendão segura inimigos que fogem.", ru = "«Подрезать сухожилия» не дает врагам сбежать." }
    },
    {
      level = 10,
      text = { de = "Erster Talentpunkt in Verbessertes Verwunden. Klassenquest für Verteidigungshaltung holen. Außerhalb des Kampfes verlierst du Wut: spare sie, wenn der Gegner fast tot ist, für den nächsten Kampf auf. Gegen zähe Gegner Rüstung zerreißen.", en = "First talent point into Improved Rend. Pick up the class quest for Defensive Stance. Out of combat you lose Rage: when the enemy is nearly dead, save it for the next fight. Sunder Armor on tough enemies.", fr = "Premier point de talent dans Pourfendre amélioré. Prenez la quête de classe pour Posture défensive. Hors combat, la rage diminue : quand l’ennemi est presque mort, gardez-la pour le combat suivant. Fracasser armure sur les ennemis coriaces.", es = "Primer punto de talento en Desgarrar mejorado. Recoge la misión de clase de Actitud defensiva. Fuera de combate pierdes ira: cuando el enemigo esté casi muerto, guárdala para el siguiente combate. Hender armadura contra enemigos duros.", pt = "Primeiro ponto de talento em Dilacerar Aprimorado. Pegue a missão de classe da Postura de Defesa. Fora de combate você perde raiva: quando o inimigo estiver quase morto, guarde-a para o próximo combate. Fender Armadura em inimigos resistentes.", ru = "Первое очко талантов — в «Улучшенное кровопускание». Возьмите классовое задание на «Оборонительная стойка». Вне боя ярость убывает: когда враг почти мертв, приберегите ее для следующего боя. Против крепких врагов — «Раскол брони»." }
    },
    {
      level = 12,
      text = { de = "Überwältigen wird nach jedem Ausweichen des Gegners frei (nur Kampfhaltung); mit M03 aus jeder Haltung erreichbar.", en = "Overpower becomes usable after every enemy dodge (Battle Stance only); M03 reaches it from any stance.", fr = "Fulgurance devient utilisable après chaque esquive de l’ennemi (Posture de combat uniquement) ; M03 y accède depuis n’importe quelle posture.", es = "Abrumar se activa tras cada esquiva del enemigo (solo Actitud de batalla); M03 lo usa desde cualquier actitud.", pt = "Subjugar fica disponível após cada esquiva do inimigo (só na Postura de Batalha); o M03 o alcança de qualquer postura.", ru = "«Превосходство» доступно после каждого уклонения врага (только «Боевая стойка»); M03 работает из любой стойки." }
    },
    {
      level = 14,
      text = { de = "Taktiker: beim Haltungswechsel behältst du bis zu 10 Wut, mit Verbesserter Taktiker später 25.", en = "Tactical Mastery: you keep up to 10 Rage when you change stances, later 25 with Improved Tactical Mastery.", fr = "Maîtrise tactique : vous gardez jusqu’à 10 points de rage en changeant de posture, plus tard 25 avec Maîtrise tactique améliorée.", es = "Maestría táctica: conservas hasta 10 de ira al cambiar de actitud, más adelante 25 con Maestría táctica mejorada.", pt = "Proficiência Tática: você mantém até 10 de raiva ao trocar de postura, depois 25 com Proficiência Tática Aprimorada.", ru = "«Тактическое превосходство»: при смене стойки сохраняется до 10 ед. ярости, позже с «Улучшенное тактическое превосходство» — 25." }
    },
    {
      level = 20,
      text = { de = "Neu: Siegesrausch nach einem Sieg (heilt 10 % deiner Gesundheit, 20 Sek. Zeit) und Zerschmettern. Gegen zwei Gegner M04 mit Umschalttaste für Spalten.", en = "New: Victory Rush after a kill (heals 10% of your health, usable for 20 sec) and Slam. Against two enemies use M04 with SHIFT key for Cleave.", fr = "Nouveau : Ivresse de la victoire après une victoire (rend 10 % de votre vie, utilisable 20 s) et Heurtoir. Contre deux ennemis, M04 avec la touche MAJ pour Enchaînement.", es = "Nuevo: Ataque de la victoria tras una muerte (cura un 10 % de tu salud, 20 s para usarlo) y Embate. Contra dos enemigos, M04 con Mayús para Mellar.", pt = "Novo: Ímpeto da Vitória após uma vitória (cura 10% da sua vida, 20 s para usar) e Batida. Contra dois inimigos, M04 com a tecla SHIFT para Cutilada.", ru = "Новое: «Победный раж» после победы (исцеляет 10% здоровья, 20 сек. на применение) и «Мощный удар». Против двух врагов — M04 с SHIFT для «Рассекающий удар»." }
    },
    {
      level = 24,
      text = { de = "Hinrichten unter 20 % Gesundheit des Ziels verbraucht deine ganze Wut. Nur nutzen, wenn der schnelle Tod wichtiger ist als Wut für den nächsten Kampf.", en = "Execute below 20% target health spends all your Rage. Only use it when a quick kill matters more than Rage for the next fight.", fr = "Exécution sous 20 % de vie de la cible consomme toute votre rage. À utiliser seulement si une mise à mort rapide compte plus que la rage pour le combat suivant.", es = "Ejecutar con el objetivo por debajo del 20 % de salud gasta toda tu ira. Úsalo solo si matar rápido importa más que la ira para el siguiente combate.", pt = "Executar abaixo de 20% de vida do alvo gasta toda a sua raiva. Use só quando matar rápido importa mais que a raiva para o próximo combate.", ru = "«Казнь» при здоровье цели ниже 20% тратит всю ярость. Применяйте, только если быстрое убийство важнее ярости для следующего боя." }
    },
    {
      level = 30,
      text = { de = "Klassenquest für Berserkerhaltung beim Lehrer deiner Hauptstadt. Weitreichende Stöße: gegen Gruppen zuerst Weitreichende Stöße in Kampfhaltung, dann Spalten; ab 36 in Berserkerhaltung wechseln und Wirbelwind.", en = "Class quest for Berserker Stance at your capital’s trainer. Sweeping Strikes: against groups use Sweeping Strikes in Battle Stance first, then Cleave; from 36 switch to Berserker Stance for Whirlwind.", fr = "Quête de classe pour Posture berserker auprès du maître de votre capitale. Attaques circulaires : contre les groupes, d’abord Attaques circulaires en Posture de combat, puis Enchaînement ; dès 36, passez en Posture berserker pour Tourbillon.", es = "Misión de clase de Actitud rabiosa con el instructor de tu capital. Golpes de barrido: contra grupos, primero Golpes de barrido en Actitud de batalla y luego Mellar; desde el 36 cambia a Actitud rabiosa para Huracán.", pt = "Missão de classe da Postura de Berserker com o instrutor da sua capital. Golpes a Esmo: contra grupos, primeiro Golpes a Esmo na Postura de Batalha, depois Cutilada; a partir do 36 mude para Postura de Berserker e use Redemoinho.", ru = "Классовое задание на «Стойка берсерка» у учителя в столице. «Размашистые удары»: против групп сначала «Размашистые удары» в «Боевая стойка», затем «Рассекающий удар»; с 36 уровня переходите в «Стойка берсерка» для «Вихрь»." }
    },
    {
      level = 31,
      text = { de = "Rausch des Blutes: halte Verwunden auf dem Ziel, dann wird Überwältigen viel öfter frei.", en = "Bloodthrill: keep Rend on the target and Overpower becomes available far more often.", fr = "Exaltation sanguinaire : maintenez Pourfendre sur la cible et Fulgurance devient bien plus souvent disponible.", es = "Fragor de la sangre: mantén Desgarrar en el objetivo y Abrumar estará disponible mucho más a menudo.", pt = "Euforia Sanguínea: mantenha Dilacerar no alvo e Subjugar ficará disponível com muito mais frequência.", ru = "«Кровавый восторг»: держите «Кровопускание» на цели, и «Превосходство» будет доступно намного чаще." }
    },
    {
      level = 36,
      text = { de = "Wirbelwind (M06) trifft bis zu 4 Gegner in 8 Metern, nur in Berserkerhaltung, 10 Sek. Abklingzeit.", en = "Whirlwind (M06) hits up to 4 enemies within 8 yards, only in Berserker Stance, 10 sec cooldown.", fr = "Tourbillon (M06) touche jusqu’à 4 ennemis à 8 mètres, seulement en Posture berserker, 10 s de recharge.", es = "Huracán (M06) golpea hasta 4 enemigos a 8 m, solo en Actitud rabiosa, 10 s de reutilización.", pt = "Redemoinho (M06) atinge até 4 inimigos a 8 m, só na Postura de Berserker, 10 s de recarga.", ru = "«Вихрь» (M06) бьет до 4 врагов в радиусе 8 м, только в «Стойка берсерка», восстановление 10 сек." }
    },
    {
      level = 38,
      text = { de = "Zuschlagen unterbricht Zauber, aber nur in Berserkerhaltung (M07). Heiler und Zauberer zuerst unterbrechen.", en = "Pummel interrupts spells, but only in Berserker Stance (M07). Interrupt healers and casters first.", fr = "Volée de coups interrompt les sorts, mais seulement en Posture berserker (M07). Interrompez d’abord soigneurs et lanceurs de sorts.", es = "Zurrar interrumpe hechizos, pero solo en Actitud rabiosa (M07). Interrumpe primero a sanadores y lanzadores.", pt = "Murro interrompe feitiços, mas só na Postura de Berserker (M07). Interrompa primeiro curandeiros e conjuradores.", ru = "«Зуботычина» прерывает заклинания, но только в «Стойка берсерка» (M07). Сначала прерывайте лекарей и заклинателей." }
    },
    {
      level = 40,
      text = { de = "Tödlicher Stoß auf Abklingzeit halten. Ab 40 kannst du beim Klassenlehrer eine zweite Talentverteilung freischalten (50 Gold); praktisch für einen Furor-Raid-Build mit 60.", en = "Keep Mortal Strike on cooldown. From 40 you can unlock a second talent set at the class trainer (50 gold); handy for a Fury raid build at 60.", fr = "Utilisez Frappe mortelle dès qu’il est prêt. Dès 40, vous pouvez débloquer une seconde répartition de talents chez le maître de classe (50 po) ; pratique pour un build de raid Fureur au niveau 60.", es = "Usa Golpe mortal siempre que esté listo. Desde el 40 puedes desbloquear un segundo reparto de talentos con el instructor de clase (50 de oro); útil para una configuración de banda de Furia a nivel 60.", pt = "Use Golpe Mortal sempre que estiver pronto. A partir do 40 você pode liberar uma segunda distribuição de talentos com o instrutor de classe (50 de ouro); útil para um build de raide de Fúria no 60.", ru = "Применяйте «Смертельный удар» при каждой возможности. С 40 уровня у учителя класса можно открыть второй набор талантов (50 золотых); пригодится для рейдового билда «Неистовство» на 60." }
    },
    {
      level = 46,
      text = { de = "Aufspießender Stoß als Füller, besonders gegen Riesen und Drachkin.", en = "Spearing Strike as a filler, especially against Giants and Dragonkin.", fr = "Frappe transperçante en bouche-trou, surtout contre les géants et les draconiens.", es = "Lanzazo como relleno, sobre todo contra gigantes y dragonantes.", pt = "Golpe Lanceador como preenchimento, sobretudo contra gigantes e dracônicos.", ru = "«Пробивающий удар» как заполнитель, особенно против великанов и драконов." }
    },
    {
      level = 50,
      text = { de = "Tollkühnheit (M08): +100 % kritische Trefferchance für 15 Sek., aber 20 % mehr erlittener Schaden und 30 Min. Abklingzeit. Nicht bei wenig Gesundheit zünden.", en = "Recklessness (M08): +100% critical strike chance for 15 sec, but 20% more damage taken and a 30 min cooldown. Don’t use it at low health.", fr = "Témérité (M08) : +100 % de chances de coup critique pendant 15 s, mais 20 % de dégâts subis en plus et 30 min de recharge. À éviter quand votre vie est basse.", es = "Temeridad (M08): +100 % de probabilidad de golpe crítico durante 15 s, pero un 20 % más de daño recibido y 30 min de reutilización. No lo uses con poca salud.", pt = "Temeridade (M08): +100% de chance de acerto crítico por 15 s, mas 20% mais dano sofrido e 30 min de recarga. Não use com pouca vida.", ru = "«Безрассудство» (M08): +100% к шансу крит. удара на 15 сек., но на 20% больше получаемого урона и восстановление 30 мин. Не применяйте при низком здоровье." }
    },
    {
      level = 58,
      text = { de = "Für Onyxias Hort brauchst du das Drachenfeueramulett im Inventar. Die Questreihe führt durch Blackrocktiefen und endet in Blackrockspitze; sie enthält Elitequests, nimm Freunde mit.", en = "For Onyxia's Lair you need the Drakefire Amulet in your bags. The quest chain leads through Blackrock Depths and ends in Blackrock Spire; it has elite quests, so bring friends.", fr = "Pour Repaire d'Onyxia, il faut l’Amulette drakefeu dans vos sacs. La suite de quêtes passe par Profondeurs de Rochenoire et se termine à Pic Rochenoire ; elle contient des quêtes élites, venez accompagné.", es = "Para Guarida de Onyxia necesitas el Amuleto Pirodraco en tus bolsas. La cadena de misiones pasa por Profundidades de Roca Negra y termina en Cumbre de Roca Negra; tiene misiones de élite, ve acompañado.", pt = "Para Covil de Onyxia você precisa do Amuleto da Chama Dracônica nas bolsas. A cadeia de missões passa por Abismo Rocha Negra e termina em Pico da Rocha Negra; tem missões de elite, leve amigos.", ru = "Для «Логово Ониксии» нужен «Амулет Пламени дракона» в сумках. Цепочка заданий проходит через «Глубины Черной горы» и заканчивается в «Вершина Черной горы»; в ней есть элитные задания, берите друзей." }
    },
    {
      level = 60,
      text = { de = "Mit 60: Für Schlachtzüge empfehlen die Guides Furor mit zwei Waffen (siehe Notizen „Endgame“). Umskillen beim Klassenlehrer in einer Hauptstadt. Die ersten Schlachtzüge öffnen am 9. Dezember 2026.", en = "At 60: for raids the guides recommend dual-wield Fury (see the “Endgame” notes). Respec at the class trainer in a capital. The first raids open on 9 December 2026.", fr = "Au niveau 60 : pour les raids, les guides conseillent Fureur à deux armes (voir les notes « Endgame »). Réinitialisez vos talents chez le maître de classe d’une capitale. Les premiers raids ouvrent le 9 décembre 2026.", es = "A nivel 60: para bandas, las guías recomiendan Furia con dos armas (ver las notas «Endgame»). Reinicia talentos con el instructor de clase de una capital. Las primeras bandas abren el 9 de diciembre de 2026.", pt = "No 60: para raides, os guias recomendam Fúria com duas armas (veja as notas “Endgame”). Redefina os talentos com o instrutor de classe de uma capital. As primeiras raides abrem em 9 de dezembro de 2026.", ru = "На 60: для рейдов гайды советуют «Неистовство» с двумя оружиями (см. заметки «Эндгейм»). Сбросить таланты можно у учителя класса в столице. Первые рейды открываются 9 декабря 2026." }
    }
  },
  notes = {
    {
      title = { de = "Haltungen und Wut", en = "Stances and Rage", fr = "Postures et rage", es = "Actitudes e ira", pt = "Posturas e raiva", ru = "Стойки и ярость" },
      text = { de = "Wut kommt aus deinen Schlägen und erlittenem Schaden. In Forever hängt die Wut pro Schlag von der Waffengeschwindigkeit ab, nicht vom Schaden; kritische Treffer geben mehr. Außerhalb des Kampfes verlierst du 1,25 Wut pro Sekunde. Taktiker behält beim Haltungswechsel 10 Wut, mit Verbesserter Taktiker 25.", en = "Rage comes from your swings and from damage taken. In Forever the Rage per swing depends on weapon speed, not damage; critical strikes give more. Out of combat you lose 1.25 Rage per second. Tactical Mastery keeps 10 Rage on a stance change, 25 with Improved Tactical Mastery.", fr = "La rage vient de vos coups et des dégâts subis. Dans Forever, la rage par coup dépend de la vitesse de l’arme, pas des dégâts ; les coups critiques en donnent plus. Hors combat, vous perdez 1,25 point de rage par seconde. Maîtrise tactique garde 10 points de rage au changement de posture, 25 avec Maîtrise tactique améliorée.", es = "La ira sale de tus golpes y del daño recibido. En Forever, la ira por golpe depende de la velocidad del arma, no del daño; los críticos dan más. Fuera de combate pierdes 1,25 de ira por segundo. Maestría táctica conserva 10 de ira al cambiar de actitud, 25 con Maestría táctica mejorada.", pt = "A raiva vem dos seus golpes e do dano sofrido. No Forever, a raiva por golpe depende da velocidade da arma, não do dano; críticos dão mais. Fora de combate você perde 1,25 de raiva por segundo. Proficiência Tática mantém 10 de raiva ao trocar de postura, 25 com Proficiência Tática Aprimorada.", ru = "Ярость дают ваши удары и полученный урон. В Forever ярость за удар зависит от скорости оружия, а не от урона; криты дают больше. Вне боя теряется 1,25 ед. ярости в секунду. «Тактическое превосходство» сохраняет 10 ед. ярости при смене стойки, с «Улучшенное тактическое превосходство» — 25." }
    },
    {
      title = { de = "Endgame: Schlachtzüge und Dungeons", en = "Endgame: raids and dungeons", fr = "Endgame : raids et donjons", es = "Endgame: bandas y mazmorras", pt = "Endgame: raides e masmorras", ru = "Эндгейм: рейды и подземелья" },
      text = { de = "Ab 9. Dezember 2026 öffnen drei Schlachtzüge der Stufe 60 mit wöchentlicher Sperre: „Tiefengrabhügel“ (10 Spieler, Eingänge über Hyjal, Winterspring und Die Schwarzschlundfeste), „Hyjalgipfel“ (20 Spieler, Hyjal) und Onyxias Hort (40 Spieler, Marschen von Dustwallow; Drachenfeueramulett im Inventar nötig, Feuerresistenz vorbereiten). Dungeons auf 58–60 sind u. a. Blackrocktiefen, Blackrockspitze, Düsterbruch, Stratholme, Scholomance, Die Schwarzschlundfeste und Die Terrasse des Formers.", en = "From 9 December 2026 three level 60 raids open with a weekly lockout: Barrow Deeps (10 players, entrances via Mount Hyjal, Winterspring and Blackmaw Hold), Hyjal Summit (20 players, Mount Hyjal) and Onyxia's Lair (40 players, Dustwallow Marsh; Drakefire Amulet needed in your bags, prepare fire resistance). Dungeons at 58–60 include Blackrock Depths, Blackrock Spire, Dire Maul, Stratholme, Scholomance, Blackmaw Hold and The Shaper's Terrace.", fr = "À partir du 9 décembre 2026, trois raids de niveau 60 ouvrent, avec un verrouillage hebdomadaire : « Profondeurs des Saisons » (10 joueurs, entrées par Mont Hyjal, Berceau-de-l’Hiver et Repaire des Noiregueules), « Sommet d’Hyjal » (20 joueurs, Mont Hyjal) et Repaire d'Onyxia (40 joueurs, Marécage d'Âprefange ; Amulette drakefeu requise dans les sacs, préparez la résistance au feu). Donjons des niveaux 58 à 60 : entre autres Profondeurs de Rochenoire, Pic Rochenoire, Hache-tripes, Stratholme, Scholomance, Repaire des Noiregueules et La terrasse du Façonneur.", es = "Desde el 9 de diciembre de 2026 abren tres bandas de nivel 60 con bloqueo semanal: «Cavernas del Túmulo» (10 jugadores, entradas por Monte Hyjal, Cuna del Invierno y Bastión Faucenegra), «Cima Hyjal» (20 jugadores, Monte Hyjal) y Guarida de Onyxia (40 jugadores, Marjal Revolcafango; necesitas el Amuleto Pirodraco en las bolsas, prepara resistencia al fuego). Mazmorras de nivel 58–60: entre otras Profundidades de Roca Negra, Cumbre de Roca Negra, La Masacre, Stratholme, Scholomance, Bastión Faucenegra y El Bancal del Creador.", pt = "A partir de 9 de dezembro de 2026 abrem três raides de nível 60 com bloqueio semanal: “Profundezas Tumulares” (10 jogadores, entradas por Monte Hyjal, Hibérnia e Gruta Bocanera), “Pico Hyjal” (20 jogadores, Monte Hyjal) e Covil de Onyxia (40 jogadores, Pântano Vadeoso; precisa do Amuleto da Chama Dracônica nas bolsas, prepare resistência a fogo). Masmorras de nível 58–60: entre outras Abismo Rocha Negra, Pico da Rocha Negra, Gládio Cruel, Stratholme, Scolomântia, Gruta Bocanera e O Terraço do Moldador.", ru = "С 9 декабря 2026 открываются три рейда 60 уровня с еженедельным сохранением: «Barrow Deeps» (10 игроков, входы через «Гора Хиджал», «Зимние Ключи» и «Крепость Черночревов»), «Hyjal Summit» (20 игроков, «Гора Хиджал») (требует проверки) и «Логово Ониксии» (40 игроков, «Пылевые топи»; нужен «Амулет Пламени дракона» в сумках, запаситесь сопротивлением огню). Подземелья 58–60 уровня, среди прочих: «Глубины Черной горы», «Вершина Черной горы», «Забытый Город», «Стратхольм», «Некроситет», «Крепость Черночревов» и «Терраса Создателя»." }
    },
    {
      title = { de = "Endgame: Raid-Talente (Furor)", en = "Endgame: raid talents (Fury)", fr = "Endgame : talents de raid (Fureur)", es = "Endgame: talentos de banda (Furia)", pt = "Endgame: talentos de raide (Fúria)", ru = "Эндгейм: рейдовые таланты (Неистовство)" },
      text = { de = "Für Schlachtzüge nennen die Forever-Guides Furor mit zwei Waffen, Punkte etwa 17/34/0 (Waffen/Furor/Schutz). Waffen: Verbessertes Verwunden, Tiefe Wunden, Durchbohren, Verbesserter Taktiker. Furor: Grausamkeit, Entfesselter Zorn, Zornige Präzision, Beidhändigkeits-Spezialisierung, Todeswunsch, Verbesserte Berserkerwut 2/2, Tollkühne Schwünge, Verbesserter Wirbelwind, Schlaghagel, Blutdurst; Wutanfall nur 4/5, weil es nur bei erlittenem Schaden auslöst. Zwei Waffen liegen gegen ein Ziel laut Simulationen vorn. Waffen (rund 32/17/2) bleibt eine Alternative. Den genauen Punkt für Punkt-Pfad nennen die Quellen nicht einheitlich (zu prüfen).", en = "For raids the Forever guides name dual-wield Fury, roughly 17/34/0 (Arms/Fury/Protection). Arms: Improved Rend, Deep Wounds, Impale, Improved Tactical Mastery. Fury: Cruelty, Unbridled Wrath, Furious Precision, Dual Wield Specialization, Death Wish, Improved Berserker Rage 2/2, Reckless Swings, Improved Whirlwind, Flurry, Bloodthirst; Enrage only 4/5, since it only triggers when you take damage. Simulations put dual wield ahead on a single target. Arms (about 32/17/2) remains an alternative. The sources don’t agree on an exact point-by-point path (to verify).", fr = "Pour les raids, les guides Forever citent Fureur à deux armes, environ 17/34/0 (Armes/Fureur/Protection). Armes : Pourfendre amélioré, Blessures profondes, Empaler, Maîtrise tactique améliorée. Fureur : Cruauté, Colère déchaînée, Précision furieuse, Spécialisation Ambidextrie, Souhait mortel, Rage berserker améliorée 2/2, Frappes téméraires, Tourbillon amélioré, Rafale, Sanguinaire ; Enrager seulement 4/5, car il ne se déclenche qu’en subissant des dégâts. Selon les simulations, deux armes sont devant sur une seule cible. Armes (environ 32/17/2) reste une alternative. Les sources ne donnent pas un parcours point par point identique (à vérifier).", es = "Para bandas, las guías de Forever indican Furia con dos armas, unos 17/34/0 (Armas/Furia/Protección). Armas: Desgarrar mejorado, Heridas profundas, Clavar, Maestría táctica mejorada. Furia: Crueldad, Cólera desbocada, Precisión furiosa, Especialización en doble empuñadura, Deseo de la Muerte, Ira rabiosa mejorada 2/2, Golpes temerarios, Torbellino mejorado, Aluvión, Sed de sangre; Enfurecer solo 4/5, porque solo se activa al recibir daño. Según simulaciones, dos armas van por delante contra un objetivo. Armas (unos 32/17/2) sigue siendo una alternativa. Las fuentes no coinciden en un orden exacto punto por punto (por comprobar).", pt = "Para raides, os guias do Forever indicam Fúria com duas armas, cerca de 17/34/0 (Armas/Fúria/Proteção). Armas: Dilacerar Aprimorado, Feridas Profundas, Empalar, Proficiência Tática Aprimorada. Fúria: Crueldade, Ira Descontrolada, Precisão Furiosa, Especialização em Duas Armas, Desejo de Matar, Raiva Incontrolada Aprimorada 2/2, Golpes Imprudentes, Redemoinho Aprimorado, Ímpeto, Sede de Sangue; Enfurecer só 4/5, porque só ativa ao sofrer dano. Segundo simulações, duas armas ficam à frente contra um alvo. Armas (cerca de 32/17/2) continua sendo alternativa. As fontes não concordam numa ordem exata ponto a ponto (a verificar).", ru = "Для рейдов гайды Forever называют «Неистовство» с двумя оружиями, примерно 17/34/0 («Оружие»/«Неистовство»/«Защита»). «Оружие»: «Улучшенное кровопускание», «Глубокие раны», «Прокалывание», «Улучшенное тактическое превосходство». «Неистовство»: «Безжалостность», «Необузданный гнев», «Неистовая точность», «Специализация на бое двумя оружиями», «Инстинкт смерти», «Улучшенная ярость берсерка» 2/2, «Безрассудные удары», «Улучшенный вихрь», «Шквал», «Кровожадность»; «Исступление» только 4/5, так как срабатывает лишь при получении урона. По симуляциям два оружия впереди против одной цели. «Оружие» (около 32/17/2) остается альтернативой. Точный порядок по очкам источники дают по-разному (требует проверки)." }
    },
    {
      title = { de = "Endgame: Umskillen", en = "Endgame: respec", fr = "Endgame : réinitialisation", es = "Endgame: reiniciar talentos", pt = "Endgame: redefinir talentos", ru = "Эндгейм: сброс талантов" },
      text = { de = "Talente setzt du beim Klassenlehrer in einer Hauptstadt zurück. Der Preis beginnt bei 1 Gold, steigt mit jedem Zurücksetzen bis 50 Gold und sinkt einmal pro Woche. Ab 40 gibt es dort eine zweite Talentverteilung (50 Gold): so kannst du Waffen zum Questen und Furor für Schlachtzüge behalten und außerhalb des Kampfes kostenlos wechseln.", en = "You reset talents at the class trainer in a capital. The price starts at 1 gold, rises with each reset up to 50 gold and drops once a week. From 40 the trainer offers a second talent set (50 gold): keep Arms for questing and Fury for raids and switch for free out of combat.", fr = "Les talents se réinitialisent chez le maître de classe d’une capitale. Le prix commence à 1 po, augmente à chaque fois jusqu’à 50 po et baisse une fois par semaine. Dès 40, le maître propose une seconde répartition (50 po) : gardez Armes pour les quêtes et Fureur pour les raids, et changez gratuitement hors combat.", es = "Los talentos se reinician con el instructor de clase de una capital. El precio empieza en 1 de oro, sube con cada reinicio hasta 50 de oro y baja una vez por semana. Desde el 40 ofrece un segundo reparto (50 de oro): conserva Armas para misiones y Furia para bandas y cambia gratis fuera de combate.", pt = "Os talentos são redefinidos com o instrutor de classe de uma capital. O preço começa em 1 de ouro, sobe a cada vez até 50 de ouro e cai uma vez por semana. A partir do 40 ele oferece uma segunda distribuição (50 de ouro): mantenha Armas para missões e Fúria para raides e troque de graça fora de combate.", ru = "Таланты сбрасываются у учителя класса в столице. Цена начинается с 1 золотого, растет с каждым сбросом до 50 золотых и раз в неделю снижается. С 40 уровня там доступен второй набор талантов (50 золотых): «Оружие» для заданий и «Неистовство» для рейдов, переключение вне боя бесплатно." }
    },
    {
      title = { de = "Endgame: Vorbereitung", en = "Endgame: preparation", fr = "Endgame : préparation", es = "Endgame: preparación", pt = "Endgame: preparação", ru = "Эндгейм: подготовка" },
      text = { de = "Einstimmung für Onyxias Hort: Die Allianz beginnt in der Brennende Steppe, die Horde im Ödland. Die Kette führt durch Blackrocktiefen und Blackrockspitze; das Blut des Drachenchampions bringt am Ende das Drachenfeueramulett. Für Furor brauchst du zwei Einhandwaffen, die Waffenhand möglichst langsam. Die Ausrüstung vor dem Schlachtzug steht im Reiter „Spielweise“. Verbrauchsgüter, bei denen Icy Veins und Method übereinstimmen: Mächtiger Wuttrank, Verdichteter Wetzstein und Verdichteter Gewichtsstein. Bei Fläschchen, Elixieren und Essen nennen sie Verschiedenes.", en = "Attunement for Onyxia's Lair: the Alliance starts in the Burning Steppes, the Horde in the Badlands. The chain runs through Blackrock Depths and Blackrock Spire; the black dragon champion’s blood finally earns the Drakefire Amulet. For Fury you need two one-handers, the main hand as slow as possible. The pre-raid gear is in the Playstyle tab. Consumables Icy Veins and Method agree on: Mighty Rage Potion, Dense Sharpening Stone and Dense Weightstone. For flasks, elixirs and food they name different things.", fr = "Accès à Repaire d'Onyxia : l’Alliance commence dans Steppes ardentes, la Horde dans Terres ingrates (Badlands). La suite passe par Profondeurs de Rochenoire et Pic Rochenoire ; le sang du champion des dragons noirs rapporte enfin l’Amulette drakefeu. En Fureur, il faut deux armes à une main, la main droite aussi lente que possible. L’équipement d’avant raid est dans l’onglet Style de jeu. Consommables sur lesquels Icy Veins et Method s’accordent : Potion de rage puissante, Pierre à aiguiser dense et Caillou dense. Pour les flacons, élixirs et la nourriture, ils citent des choses différentes.", es = "Acceso a Guarida de Onyxia: la Alianza empieza en Las Estepas Ardientes y la Horda en Tierras Inhóspitas. La cadena pasa por Profundidades de Roca Negra y Cumbre de Roca Negra; la sangre del campeón de los dragones negros da al final el Amuleto Pirodraco. Para Furia necesitas dos armas de una mano, la principal lo más lenta posible. El equipo previo a la banda está en la pestaña Estilo de juego. Consumibles en los que coinciden Icy Veins y Method: Poción de ira poderosa, Piedra de afilar densa y Piedrafuerte densa. En frascos, elixires y comida nombran cosas distintas.", pt = "Sintonização para Covil de Onyxia: a Aliança começa em Estepes Ardentes e a Horda em Ermos. A cadeia passa por Abismo Rocha Negra e Pico da Rocha Negra; o sangue do campeão dos dragões negros rende por fim o Amuleto da Chama Dracônica. Para Fúria você precisa de duas armas de uma mão, a principal o mais lenta possível. O equipamento antes da raide está na aba Estilo de jogo. Consumíveis em que Icy Veins e Method concordam: Poção Potente de Raiva, Pedra de Afiar Densa e Contrapeso Denso. Em frascos, elixires e comida citam coisas diferentes.", ru = "Допуск в «Логово Ониксии»: Альянс начинает в «Пылающие степи», Орда — в «Бесплодные земли». Цепочка идет через «Глубины Черной горы» и «Вершина Черной горы»; кровь чемпиона черных драконов в итоге приносит «Амулет Пламени дракона». Для «Неистовства» нужны два одноручных оружия, в основной руке — как можно медленнее. Снаряжение до рейда — на вкладке «Стиль игры». Расходники, в которых Icy Veins и Method сходятся: Мощное зелье ярости, Массивное точило и Массивное грузило. По флягам, эликсирам и еде они называют разное." }
    },
    {
      title = { de = "Endgame: Aufgabe in der Gruppe", en = "Endgame: your role in the group", fr = "Endgame : votre rôle dans le groupe", es = "Endgame: tu papel en el grupo", pt = "Endgame: seu papel no grupo", ru = "Эндгейм: ваша роль в группе" },
      text = { de = "Als Krieger bist du Nahkampf-Schadensmacher oder Tank. Schlachtruf stärkt die Angriffskraft des ganzen Schlachtzugs, Rüstung zerreißen senkt die Rüstung des Ziels bis zu fünfmal, Demoralisierender Ruf schwächt die Angriffskraft und Donnerknall verlangsamt die Angriffe der Gegner.", en = "As a warrior you are a melee damage dealer or a tank. Battle Shout raises the whole raid’s Attack Power, Sunder Armor lowers the target’s armor up to five times, Demoralizing Shout weakens enemy Attack Power and Thunder Clap slows enemy attacks.", fr = "En tant que guerrier, vous infligez des dégâts en mêlée ou tankez. Cri de guerre augmente la puissance d’attaque de tout le raid, Fracasser armure réduit jusqu’à cinq fois l’armure de la cible, Cri démoralisant affaiblit la puissance d’attaque ennemie et Coup de tonnerre ralentit les attaques ennemies.", es = "Como guerrero haces daño cuerpo a cuerpo o tanqueas. Grito de guerra sube el poder de ataque de toda la banda, Hender armadura reduce hasta cinco veces la armadura del objetivo, Grito desmoralizador debilita el poder de ataque enemigo y Trueno ralentiza los ataques enemigos.", pt = "Como guerreiro você causa dano corpo a corpo ou tanqueia. Brado de Batalha aumenta o Poder de Ataque de toda a raide, Fender Armadura reduz a armadura do alvo até cinco vezes, Brado Desmoralizador enfraquece o Poder de Ataque inimigo e Trovoada deixa os ataques inimigos mais lentos.", ru = "Воин наносит урон в ближнем бою или танкует. «Боевой крик» повышает силу атаки всего рейда, «Раскол брони» до пяти раз снижает броню цели, «Деморализующий крик» ослабляет силу атаки врагов, а «Удар грома» замедляет их атаки." }
    },
    {
      title = { de = "Volk: Mensch", en = "Race: Human", fr = "Race : Humain", es = "Raza: Humano", pt = "Raça: Humano", ru = "Раса: Человек" },
      text = { de = "Überlebenswille löst sofort jede Betäubung (3 Min.); Gnadenlos gibt dauerhaft +1 % kritische Trefferchance, gut für Tiefe Wunden.", en = "Will to Survive breaks any stun instantly (3 min); Ruthless gives a permanent +1% critical strike chance, good for Deep Wounds.", fr = "Volonté de survie supprime aussitôt tout étourdissement (3 min) ; Impitoyabilité donne +1 % de chances de coup critique en permanence, utile pour Blessures profondes.", es = "Voluntad de supervivencia elimina al instante cualquier aturdimiento (3 min); Crueldad da +1 % de probabilidad de golpe crítico permanente, bueno para Heridas profundas.", pt = "Desejo de Sobreviver remove na hora qualquer atordoamento (3 min); Impiedoso dá +1% de chance de acerto crítico permanente, bom para Feridas Profundas.", ru = "«Воля к жизни» мгновенно снимает любое оглушение (3 мин.); «Беспощадность» дает постоянные +1% к шансу крит. удара, полезно для «Глубокие раны»." }
    },
    {
      title = { de = "Volk: Zwerg", en = "Race: Dwarf", fr = "Race : Nain", es = "Raza: Enano", pt = "Raça: Anão", ru = "Раса: Дворф" },
      text = { de = "Steingestalt entfernt Blutung, Gift und Krankheit und senkt körperlichen Schaden 8 Sek. um 10 %: dein Notknopf. Präzision des Handwerkers gibt +1 % Trefferchance.", en = "Stoneform removes bleeds, poisons and diseases and cuts Physical damage taken by 10% for 8 sec: your emergency button. Artisan's Precision gives +1% hit chance.", fr = "Forme de pierre supprime saignements, poisons et maladies et réduit les dégâts physiques subis de 10 % pendant 8 s : votre bouton d’urgence. Précision artisanale donne +1 % de chances de toucher.", es = "Petraforma elimina sangrados, venenos y enfermedades y reduce el daño físico recibido un 10 % durante 8 s: tu botón de emergencia. Precisión de artesano da +1 % de probabilidad de golpe.", pt = "Forma de Pedra remove sangramentos, venenos e doenças e reduz o dano físico sofrido em 10% por 8 s: seu botão de emergência. Precisão do Artífice dá +1% de chance de acerto.", ru = "«Каменная форма» снимает кровотечения, яды и болезни и на 8 сек. снижает получаемый физический урон на 10%: ваша экстренная кнопка. «Точность мастера» дает +1% к меткости." }
    },
    {
      title = { de = "Volk: Nachtelf", en = "Race: Night Elf", fr = "Race : Elfe de la nuit", es = "Raza: Elfo de la noche", pt = "Raça: Elfo Noturno", ru = "Раса: Ночной эльф" },
      text = { de = "Elunes Licht gibt 15 Sek. lang +10 % kritische Trefferchance (3 Min.): für schwere Gegner, aber nicht zusammen mit Tollkühnheit, das schon +100 % gibt. Schnelligkeit: +1 % Ausweichen und +2 % Tempo beim Laufen.", en = "Elune's Light gives +10% critical strike chance for 15 sec (3 min): for tough enemies, but not together with Recklessness, which already gives +100%. Quickness: +1% dodge and +2% movement speed.", fr = "Lumière d’Élune donne +10 % de chances de coup critique pendant 15 s (3 min) : contre les ennemis coriaces, mais pas avec Témérité, qui donne déjà +100 %. Rapidité : +1 % d’esquive et +2 % de vitesse de déplacement.", es = "Luz de Elune da +10 % de probabilidad de golpe crítico durante 15 s (3 min): para enemigos duros, pero no junto con Temeridad, que ya da +100 %. Prontitud: +1 % de esquiva y +2 % de velocidad de movimiento.", pt = "Luz de Eluna dá +10% de chance de acerto crítico por 15 s (3 min): para inimigos difíceis, mas não junto com Temeridade, que já dá +100%. Rapidez: +1% de esquiva e +2% de velocidade de movimento.", ru = "«Свет Элуны» дает +10% к шансу крит. удара на 15 сек. (3 мин.): против сильных врагов, но не вместе с «Безрассудство», который уже дает +100%. «Расторопность»: +1% к уклонению и +2% к скорости передвижения." }
    },
    {
      title = { de = "Volk: Gnom", en = "Race: Gnome", fr = "Race : Gnome", es = "Raza: Gnomo", pt = "Raça: Gnomo", ru = "Раса: Гном" },
      text = { de = "Heureka!: 8 Sek. lang kosten Angriffe ohne Schaden über Zeit 10 % weniger und treffen 10 % stärker; mit Tödlicher Stoß und Hinrichten nutzen, Verwunden profitiert nicht. Entfesselungskünstler löst Verlangsamungen, Wacher Geist gibt +5 % maximale Wut.", en = "Eureka!: for 8 sec non-periodic attacks cost 10% less and deal 10% more; use it with Mortal Strike and Execute, Rend gets nothing. Escape Artist breaks slows, Expansive Mind gives +5% maximum Rage.", fr = "Eurêka ! : pendant 8 s, les attaques non périodiques coûtent 10 % de moins et infligent 10 % de plus ; à utiliser avec Frappe mortelle et Exécution, Pourfendre n’en profite pas. Maître de l'évasion libère des ralentissements, Pensée expansive donne +5 % de rage maximale.", es = "¡Eureka!: durante 8 s, los ataques no periódicos cuestan un 10 % menos y hacen un 10 % más; úsalo con Golpe mortal y Ejecutar, Desgarrar no se beneficia. Artista del escape libera de ralentizaciones, Mente expansiva da +5 % de ira máxima.", pt = "Eureca!: por 8 s, ataques não periódicos custam 10% menos e causam 10% mais; use com Golpe Mortal e Executar, Dilacerar não se beneficia. Artista da Fuga livra de lentidões, Mente Expansiva dá +5% de raiva máxima.", ru = "«Эврика!»: 8 сек. непериодические атаки стоят на 10% меньше и бьют на 10% сильнее; используйте с «Смертельный удар» и «Казнь», «Кровопускание» не усиливается. «Мастер побега» снимает замедления, «Пытливый ум» дает +5% к максимуму ярости." }
    },
    {
      title = { de = "Volk: Orc", en = "Race: Orc", fr = "Race : Orc", es = "Raza: Orco", pt = "Raça: Orc", ru = "Раса: Орк" },
      text = { de = "Kochendes Blut gibt 15 Sek. lang +10 % Angriffskraft (2 Min.): mit Tollkühnheit oder Todeswunsch zünden. Zähigkeit verkürzt Betäubungen um 20 %, Fluch brechen entfernt Flüche.", en = "Blood Fury gives +10% Attack Power for 15 sec (2 min): use it with Recklessness or Death Wish. Hardiness shortens stuns by 20%, Shatter Curse removes curses.", fr = "Fureur sanguinaire donne +10 % de puissance d’attaque pendant 15 s (2 min) : à utiliser avec Témérité ou Souhait mortel. Solidité réduit les étourdissements de 20 %, Bris de malédictions supprime les malédictions.", es = "Furia sangrienta da +10 % de poder de ataque durante 15 s (2 min): úsalo con Temeridad o Deseo de la Muerte. Firmeza acorta los aturdimientos un 20 %, Trizar maldición elimina maldiciones.", pt = "Fúria Sangrenta dá +10% de Poder de Ataque por 15 s (2 min): use com Temeridade ou Desejo de Matar. Robustez reduz atordoamentos em 20%, Estilhaçar Maldição remove maldições.", ru = "«Кровавое неистовство» дает +10% к силе атаки на 15 сек. (2 мин.): применяйте вместе с «Безрассудство» или «Инстинкт смерти». «Твердость» сокращает оглушения на 20%, «Разбивание проклятий» снимает проклятия." }
    },
    {
      title = { de = "Volk: Untoter", en = "Race: Undead", fr = "Race : Mort-vivant", es = "Raza: No-muerto", pt = "Raça: Morto-vivo", ru = "Раса: Нежить" },
      text = { de = "Wille der Verlassenen bricht Furcht, Bezauberung und Schlaf; Kannibalismus an humanoiden oder untoten Leichen spart Essen. Berührung des Grabes entzieht nebenbei Gesundheit (für Krieger 20 % Chance).", en = "Will of the Forsaken breaks fear, charm and sleep; Cannibalize on humanoid or undead corpses saves food. Touch of the Grave drains health on the side (20% chance for warriors).", fr = "Volonté des Réprouvés brise peur, charme et sommeil ; Cannibalisme sur les cadavres humanoïdes ou morts-vivants économise la nourriture. Toucher du tombeau draine de la vie au passage (20 % de chances pour les guerriers).", es = "Voluntad de los Renegados rompe miedo, embelesamiento y sueño; Canibalizar sobre cadáveres humanoides o no-muertos ahorra comida. Toque de la tumba drena salud de paso (20 % de probabilidad para guerreros).", pt = "Determinação dos Renegados quebra medo, feitiço e sono; Canibalizar em cadáveres humanoides ou mortos-vivos economiza comida. Toque do Túmulo drena vida de quebra (20% de chance para guerreiros).", ru = "«Воля Отрекшихся» снимает страх, подчинение и сон; «Каннибализм» на трупах гуманоидов и нежити экономит еду. «Могильное касание» попутно вытягивает здоровье (у воинов шанс 20%)." }
    },
    {
      title = { de = "Volk: Tauren", en = "Race: Tauren", fr = "Race : Tauren", es = "Raza: Tauren", pt = "Raça: Tauren", ru = "Раса: Таурен" },
      text = { de = "Kriegsdonner betäubt bis zu 5 Gegner in 8 Metern für 2 Sek.: Zeit für Siegesrausch oder einen Trank. Durchhaltevermögen gibt +5 % Gesundheit, Ebenenlaufen macht dich beim Laufen nach und nach schneller.", en = "War Stomp stuns up to 5 enemies within 8 yards for 2 sec: time for Victory Rush or a potion. Endurance gives +5% health, Plainsrunning makes you gradually faster while moving.", fr = "Choc martial étourdit jusqu’à 5 ennemis à 8 mètres pendant 2 s : le temps d’un Ivresse de la victoire ou d’une potion. Endurance donne +5 % de vie, Course dans les plaines vous rend peu à peu plus rapide en déplacement.", es = "Pisotón de guerra aturde hasta 5 enemigos a 8 m durante 2 s: tiempo para Ataque de la victoria o una poción. Aguante da +5 % de salud, Correr planicies te hace cada vez más rápido al moverte.", pt = "Pisada de Guerra atordoa até 5 inimigos a 8 m por 2 s: tempo para Ímpeto da Vitória ou uma poção. Resistência dá +5% de vida, Vencer Planícies deixa você cada vez mais rápido ao se mover.", ru = "«Громовая поступь» оглушает до 5 врагов в радиусе 8 м на 2 сек.: время для «Победный раж» или зелья. «Закалка» дает +5% здоровья, «Бег по равнинам» постепенно ускоряет вас при беге." }
    },
    {
      title = { de = "Volk: Troll", en = "Race: Troll", fr = "Race : Troll", es = "Raza: Trol", pt = "Raça: Troll", ru = "Раса: Тролль" },
      text = { de = "Berserker (+10 % Angriffstempo, 15 Sek.) mit Tollkühnheit oder Todeswunsch zünden. Rasche Regeneration heilt 50 % Gesundheit in 6 Sek., solange du nichts tust und keinen Schaden nimmst; das spart Essen.", en = "Use Berserking (+10% attack speed, 15 sec) with Recklessness or Death Wish. Rapid Regeneration heals 50% health over 6 sec as long as you do nothing and take no damage; it saves food.", fr = "Utilisez Berserker (+10 % de vitesse d’attaque, 15 s) avec Témérité ou Souhait mortel. Régénération rapide rend 50 % de la vie en 6 s tant que vous ne faites rien et ne subissez aucun dégât ; cela économise la nourriture.", es = "Usa Iracundia (+10 % de velocidad de ataque, 15 s) con Temeridad o Deseo de la Muerte. Regeneración rápida cura un 50 % de salud en 6 s mientras no hagas nada ni recibas daño; ahorra comida.", pt = "Use Berserk (+10% de velocidade de ataque, 15 s) com Temeridade ou Desejo de Matar. Regeneração Rápida cura 50% da vida em 6 s enquanto você não faz nada nem sofre dano; economiza comida.", ru = "Применяйте «Боевое исступление» (+10% к скорости атаки, 15 сек.) вместе с «Безрассудство» или «Инстинкт смерти». «Быстрая регенерация» восполняет 50% здоровья за 6 сек., пока вы ничего не делаете и не получаете урон; экономит еду." }
    },
    {
      title = { de = "Volk: Himmelsgeborener der Windformer", en = "Race: Windshaper Skyborne", fr = "Race : Éolide sculpte-vents", es = "Raza: Cielonato Formavientos", pt = "Raça: Celonato Moldavento", ru = "Раса: Небеснорожденный из Ваятелей ветра" },
      text = { de = "Windgesegnet gibt dauerhaft +2 % Tempo, Elementareinblick +5 % Schaden gegen Elementare. Luftwandeln lässt dich gleiten. Horde: Himmelssicht für schnelleres Laufen; Allianz: Leylinie lesen für schnellere Erholung.", en = "Wind Blessed gives a permanent +2% Haste, Elemental Insight +5% damage against Elementals. Walk on Air lets you glide. Horde: Skysight for faster running; Alliance: Read Leyline for faster recovery.", fr = "Bénédiction du vent donne +2 % de Hâte en permanence, Connaissance élémentaire +5 % de dégâts contre les élémentaires. Marche sur l’air vous fait planer. Horde : Vue céleste pour courir plus vite ; Alliance : Lecture des lignes telluriques pour récupérer plus vite.", es = "Bendición del viento da +2 % de Celeridad permanente, Perspicacia elemental +5 % de daño contra elementales. Caminar sobre el aire te permite planear. Horda: Visión cielonata para correr más rápido; Alianza: Leer línea Ley para recuperarte antes.", pt = "Benção do Vento dá +2% de Aceleração permanente, Percepção Elemental +5% de dano contra elementais. Andar no Ar permite planar. Horda: Visão do Céu para correr mais rápido; Aliança: Ler Meridiano para se recuperar mais rápido.", ru = "«Благословение ветра» дает постоянные +2% к скорости, «Знание элементалей» +5% к урону по элементалям. «Левитация» позволяет планировать. Орда: «Небесный взор» для быстрого бега; Альянс: «Чтение силовой линии» для быстрого восстановления." }
    }
  },
  playstyle = {
    about = { de = "Dieser Guide levelt als Waffen mit einer langsamen Zweihandwaffe: wenige, harte Schläge, Verwunden als Grundlage für Überwältigen über Rausch des Blutes, Krits über Tiefe Wunden und Durchbohren, ab 40 Tödlicher Stoß. Wut entsteht aus deinen Schlägen und erlittenem Schaden; in Forever hängt sie von der Waffengeschwindigkeit ab, kritische Treffer geben mehr. Du kämpfst meist in Kampfhaltung und wechselst für Wirbelwind und Zuschlagen in Berserkerhaltung. Mit 60 empfehlen die Guides für Schlachtzüge Furor mit zwei Waffen; Waffen liegt dort laut Ranglisten einige Prozent dahinter. Willst du tanken, ist Schutz mit Schild die Spec für den Haupttank. Umskillen kannst du beim Klassenlehrer, ab 40 auch mit einer zweiten Talentverteilung.", en = "This guide levels as Arms with a slow two-hander: few, hard hits, Rend as the base for Overpower through Bloodthrill, crits through Deep Wounds and Impale, Mortal Strike from 40. Rage comes from your swings and from damage taken; in Forever it depends on weapon speed, and critical strikes give more. You fight mostly in Battle Stance and switch to Berserker Stance for Whirlwind and Pummel. At 60 the guides recommend dual-wield Fury for raids; tier lists put Arms a few percent behind there. If you want to tank, Protection with a shield is the main tank spec. You can respec at the class trainer, and from 40 also use a second talent set.", fr = "Ce guide monte de niveau en Armes avec une arme à deux mains lente : peu de coups, mais puissants, Pourfendre comme base pour Fulgurance grâce à Exaltation sanguinaire, des critiques avec Blessures profondes et Empaler, Frappe mortelle à partir du niveau 40. La rage vient de vos coups et des dégâts subis ; dans Forever elle dépend de la vitesse de l’arme, et les coups critiques en donnent plus. Vous combattez surtout en Posture de combat et passez en Posture berserker pour Tourbillon et Volée de coups. Au niveau 60, les guides conseillent Fureur à deux armes pour les raids ; selon les classements, Armes y reste quelques pour cent derrière. Si vous voulez tanker, Protection avec un bouclier est la spécialisation du tank principal. Vous pouvez réinitialiser vos talents chez le maître de classe, et dès le niveau 40 utiliser une seconde répartition.", es = "Esta guía sube de nivel como Armas con un arma lenta de dos manos: pocos golpes, pero fuertes, Desgarrar como base para Abrumar gracias a Fragor de la sangre, críticos con Heridas profundas e Clavar, y Golpe mortal desde el nivel 40. La ira sale de tus golpes y del daño recibido; en Forever depende de la velocidad del arma, y los críticos dan más. Luchas sobre todo en Actitud de batalla y cambias a Actitud rabiosa para Huracán y Zurrar. A nivel 60 las guías recomiendan Furia con dos armas para bandas; según las clasificaciones, Armas queda allí unos puntos por detrás. Si quieres tanquear, Protección con escudo es la especialización del tanque principal. Puedes reiniciar talentos con el instructor de clase y, desde el nivel 40, usar una segunda distribución.", pt = "Este guia sobe de nível como Armas com uma arma lenta de duas mãos: poucos golpes, mas fortes, Dilacerar como base para Subjugar via Euforia Sanguínea, críticos com Feridas Profundas e Empalar, e Golpe Mortal a partir do nível 40. A raiva vem dos seus golpes e do dano recebido; no Forever ela depende da velocidade da arma, e acertos críticos dão mais. Você luta quase sempre em Postura de Batalha e troca para Postura de Berserker para Redemoinho e Murro. No 60 os guias recomendam Fúria com duas armas para raides; segundo os rankings, Armas fica alguns por cento atrás. Se quiser tanquear, Proteção com escudo é a especialização do tanque principal. Você pode redefinir talentos com o instrutor de classe e, a partir do 40, usar uma segunda distribuição.", ru = "Этот гайд качает воина в «Оружии» с медленным двуручным оружием: мало ударов, но сильных, «Кровопускание» как основа для «Превосходство» через «Кровавый восторг», криты через «Глубокие раны» и «Прокалывание», с 40 уровня «Смертельный удар». Ярость дают ваши удары и полученный урон; в Forever она зависит от скорости оружия, а крит. удары дают больше. Вы сражаетесь в основном в «Боевая стойка» и переходите в «Стойка берсерка» ради «Вихрь» и «Зуботычина». На 60 гайды советуют для рейдов «Неистовство» с двумя оружиями; по рейтингам «Оружие» там отстает на несколько процентов. Если хотите танковать, «Защита» со щитом — специализация главного танка. Сбросить таланты можно у учителя класса, а с 40 уровня есть и второй набор талантов." },
    phases = {
      {
        level = 1,
        title = { de = "Stufe 1–9", en = "Levels 1–9", fr = "Niveaux 1–9", es = "Niveles 1–9", pt = "Níveis 1–9", ru = "Уровни 1–9" },
        text = { de = "1. Schlachtruf vor dem Kampf.\n2. Ab 4 mit Sturmangriff eröffnen.\n3. Verwunden nur auf Gegner, die einige Ticks überleben.\n4. Ab 6 Donnerknall gegen zwei oder mehr Gegner.\n5. Heldenhafter Stoß nur mit überschüssiger Wut.\nFliehende Gegner hältst du ab 8 mit Kniesehne auf.", en = "1. Battle Shout before the fight.\n2. From 4 open with Charge.\n3. Rend only on enemies that survive a few ticks.\n4. From 6 Thunder Clap against two or more enemies.\n5. Heroic Strike only with spare Rage.\nFrom 8 stop fleeing enemies with Hamstring.", fr = "1. Cri de guerre avant le combat.\n2. À partir du niveau 4, ouvrez avec Charge.\n3. Pourfendre seulement sur les ennemis qui survivent à quelques tics.\n4. À partir du niveau 6, Coup de tonnerre contre deux ennemis ou plus.\n5. Frappe héroïque seulement avec un surplus de rage.\nÀ partir du niveau 8, arrêtez les fuyards avec Brise-genou.", es = "1. Grito de guerra antes del combate.\n2. Desde el nivel 4, abre con Embestir.\n3. Desgarrar solo en enemigos que aguanten algunos tics.\n4. Desde el nivel 6, Trueno contra dos o más enemigos.\n5. Golpe heroico solo con ira de sobra.\nDesde el nivel 8, frena a los enemigos que huyen con Seccionar.", pt = "1. Brado de Batalha antes do combate.\n2. A partir do 4, abra com Investida.\n3. Dilacerar só em inimigos que sobrevivem a alguns tiques.\n4. A partir do 6, Trovoada contra dois ou mais inimigos.\n5. Golpe Heroico só com raiva sobrando.\nA partir do 8, segure inimigos em fuga com Cortar Tendão.", ru = "1. «Боевой крик» перед боем.\n2. С 4 уровня начинайте с «Рывок».\n3. «Кровопускание» только на врагов, которые переживут несколько тиков.\n4. С 6 уровня «Удар грома» против двух и более врагов.\n5. «Удар героя» только при лишней ярости.\nС 8 уровня останавливайте убегающих врагов «Подрезать сухожилия»." },
        spells = { 6673, 100, 772, 6343, 78, 1715 }
      },
      {
        level = 10,
        title = { de = "Stufe 10–19", en = "Levels 10–19", fr = "Niveaux 10–19", es = "Niveles 10–19", pt = "Níveis 10–19", ru = "Уровни 10–19" },
        text = { de = "1. Schlachtruf, dann Sturmangriff.\n2. Verwunden (mit Verbessertes Verwunden deutlich stärker).\n3. Ab 12 Überwältigen, sobald der Gegner ausweicht.\n4. Bei zähen Gegnern Rüstung zerreißen.\n5. Heldenhafter Stoß nur mit Wutüberschuss. Ist der Gegner fast tot, Wut für den nächsten aufheben.\nAb 14 behält Taktiker beim Haltungswechsel 10 Wut.", en = "1. Battle Shout, then Charge.\n2. Rend (much stronger with Improved Rend).\n3. From 12 Overpower as soon as the enemy dodges.\n4. Sunder Armor on tough enemies.\n5. Heroic Strike only with spare Rage. If the enemy is almost dead, save Rage for the next one.\nFrom 14 Tactical Mastery keeps 10 Rage when you change stances.", fr = "1. Cri de guerre, puis Charge.\n2. Pourfendre (bien plus fort avec Pourfendre amélioré).\n3. À partir du niveau 12, Fulgurance dès que l’ennemi esquive.\n4. Fracasser armure sur les ennemis coriaces.\n5. Frappe héroïque seulement avec un surplus de rage. Si l’ennemi est presque mort, gardez la rage pour le suivant.\nÀ partir du niveau 14, Maîtrise tactique conserve 10 points de rage au changement de posture.", es = "1. Grito de guerra y luego Embestir.\n2. Desgarrar (mucho más fuerte con Desgarrar mejorado).\n3. Desde el nivel 12, Abrumar en cuanto el enemigo esquive.\n4. Hender armadura en enemigos duros.\n5. Golpe heroico solo con ira de sobra. Si el enemigo está casi muerto, guarda la ira para el siguiente.\nDesde el nivel 14, Maestría táctica conserva 10 de ira al cambiar de actitud.", pt = "1. Brado de Batalha e depois Investida.\n2. Dilacerar (bem mais forte com Dilacerar Aprimorado).\n3. A partir do 12, Subjugar assim que o inimigo se esquivar.\n4. Fender Armadura em inimigos resistentes.\n5. Golpe Heroico só com raiva sobrando. Se o inimigo estiver quase morto, guarde a raiva para o próximo.\nA partir do 14, Proficiência Tática mantém 10 de raiva ao trocar de postura.", ru = "1. «Боевой крик», затем «Рывок».\n2. «Кровопускание» (с «Улучшенное кровопускание» заметно сильнее).\n3. С 12 уровня «Превосходство», как только враг уклонится.\n4. «Раскол брони» на крепких врагов.\n5. «Удар героя» только при лишней ярости. Если враг почти мертв, сохраните ярость для следующего.\nС 14 уровня «Тактическое превосходство» сохраняет 10 ед. ярости при смене стойки." },
        spells = { 6673, 100, 772, 12286, 7384, 7386, 78, 1310185 }
      },
      {
        level = 20,
        title = { de = "Stufe 20–29", en = "Levels 20–29", fr = "Niveaux 20–29", es = "Niveles 20–29", pt = "Níveis 20–29", ru = "Уровни 20–29" },
        text = { de = "1. Schlachtruf und Verwunden halten.\n2. Donnerknall halten: er verlangsamt die Angriffe der Gegner stark.\n3. Zerschmettern direkt nach deinem eigenen Schlag.\n4. Überwältigen, sobald frei.\n5. Ab 24 Hinrichten unter 20 %, wenn ein schneller Tod wichtiger ist; es verbraucht alle Wut.\n6. Heldenhafter Stoß mit Überschuss, gegen Gruppen Spalten.\nNach dem Kampf Siegesrausch.", en = "1. Keep Battle Shout and Rend up.\n2. Keep Thunder Clap up: it slows enemy attacks a lot.\n3. Slam right after your own swing.\n4. Overpower whenever available.\n5. From 24 Execute below 20% when a quick kill matters more; it uses all your Rage.\n6. Heroic Strike with spare Rage, Cleave against groups.\nAfter the fight Victory Rush.", fr = "1. Maintenez Cri de guerre et Pourfendre.\n2. Maintenez Coup de tonnerre : il ralentit fortement les attaques ennemies.\n3. Heurtoir juste après votre propre coup.\n4. Fulgurance dès qu’il est disponible.\n5. À partir du niveau 24, Exécution sous 20 % si une mort rapide compte davantage ; il consomme toute la rage.\n6. Frappe héroïque avec un surplus, Enchaînement contre les groupes.\nAprès le combat, Ivresse de la victoire.", es = "1. Mantén Grito de guerra y Desgarrar.\n2. Mantén Trueno: ralentiza mucho los ataques enemigos.\n3. Embate justo después de tu propio golpe.\n4. Abrumar en cuanto esté disponible.\n5. Desde el nivel 24, Ejecutar por debajo del 20 % si importa más una muerte rápida; gasta toda la ira.\n6. Golpe heroico con ira de sobra, Mellar contra grupos.\nTras el combate, Ataque de la victoria.", pt = "1. Mantenha Brado de Batalha e Dilacerar.\n2. Mantenha Trovoada: ele reduz muito a velocidade de ataque dos inimigos.\n3. Batida logo depois do seu próprio golpe.\n4. Subjugar sempre que estiver disponível.\n5. A partir do 24, Executar abaixo de 20% quando uma morte rápida importa mais; gasta toda a raiva.\n6. Golpe Heroico com raiva sobrando, Cutilada contra grupos.\nDepois do combate, Ímpeto da Vitória.", ru = "1. Держите «Боевой крик» и «Кровопускание».\n2. Держите «Удар грома»: он сильно замедляет атаки врагов.\n3. «Мощный удар» сразу после своего удара.\n4. «Превосходство», как только доступен.\n5. С 24 уровня «Казнь» ниже 20%, если важнее быстро добить; тратит всю ярость.\n6. «Удар героя» при лишней ярости, против групп «Рассекающий удар».\nПосле боя «Победный раж»." },
        spells = { 6673, 772, 6343, 1240193, 7384, 5308, 78, 845 }
      },
      {
        level = 30,
        title = { de = "Stufe 30–39", en = "Levels 30–39", fr = "Niveaux 30–39", es = "Niveles 30–39", pt = "Níveis 30–39", ru = "Уровни 30–39" },
        text = { de = "1. Schlachtruf, Sturmangriff, Verwunden halten: mit Rausch des Blutes wird Überwältigen viel öfter frei.\n2. Überwältigen, sobald frei.\n3. Zerschmettern; bei zähen Gegnern Rüstung zerreißen.\n4. Hinrichten unter 20 %.\nGruppen: Weitreichende Stöße in Kampfhaltung, dann Spalten. Nach der Klassenquest ab 36 in Berserkerhaltung wechseln und Wirbelwind. Ab 38 unterbricht Zuschlagen Zauber, nur in Berserkerhaltung.", en = "1. Battle Shout, Charge, keep Rend up: with Bloodthrill Overpower becomes available far more often.\n2. Overpower whenever available.\n3. Slam; Sunder Armor on tough enemies.\n4. Execute below 20%.\nGroups: Sweeping Strikes in Battle Stance, then Cleave. After the class quest, from 36 switch to Berserker Stance for Whirlwind. From 38 Pummel interrupts spells, only in Berserker Stance.", fr = "1. Cri de guerre, Charge, maintenez Pourfendre : avec Exaltation sanguinaire, Fulgurance devient disponible bien plus souvent.\n2. Fulgurance dès qu’il est disponible.\n3. Heurtoir ; Fracasser armure sur les ennemis coriaces.\n4. Exécution sous 20 %.\nGroupes : Attaques circulaires en Posture de combat, puis Enchaînement. Après la quête de classe, à partir du niveau 36, passez en Posture berserker pour Tourbillon. À partir du niveau 38, Volée de coups interrompt les sorts, seulement en Posture berserker.", es = "1. Grito de guerra, Embestir y mantén Desgarrar: con Fragor de la sangre, Abrumar queda disponible mucho más a menudo.\n2. Abrumar en cuanto esté disponible.\n3. Embate; Hender armadura en enemigos duros.\n4. Ejecutar por debajo del 20 %.\nGrupos: Golpes de barrido en Actitud de batalla y luego Mellar. Tras la misión de clase, desde el nivel 36 cambia a Actitud rabiosa para Huracán. Desde el nivel 38, Zurrar interrumpe hechizos, solo en Actitud rabiosa.", pt = "1. Brado de Batalha, Investida e mantenha Dilacerar: com Euforia Sanguínea, Subjugar fica disponível com muito mais frequência.\n2. Subjugar sempre que estiver disponível.\n3. Batida; Fender Armadura em inimigos resistentes.\n4. Executar abaixo de 20%.\nGrupos: Golpes a Esmo em Postura de Batalha e depois Cutilada. Depois da missão de classe, a partir do 36, troque para Postura de Berserker para Redemoinho. A partir do 38, Murro interrompe feitiços, só em Postura de Berserker.", ru = "1. «Боевой крик», «Рывок», держите «Кровопускание»: с «Кровавый восторг» «Превосходство» открывается гораздо чаще.\n2. «Превосходство», как только доступен.\n3. «Мощный удар»; на крепких врагов «Раскол брони».\n4. «Казнь» ниже 20%.\nГруппы: «Размашистые удары» в «Боевая стойка», затем «Рассекающий удар». После классового задания с 36 уровня переходите в «Стойка берсерка» ради «Вихрь». С 38 уровня «Зуботычина» прерывает заклинания, только в «Стойка берсерка»." },
        spells = { 6673, 100, 772, 1289682, 7384, 1240193, 7386, 5308 }
      },
      {
        level = 40,
        title = { de = "Stufe 40–59", en = "Levels 40–59", fr = "Niveaux 40–59", es = "Niveles 40–59", pt = "Níveis 40–59", ru = "Уровни 40–59" },
        text = { de = "1. Schlachtruf, Blutrausch, Sturmangriff.\n2. Überwältigen, sobald frei.\n3. Verwunden; bei zähen Gegnern Rüstung zerreißen.\n4. Tödlicher Stoß auf Abklingzeit.\n5. Zerschmettern.\n6. Hinrichten unter 20 %.\n7. Überschüssige Wut in Heldenhafter Stoß.\nGruppen: Demoralisierender Ruf, Donnerknall, Weitreichende Stöße, dann Wirbelwind und Spalten. Ab 46 Aufspießender Stoß als Füller gegen Riesen und Drachkin, ab 50 Tollkühnheit für schwere Kämpfe.", en = "1. Battle Shout, Bloodrage, Charge.\n2. Overpower whenever available.\n3. Rend; Sunder Armor on tough enemies.\n4. Mortal Strike on cooldown.\n5. Slam.\n6. Execute below 20%.\n7. Spare Rage into Heroic Strike.\nGroups: Demoralizing Shout, Thunder Clap, Sweeping Strikes, then Whirlwind and Cleave. From 46 Spearing Strike as a filler against Giants and Dragonkin, from 50 Recklessness for hard fights.", fr = "1. Cri de guerre, Rage sanguinaire, Charge.\n2. Fulgurance dès qu’il est disponible.\n3. Pourfendre ; Fracasser armure sur les ennemis coriaces.\n4. Frappe mortelle dès qu’il est prêt.\n5. Heurtoir.\n6. Exécution sous 20 %.\n7. Le surplus de rage dans Frappe héroïque.\nGroupes : Cri démoralisant, Coup de tonnerre, Attaques circulaires, puis Tourbillon et Enchaînement. À partir du niveau 46, Frappe transperçante en bouche-trou contre les géants et les draconiens ; à partir du niveau 50, Témérité pour les combats difficiles.", es = "1. Grito de guerra, Sanguinario, Embestir.\n2. Abrumar en cuanto esté disponible.\n3. Desgarrar; Hender armadura en enemigos duros.\n4. Golpe mortal siempre que esté listo.\n5. Embate.\n6. Ejecutar por debajo del 20 %.\n7. La ira sobrante en Golpe heroico.\nGrupos: Grito desmoralizador, Trueno, Golpes de barrido y luego Huracán y Mellar. Desde el nivel 46, Lanzazo de relleno contra gigantes y dragonantes; desde el 50, Temeridad para combates duros.", pt = "1. Brado de Batalha, Fúria Sanguinária, Investida.\n2. Subjugar sempre que estiver disponível.\n3. Dilacerar; Fender Armadura em inimigos resistentes.\n4. Golpe Mortal sempre que estiver pronto.\n5. Batida.\n6. Executar abaixo de 20%.\n7. A raiva sobrando em Golpe Heroico.\nGrupos: Brado Desmoralizador, Trovoada, Golpes a Esmo e depois Redemoinho e Cutilada. A partir do 46, Golpe Lanceador como enchimento contra gigantes e dracônicos; a partir do 50, Temeridade para lutas difíceis.", ru = "1. «Боевой крик», «Кровавая ярость», «Рывок».\n2. «Превосходство», как только доступен.\n3. «Кровопускание»; на крепких врагов «Раскол брони».\n4. «Смертельный удар» при каждой возможности.\n5. «Мощный удар».\n6. «Казнь» ниже 20%.\n7. Лишняя ярость в «Удар героя».\nГруппы: «Деморализующий крик», «Удар грома», «Размашистые удары», затем «Вихрь» и «Рассекающий удар». С 46 уровня «Пробивающий удар» как заполнитель против великанов и драконов, с 50 уровня «Безрассудство» для тяжелых боев." },
        spells = { 6673, 2687, 100, 7384, 772, 7386, 12294, 1240193 }
      },
      {
        level = 60,
        title = { de = "Stufe 60: Schlachtzug (Furor)", en = "Level 60: raid (Fury)", fr = "Niveau 60 : raid (Fureur)", es = "Nivel 60: banda (Furia)", pt = "Nível 60: raide (Fúria)", ru = "Уровень 60: рейд (Неистовство)" },
        text = { de = "Zwei Einhandwaffen, Grundhaltung Berserkerhaltung.\n1. Schlachtruf halten; Rüstung zerreißen, wenn der Schlachtzug sie braucht.\n2. Wirbelwind und Blutdurst auf Abklingzeit, Wut dafür aufheben.\n3. Hinrichten unter 20 %.\n4. Bei wenig Wut kurz in Kampfhaltung für Überwältigen und Verwunden.\n5. Heldenhafter Stoß nur mit Wutüberschuss, gegen mehrere Ziele Spalten.\nTodeswunsch und Tollkühnheit für Brennphasen und die Phase unter 20 % aufheben.", en = "Two one-handers, base stance Berserker Stance.\n1. Keep Battle Shout up; Sunder Armor if the raid needs it.\n2. Whirlwind and Bloodthirst on cooldown, saving Rage for them.\n3. Execute below 20%.\n4. When low on Rage, briefly use Battle Stance for Overpower and Rend.\n5. Heroic Strike only with spare Rage, Cleave on several targets.\nSave Death Wish and Recklessness for burn phases and the phase below 20%.", fr = "Deux armes à une main, posture de base Posture berserker.\n1. Maintenez Cri de guerre ; Fracasser armure si le raid en a besoin.\n2. Tourbillon et Sanguinaire dès qu’ils sont prêts, en gardant la rage pour eux.\n3. Exécution sous 20 %.\n4. Avec peu de rage, passez brièvement en Posture de combat pour Fulgurance et Pourfendre.\n5. Frappe héroïque seulement avec un surplus de rage, Enchaînement contre plusieurs cibles.\nGardez Souhait mortel et Témérité pour les phases de burst et la phase sous 20 %.", es = "Dos armas de una mano, actitud base Actitud rabiosa.\n1. Mantén Grito de guerra; Hender armadura si la banda lo necesita.\n2. Huracán y Sed de sangre siempre que estén listos, guardando ira para ellos.\n3. Ejecutar por debajo del 20 %.\n4. Con poca ira, pasa un momento a Actitud de batalla para Abrumar y Desgarrar.\n5. Golpe heroico solo con ira de sobra, Mellar contra varios objetivos.\nGuarda Deseo de la Muerte y Temeridad para las fases de daño fuerte y la fase por debajo del 20 %.", pt = "Duas armas de uma mão, postura base Postura de Berserker.\n1. Mantenha Brado de Batalha; Fender Armadura se a raide precisar.\n2. Redemoinho e Sede de Sangue sempre que estiverem prontos, guardando raiva para eles.\n3. Executar abaixo de 20%.\n4. Com pouca raiva, passe rapidamente para Postura de Batalha para Subjugar e Dilacerar.\n5. Golpe Heroico só com raiva sobrando, Cutilada contra vários alvos.\nGuarde Desejo de Matar e Temeridade para as fases de dano forte e a fase abaixo de 20%.", ru = "Два одноручных оружия, основная стойка «Стойка берсерка».\n1. Держите «Боевой крик»; «Раскол брони», если это нужно рейду.\n2. «Вихрь» и «Кровожадность» при каждой возможности, копите для них ярость.\n3. «Казнь» ниже 20%.\n4. При нехватке ярости ненадолго в «Боевая стойка» ради «Превосходство» и «Кровопускание».\n5. «Удар героя» только при лишней ярости, против нескольких целей «Рассекающий удар».\n«Инстинкт смерти» и «Безрассудство» берегите для фаз усиленного урона и фазы ниже 20%." },
        spells = { 2458, 6673, 7386, 1680, 23881, 5308, 2457, 7384 }
      },
      {
        level = 60,
        title = { de = "Stufe 60: Tank (Schutz)", en = "Level 60: tank (Protection)", fr = "Niveau 60 : tank (Protection)", es = "Nivel 60: tanque (Protección)", pt = "Nível 60: tanque (Proteção)", ru = "Уровень 60: танк (Защита)" },
        text = { de = "Mit Schild, Grundhaltung Verteidigungshaltung.\n1. Schildblock gegen Nahkämpfer auf Abklingzeit; er löst keine globale Abklingzeit aus.\n2. Rache, sobald frei.\n3. Schildschlag, Wut dafür aufheben.\n4. Rüstung zerreißen auf 5 Stapel, dazu Donnerknall, Demoralisierender Ruf und Schlachtruf halten.\n5. Heldenhafter Stoß nur mit Wutüberschuss, gegen Gruppen Spalten.\nGruppen: zuerst Donnerknall. Notfall: Schildwall vor großem Schaden, Letztes Gefecht.", en = "With a shield, base stance Defensive Stance.\n1. Shield Block on cooldown against melee enemies; it doesn’t trigger the global cooldown.\n2. Revenge whenever available.\n3. Shield Slam, saving Rage for it.\n4. Sunder Armor to 5 stacks, and keep Thunder Clap, Demoralizing Shout and Battle Shout up.\n5. Heroic Strike only with spare Rage, Cleave against groups.\nGroups: Thunder Clap first. Emergencies: Shield Wall before heavy damage, Last Stand.", fr = "Avec un bouclier, posture de base Posture défensive.\n1. Maîtrise du blocage dès qu’il est prêt contre les ennemis de mêlée ; il ne déclenche pas le temps de recharge global.\n2. Vengeance dès qu’il est disponible.\n3. Heurt de bouclier, en gardant la rage pour lui.\n4. Fracasser armure jusqu’à 5 applications, et maintenez Coup de tonnerre, Cri démoralisant et Cri de guerre.\n5. Frappe héroïque seulement avec un surplus de rage, Enchaînement contre les groupes.\nGroupes : d’abord Coup de tonnerre. Urgences : Mur protecteur avant de gros dégâts, Dernier rempart.", es = "Con escudo, actitud base Actitud defensiva.\n1. Bloquear con escudo siempre que esté listo contra enemigos cuerpo a cuerpo; no activa el tiempo de reutilización global.\n2. Revancha en cuanto esté disponible.\n3. Embate con escudo, guardando ira para él.\n4. Hender armadura hasta 5 acumulaciones, y mantén Trueno, Grito desmoralizador y Grito de guerra.\n5. Golpe heroico solo con ira de sobra, Mellar contra grupos.\nGrupos: primero Trueno. Emergencias: Muro de escudo antes de mucho daño, Última posición.", pt = "Com escudo, postura base Postura de Defesa.\n1. Levantar Escudo sempre que estiver pronto contra inimigos corpo a corpo; não ativa a recarga global.\n2. Revanche sempre que estiver disponível.\n3. Escudada, guardando raiva para ele.\n4. Fender Armadura até 5 acúmulos, e mantenha Trovoada, Brado Desmoralizador e Brado de Batalha.\n5. Golpe Heroico só com raiva sobrando, Cutilada contra grupos.\nGrupos: primeiro Trovoada. Emergências: Muralha de Escudos antes de muito dano, Último Recurso.", ru = "Со щитом, основная стойка «Оборонительная стойка».\n1. «Блок щитом» при каждой возможности против бойцов ближнего боя; он не запускает общее восстановление.\n2. «Реванш», как только доступен.\n3. «Сокрушение щитом», копите для него ярость.\n4. «Раскол брони» до 5 стаков, а также держите «Удар грома», «Деморализующий крик» и «Боевой крик».\n5. «Удар героя» только при лишней ярости, против групп «Рассекающий удар».\nГруппы: сначала «Удар грома». Экстренно: «Глухая оборона» перед сильным уроном, «Ни шагу назад»." },
        spells = { 71, 2565, 6572, 23922, 7386, 6343, 1160, 6673 }
      }
    },
    stats = {
      {
        level = 1,
        order = { "WEAPONDPS", "STR", "HIT", "AGI", "STA" },
        note = { de = "Zuerst der Waffenschaden. Danach nennen die Quellen keine einheitliche Reihenfolge: Stärke (1 Stärke = 2 Angriffskraft), Trefferchance, Beweglichkeit (kritische Treffer) und Ausdauer. Willenskraft und Intelligenz stehen meist ganz hinten.", en = "Weapon damage first. After that the sources give no common order: Strength (1 Strength = 2 Attack Power), Hit Chance, Agility (critical strikes) and Stamina. Spirit and Intellect usually come last.", fr = "D’abord les dégâts de l’arme. Ensuite, les sources ne donnent pas d’ordre commun : Force (1 Force = 2 Puissance d’attaque), Chances de toucher, Agilité (coups critiques) et Endurance. Esprit et Intelligence arrivent le plus souvent en dernier.", es = "Primero el daño del arma. Después las fuentes no dan un orden común: Fuerza (1 Fuerza = 2 Poder de ataque), Prob. de golpe, Agilidad (golpes críticos) y Aguante. Espíritu e Inteligencia suelen ir al final.", pt = "Primeiro o dano da arma. Depois as fontes não dão uma ordem comum: Força (1 Força = 2 Poder de Ataque), Chance de acerto, Agilidade (acertos críticos) e Vigor. Espírito e Intelecto costumam ficar por último.", ru = "Сначала урон оружия. Дальше источники не дают общего порядка: Сила (1 Сила = 2 силы атаки), Меткость, Ловкость (крит. удары) и Выносливость. Дух и Интеллект обычно в самом конце." }
      },
      {
        level = 60,
        order = { "WEAPONDPS", "HIT", "CRIT", "STR", "AGI" },
        note = { de = "Trefferchance bis 8 %: dann verfehlen Spezialangriffe Bosse der Stufe 63 nicht mehr; darüber hilft sie nur noch den automatischen Angriffen mit zwei Waffen. Waffenkunde senkt das Ausweichen des Bosses, bis 6,5 % lohnt sie. Nur Wowhead stellt Waffenfertigkeit bis 305 an die erste Stelle; Icy Veins und Method nennen sie nicht (zu prüfen). 1 Stärke = 2 Angriffskraft, 20 Beweglichkeit = 1 % kritische Trefferchance.", en = "Hit Chance up to 8%: then special attacks no longer miss level 63 bosses; above that it only helps dual-wield auto attacks. Expertise lowers the boss’s dodge chance and is worth it up to 6.5%. Only Wowhead ranks weapon skill up to 305 first; Icy Veins and Method don’t list it (to verify). 1 Strength = 2 Attack Power, 20 Agility = 1% critical strike chance.", fr = "Chances de toucher jusqu’à 8 % : les techniques ne ratent alors plus les boss de niveau 63 ; au-delà, elles n’aident plus que les attaques automatiques à deux armes. L’expertise réduit l’esquive du boss et vaut le coup jusqu’à 6,5 %. Seul Wowhead place la compétence d’arme jusqu’à 305 en tête ; Icy Veins et Method ne la citent pas (à vérifier). 1 Force = 2 Puissance d’attaque, 20 Agilité = 1 % de chances de coup critique.", es = "Prob. de golpe hasta el 8 %: así las facultades ya no fallan contra jefes de nivel 63; por encima solo ayuda a los ataques automáticos con dos armas. La pericia reduce la esquiva del jefe y merece la pena hasta el 6,5 %. Solo Wowhead pone la habilidad con armas hasta 305 en primer lugar; Icy Veins y Method no la mencionan (por comprobar). 1 Fuerza = 2 Poder de ataque, 20 Agilidad = 1 % de probabilidad de golpe crítico.", pt = "Chance de acerto até 8%: assim as habilidades não erram mais chefes de nível 63; acima disso só ajuda os ataques automáticos com duas armas. Especialização reduz a esquiva do chefe e vale a pena até 6,5%. Só o Wowhead coloca a perícia com armas até 305 em primeiro lugar; Icy Veins e Method não a citam (a verificar). 1 Força = 2 Poder de Ataque, 20 Agilidade = 1% de chance de acerto crítico.", ru = "Меткость до 8%: тогда особые атаки не промахиваются по боссам 63 уровня; выше она помогает только автоатакам с двумя оружиями. Мастерство снижает шанс уклонения босса и полезно до 6,5%. Только Wowhead ставит навык владения оружием до 305 на первое место; Icy Veins и Method его не называют (требует проверки). 1 Сила = 2 силы атаки, 20 Ловкости = 1% шанса крит. удара." },
        title = { de = "Furor (Schlachtzug)", en = "Fury (raid)", fr = "Fureur (raid)", es = "Furia (banda)", pt = "Fúria (raide)", ru = "Неистовство (рейд)" }
      },
      {
        level = 60,
        order = { "STA", "HIT", "CRIT", "ARMOR", "AGI", "STR", "DEF" },
        note = { de = "Zuerst Waffenkunde bis 6,5 % (der Boss weicht nicht mehr aus) und Trefferchance bis 8 %. Ausdauer ist der wichtigste Überlebenswert. Verteidigung 440 verhindert normale kritische Treffer von Bossen; Schildblock deckt das nur kurz ab. Die Quellen raten zu einer Mischung aus Angriff und Verteidigung statt zu Extremen.", en = "First Expertise up to 6.5% (the boss no longer dodges) and Hit Chance up to 8%. Stamina is the most important survival stat. 440 Defense stops normal critical hits from bosses; Shield Block only covers that briefly. The sources advise a mix of offense and defense rather than extremes.", fr = "D’abord l’expertise jusqu’à 6,5 % (le boss n’esquive plus) et les chances de toucher jusqu’à 8 %. L’Endurance est la caractéristique de survie la plus importante. 440 en Défense empêche les coups critiques normaux des boss ; Maîtrise du blocage ne le couvre que brièvement. Les sources conseillent un mélange d’attaque et de défense plutôt que les extrêmes.", es = "Primero pericia hasta el 6,5 % (el jefe ya no esquiva) y Prob. de golpe hasta el 8 %. El Aguante es el atributo de supervivencia más importante. 440 de Defensa evita los golpes críticos normales de los jefes; Bloquear con escudo solo lo cubre un momento. Las fuentes aconsejan mezclar ataque y defensa en vez de ir a los extremos.", pt = "Primeiro Especialização até 6,5% (o chefe não se esquiva mais) e Chance de acerto até 8%. Vigor é o atributo de sobrevivência mais importante. 440 de Defesa impede os acertos críticos normais dos chefes; Levantar Escudo só cobre isso por pouco tempo. As fontes recomendam misturar ataque e defesa em vez de ir aos extremos.", ru = "Сначала мастерство до 6,5% (босс больше не уклоняется) и меткость до 8%. Выносливость — главная характеристика для выживания. 440 защиты исключают обычные крит. удары боссов; «Блок щитом» закрывает это лишь ненадолго. Источники советуют сочетать атаку и защиту, а не уходить в крайности." },
        title = { de = "Tank (Schutz)", en = "Tank (Protection)", fr = "Tank (Protection)", es = "Tanque (Protección)", pt = "Tanque (Proteção)", ru = "Танк (Защита)" }
      }
    },
    gear = {
      {
        level = 20,
        title = { de = "Ab Stufe 20", en = "From level 20", fr = "Dès le niveau 20", es = "Desde nivel 20", pt = "A partir do nível 20", ru = "С 20 уровня" },
        items = {
          {
            slot = "TWOHAND",
            item = 872,
            alt = { 270018, 251533 },
            place = { de = "Höhlen des Wehklagens", en = "Wailing Caverns", fr = "Cavernes des Lamentations", es = "Cuevas de los Lamentos", pt = "Caverna Ululante", ru = "Пещеры Стенаний" },
            how = "drop",
            note = { de = "Die Alternativen sind Questbelohnungen.", en = "The alternatives are quest rewards.", fr = "Les alternatives sont des récompenses de quête.", es = "Las alternativas son recompensas de misión.", pt = "As alternativas são recompensas de missão.", ru = "Альтернативы — награды за задания." }
          },
          {
            slot = "HEAD",
            item = 250528,
            how = "craft"
          },
          {
            slot = "BACK",
            item = 279865,
            how = "quest"
          },
          {
            slot = "CHEST",
            item = 6627,
            alt = { 250488 },
            place = { de = "Höhlen des Wehklagens", en = "Wailing Caverns", fr = "Cavernes des Lamentations", es = "Cuevas de los Lamentos", pt = "Caverna Ululante", ru = "Пещеры Стенаний" },
            how = "drop",
            note = { de = "Alternative Kettenhemd des Veteranen aus der Schmiedekunst.", en = "Alternative Veteran's Chain Shirt from Blacksmithing.", fr = "Alternative Cotte d’anneaux de vétéran par la forge.", es = "Alternativa Camisa de anillas de veterano de herrería.", pt = "Alternativa Camisa Encadeada do Veterano de ferraria.", ru = "Альтернатива Плетеная рубашка ветерана — кузнечное дело." }
          },
          {
            slot = "HANDS",
            item = 271208,
            place = { de = "Ruinen von Lordaeron", en = "Ruins of Lordaeron", fr = "Ruines de Lordaeron", es = "Ruinas de Lordaeron", pt = "Ruínas de Lordaeron", ru = "Руины Лордерона" },
            how = "drop"
          },
          {
            slot = "WAIST",
            item = 6460,
            alt = { 250513 },
            place = { de = "Höhlen des Wehklagens", en = "Wailing Caverns", fr = "Cavernes des Lamentations", es = "Cuevas de los Lamentos", pt = "Caverna Ululante", ru = "Пещеры Стенаний" },
            how = "drop",
            note = { de = "Alternative Kettengürtel des Veteranen aus der Schmiedekunst.", en = "Alternative Veteran's Chain Belt from Blacksmithing.", fr = "Alternative Ceinture de vétéran en anneaux par la forge.", es = "Alternativa Cinturón de anillas de veterano de herrería.", pt = "Alternativa Cinto Encadeado do Veterano de ferraria.", ru = "Альтернатива Плетеный пояс ветерана — кузнечное дело." }
          },
          {
            slot = "LEGS",
            item = 250493,
            how = "craft"
          },
          {
            slot = "FINGER",
            item = 6414,
            how = "quest"
          }
        }
      },
      {
        level = 30,
        title = { de = "Ab Stufe 30", en = "From level 30", fr = "Dès le niveau 30", es = "Desde nivel 30", pt = "A partir do nível 30", ru = "С 30 уровня" },
        items = {
          {
            slot = "TWOHAND",
            item = 6975,
            alt = { 6977, 6976 },
            place = { de = "Alteracgebirge", en = "Alterac Mountains", fr = "Montagnes d'Alterac", es = "Montañas de Alterac", pt = "Montanhas de Alterac", ru = "Альтеракские горы" },
            how = "quest",
            note = { de = "Klassenquest ab 30 mit Elitegegner der Stufe 40; die Axt passt am besten zu Waffenmeister.", en = "Class quest from 30 with a level 40 elite; the axe suits Weaponmaster best.", fr = "Quête de classe dès le niveau 30 avec un élite de niveau 40 ; la hache convient le mieux à Maître d’armes.", es = "Misión de clase desde el nivel 30 con un élite de nivel 40; el hacha es la que mejor encaja con Maestro de armas.", pt = "Missão de classe a partir do 30 com um elite de nível 40; o machado combina melhor com Mestre de Armas.", ru = "Классовое задание с 30 уровня с элитным врагом 40 уровня; топор лучше всего подходит к «Мастер боя»." }
          },
          {
            slot = "HEAD",
            item = 6686,
            alt = { 250528 },
            place = { de = "Kral von Razorfen", en = "Razorfen Kraul", fr = "Kraal de Tranchebauge", es = "Horado Rajacieno", pt = "Urzal dos Tuscos", ru = "Лабиринты Иглошкурых" },
            how = "drop",
            note = { de = "Alternative Versilberter Kettenhelm des Veteranen aus der Schmiedekunst.", en = "Alternative Veteran's Silvered Chain Helm from Blacksmithing.", fr = "Alternative Heaume de vétéran en anneaux argentés par la forge.", es = "Alternativa Yelmo de anillas bañado en plata de veterano de herrería.", pt = "Alternativa Elmo Encadeado Prateado do Veterano de ferraria.", ru = "Альтернатива Посеребренный плетеный шлем ветерана — кузнечное дело." }
          },
          {
            slot = "CHEST",
            item = 7133,
            alt = { 6972 },
            how = "quest",
            note = { de = "Krieger-Questbelohnung ab Stufe 20 für die Horde („Brutal Hauberk“, Questlevel 30); die Alternative ist das gleiche Stück aus der Allianz-Quest „Furen's Armor“ (Questlevel 28).", en = "Warrior quest reward from level 20 for the Horde (“Brutal Hauberk”, quest level 30); the alternative is the same piece from the Alliance quest “Furen's Armor” (quest level 28).", fr = "Récompense de quête de guerrier dès le niveau 20 pour la Horde (« Brutal Hauberk », quête de niveau 30) ; l’alternative est la même pièce, issue de la quête de l’Alliance « Furen's Armor » (quête de niveau 28).", es = "Recompensa de misión de guerrero desde el nivel 20 para la Horda («Brutal Hauberk», misión de nivel 30); la alternativa es la misma pieza de la misión de la Alianza «Furen's Armor» (misión de nivel 28).", pt = "Recompensa de missão de guerreiro a partir do nível 20 para a Horda (“Brutal Hauberk”, missão de nível 30); a alternativa é a mesma peça da missão da Aliança “Furen's Armor” (missão de nível 28).", ru = "Награда за задание воина с 20-го уровня для Орды («Brutal Hauberk», задание 30-го уровня); альтернатива — такой же предмет из задания Альянса «Furen's Armor» (задание 28-го уровня)." }
          },
          {
            slot = "WAIST",
            item = 273023,
            alt = { 250556 },
            place = { de = "Ausgrabungsstätte: Sumpfland", en = "Excavation Site: Wetlands", fr = "Excavations : les Paluns", es = "Excavación: Los Humedales", pt = "Sítio de Escavação: Pantanal", ru = "Раскопки: Болотина" },
            how = "drop",
            note = { de = "Alternative Gürtel des Offiziers aus der Schmiedekunst.", en = "Alternative Officer's Belt from Blacksmithing.", fr = "Alternative Ceinture d’officier par la forge.", es = "Alternativa Cinturón de oficial de herrería.", pt = "Alternativa Cinto do Oficial de ferraria.", ru = "Альтернатива Пояс офицера — кузнечное дело." }
          },
          {
            slot = "LEGS",
            item = 2545,
            how = "quest"
          },
          {
            slot = "FINGER",
            item = 17694,
            how = "quest"
          }
        }
      },
      {
        level = 60,
        title = { de = "Vor dem Schlachtzug: Furor (Stufe 60)", en = "Pre-raid: Fury (level 60)", fr = "Avant les raids : Fureur (niveau 60)", es = "Antes de bandas: Furia (nivel 60)", pt = "Pré-raide: Fúria (nível 60)", ru = "До рейдов: Неистовство (60 уровень)" },
        items = {
          {
            slot = "HEAD",
            item = 12640,
            how = "craft"
          },
          {
            slot = "NECK",
            item = 15411,
            alt = { 19491 },
            how = "quest",
            note = { de = "Questbelohnung; die Alternative gibt es beim Dunkelmond-Jahrmarkt.", en = "Quest reward; the alternative comes from the Darkmoon Faire.", fr = "Récompense de quête ; l’alternative s’obtient à la foire de Sombrelune.", es = "Recompensa de misión; la alternativa se consigue en la Feria de la Luna Negra.", pt = "Recompensa de missão; a alternativa vem da Feira de Negraluna.", ru = "Награда за задание; альтернатива — с Ярмарки Новолуния." }
          },
          {
            slot = "SHOULDER",
            item = 22241,
            place = { de = "Blackrocktiefen", en = "Blackrock Depths", fr = "Profondeurs de Rochenoire", es = "Profundidades de Roca Negra", pt = "Abismo Rocha Negra", ru = "Глубины Черной горы" },
            how = "drop"
          },
          {
            slot = "BACK",
            item = 272414,
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "Händler in der Beutebucht für 75 Angelaufener Real aus Undermine (von Dungeonbossen ab Stufe 55).", en = "Vendor in Booty Bay for 75 Tarnished Undermine Real (from dungeon bosses level 55+).", fr = "Marchand à Baie-du-Butin pour 75 Réal de Terremine terni (boss de donjon de niveau 55+).", es = "Vendedor en Bahía del Botín por 75 Real deslustrado de Minahonda (de jefes de mazmorra de nivel 55+).", pt = "Vendedor na Angra do Butim por 75 Real da Inframina Desgastado (de chefes de masmorra nível 55+).", ru = "Торговец в Пиратской Бухте за 75 Потускневший реал Нижней шахты (с боссов подземелий 55+ уровня)." }
          },
          {
            slot = "CHEST",
            item = 252484,
            alt = { 252483 },
            how = "craft"
          },
          {
            slot = "WRIST",
            item = 12936,
            alt = { 19578 },
            place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
            how = "drop",
            note = { de = "Alternative Berserkerarmschienen: PvP-Ruf, ehrfürchtig.", en = "Alternative Berserker Bracers: PvP reputation, Exalted.", fr = "Alternative Brassards de berserker : réputation JcJ, exalté.", es = "Alternativa Brazales de rabioso: reputación JcJ, exaltado.", pt = "Alternativa Braçadeiras do Berserker: reputação JxJ, exaltado.", ru = "Альтернатива Наручи берсерка: PvP-репутация, превознесение." }
          },
          {
            slot = "HANDS",
            item = 272095,
            alt = { 15063 },
            how = "reputation",
            note = { de = "Ruf „Darkspear-Räuber“, ehrfürchtig. Alternative Teufelssaurierstulpen aus der Lederverarbeitung.", en = "“Darkspear Raiders” reputation, Exalted. Alternative Devilsaur Gauntlets from Leatherworking.", fr = "Réputation « Chevaucheurs et chevaucheuses sombrelances », exalté. Alternative Gantelets diablosaures par le travail du cuir.", es = "Reputación «Asaltantes Lanza Negra», exaltado. Alternativa Guanteletes de demosaurio de peletería.", pt = "Reputação “Saqueadores Lançanegra”, exaltado. Alternativa Manoplas de Demossauro de couraria.", ru = "Репутация «Налетчики Черного Копья», превознесение. Альтернатива Рукавицы девизавра — кожевничество." }
          },
          {
            slot = "WAIST",
            item = 272403,
            alt = { 16482, 16547 },
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "Händler in der Beutebucht für 100 Angelaufener Real aus Undermine. Alternative: PvP-Rang-Gürtel.", en = "Vendor in Booty Bay for 100 Tarnished Undermine Real. Alternative: PvP rank belt.", fr = "Marchand à Baie-du-Butin pour 100 Réal de Terremine terni. Alternative : ceinture de rang JcJ.", es = "Vendedor en Bahía del Botín por 100 Real deslustrado de Minahonda. Alternativa: cinturón de rango JcJ.", pt = "Vendedor na Angra do Butim por 100 Real da Inframina Desgastado. Alternativa: cinto de patente JxJ.", ru = "Торговец в Пиратской Бухте за 100 Потускневший реал Нижней шахты. Альтернатива: PvP-пояс за звание." }
          },
          {
            slot = "LEGS",
            item = 15062,
            alt = { 22651, 22672 },
            how = "craft",
            note = { de = "Lederverarbeitung. Alternativ PvP-Ruf, ehrfürchtig (Horde/Allianz).", en = "Leatherworking. Alternatively PvP reputation, Exalted (Horde/Alliance).", fr = "Travail du cuir. Sinon réputation JcJ, exalté (Horde/Alliance).", es = "Peletería. Si no, reputación JcJ, exaltado (Horda/Alianza).", pt = "Couraria. Ou reputação JxJ, exaltado (Horda/Aliança).", ru = "Кожевничество. Либо PvP-репутация, превознесение (Орда/Альянс)." }
          },
          {
            slot = "FEET",
            item = 287033,
            alt = { 226857 },
            place = { de = "Die Schwarzschlundfeste", en = "Blackmaw Hold", fr = "Repaire des Noiregueules", es = "Bastión Faucenegra", pt = "Gruta Bocanera", ru = "Крепость Черночревов" },
            how = "drop",
            note = { de = "Gibt Waffenkunde statt Ausdauer. Die Alternative stammt aus der Krieger-Questreihe für Set 0.5; ihre Trefferchance verliert über der Obergrenze an Wert.", en = "Gives Expertise instead of Stamina. The alternative comes from the warrior Tier 0.5 quest chain; its Hit Chance loses value above the cap.", fr = "Donne de l’expertise au lieu d’Endurance. L’alternative vient de la suite de quêtes du set 0.5 du guerrier ; ses chances de toucher perdent de la valeur au-delà du plafond.", es = "Da pericia en vez de Aguante. La alternativa sale de la cadena de misiones del conjunto 0.5 del guerrero; su Prob. de golpe pierde valor por encima del límite.", pt = "Dá Especialização em vez de Vigor. A alternativa vem da sequência de missões do conjunto 0.5 do guerreiro; a Chance de acerto perde valor acima do limite.", ru = "Дает мастерство вместо выносливости. Альтернатива — из цепочки заданий воина на комплект 0.5; ее меткость теряет ценность выше предела." }
          },
          {
            slot = "FINGER",
            item = 272408,
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "Händler in der Beutebucht für 75 Angelaufener Real aus Undermine.", en = "Vendor in Booty Bay for 75 Tarnished Undermine Real.", fr = "Marchand à Baie-du-Butin pour 75 Réal de Terremine terni.", es = "Vendedor en Bahía del Botín por 75 Real deslustrado de Minahonda.", pt = "Vendedor na Angra do Butim por 75 Real da Inframina Desgastado.", ru = "Торговец в Пиратской Бухте за 75 Потускневший реал Нижней шахты." }
          },
          {
            slot = "FINGER",
            item = 19325,
            how = "pvp",
            note = { de = "PvP-Ruf, ehrfürchtig.", en = "PvP reputation, Exalted.", fr = "Réputation JcJ, exalté.", es = "Reputación JcJ, exaltado.", pt = "Reputação JxJ, exaltado.", ru = "PvP-репутация, превознесение." }
          },
          {
            slot = "TRINKET",
            item = 13965,
            place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
            how = "quest"
          },
          {
            slot = "TRINKET",
            item = 22321,
            place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
            how = "drop"
          },
          {
            slot = "MAINHAND",
            item = 11684,
            alt = { 22384 },
            place = { de = "Blackrocktiefen", en = "Blackrock Depths", fr = "Profondeurs de Rochenoire", es = "Profundidades de Roca Negra", pt = "Abismo Rocha Negra", ru = "Глубины Черной горы" },
            how = "drop",
            note = { de = "Die Waffenhand möglichst langsam. Alternative Willensbrecher aus der Schmiedekunst.", en = "Keep the main hand as slow as possible. Alternative Persuader from Blacksmithing.", fr = "La main droite aussi lente que possible. Alternative Eloquente par la forge.", es = "La mano principal, lo más lenta posible. Alternativa Persuasor de herrería.", pt = "A mão principal o mais lenta possível. Alternativa Persuasor de ferraria.", ru = "Основное оружие как можно медленнее. Альтернатива Довод — кузнечное дело." }
          },
          {
            slot = "OFFHAND",
            item = 871,
            alt = { 22384 },
            how = "drop",
            note = { de = "Weltbeute, oft im Auktionshaus. Alternative: ein zweiter Willensbrecher.", en = "World drop, often on the Auction House. Alternative: a second Persuader.", fr = "Butin aléatoire, souvent à l’hôtel des ventes. Alternative : un second Eloquente.", es = "Botín del mundo, a menudo en la casa de subastas. Alternativa: un segundo Persuasor.", pt = "Saque mundial, muitas vezes na casa de leilões. Alternativa: um segundo Persuasor.", ru = "Случайная добыча, часто на аукционе. Альтернатива: второй Довод." }
          },
          {
            slot = "TWOHAND",
            item = 647,
            alt = { 12592 },
            how = "drop",
            note = { de = "Nur für Furor mit Zweihandwaffe; Weltbeute. Alternative aus Blackrockspitze.", en = "Only for two-handed Fury; world drop. Alternative from Blackrock Spire.", fr = "Seulement pour Fureur à deux mains ; butin aléatoire. Alternative à Pic Rochenoire.", es = "Solo para Furia a dos manos; botín del mundo. Alternativa de Cumbre de Roca Negra.", pt = "Só para Fúria de duas mãos; saque mundial. Alternativa de Pico da Rocha Negra.", ru = "Только для «Неистовства» с двуручным оружием; случайная добыча. Альтернатива — из Вершина Черной горы." }
          },
          {
            slot = "RANGED",
            item = 19107,
            alt = { 12651 },
            how = "pvp",
            note = { de = "PvP-Quest. Alternative aus Blackrockspitze.", en = "PvP quest. Alternative from Blackrock Spire.", fr = "Quête JcJ. Alternative à Pic Rochenoire.", es = "Misión JcJ. Alternativa de Cumbre de Roca Negra.", pt = "Missão JxJ. Alternativa de Pico da Rocha Negra.", ru = "PvP-задание. Альтернатива — из Вершина Черной горы." }
          }
        }
      },
      {
        level = 60,
        title = { de = "Vor dem Schlachtzug: Tank (Stufe 60)", en = "Pre-raid: tank (level 60)", fr = "Avant les raids : tank (niveau 60)", es = "Antes de bandas: tanque (nivel 60)", pt = "Pré-raide: tanque (nível 60)", ru = "До рейдов: танк (60 уровень)" },
        items = {
          {
            slot = "HEAD",
            item = 12640,
            how = "craft"
          },
          {
            slot = "NECK",
            item = 19491,
            how = "quest",
            note = { de = "Abgabe beim Dunkelmond-Jahrmarkt.", en = "Turn-in at the Darkmoon Faire.", fr = "À rendre à la foire de Sombrelune.", es = "Se entrega en la Feria de la Luna Negra.", pt = "Entregue na Feira de Negraluna.", ru = "Сдается на Ярмарке Новолуния." }
          },
          {
            slot = "SHOULDER",
            item = 226867,
            how = "quest",
            note = { de = "Krieger-Questreihe für Set 0.5.", en = "Warrior Tier 0.5 quest chain.", fr = "Suite de quêtes du set 0.5 du guerrier.", es = "Cadena de misiones del conjunto 0.5 del guerrero.", pt = "Sequência de missões do conjunto 0.5 do guerreiro.", ru = "Цепочка заданий воина на комплект 0.5." }
          },
          {
            slot = "BACK",
            item = 272415,
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "Händler in der Beutebucht für 75 Angelaufener Real aus Undermine.", en = "Vendor in Booty Bay for 75 Tarnished Undermine Real.", fr = "Marchand à Baie-du-Butin pour 75 Réal de Terremine terni.", es = "Vendedor en Bahía del Botín por 75 Real deslustrado de Minahonda.", pt = "Vendedor na Angra do Butim por 75 Real da Inframina Desgastado.", ru = "Торговец в Пиратской Бухте за 75 Потускневший реал Нижней шахты." }
          },
          {
            slot = "CHEST",
            item = 12895,
            how = "quest"
          },
          {
            slot = "WRIST",
            item = 226865,
            how = "quest",
            note = { de = "Krieger-Questreihe für Set 0.5.", en = "Warrior Tier 0.5 quest chain.", fr = "Suite de quêtes du set 0.5 du guerrier.", es = "Cadena de misiones del conjunto 0.5 del guerrero.", pt = "Sequência de missões do conjunto 0.5 do guerreiro.", ru = "Цепочка заданий воина на комплект 0.5." }
          },
          {
            slot = "HANDS",
            item = 226870,
            how = "quest",
            note = { de = "Krieger-Questreihe für Set 0.5.", en = "Warrior Tier 0.5 quest chain.", fr = "Suite de quêtes du set 0.5 du guerrier.", es = "Cadena de misiones del conjunto 0.5 del guerrero.", pt = "Sequência de missões do conjunto 0.5 do guerreiro.", ru = "Цепочка заданий воина на комплект 0.5." }
          },
          {
            slot = "WAIST",
            item = 272403,
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "Händler in der Beutebucht für 100 Angelaufener Real aus Undermine.", en = "Vendor in Booty Bay for 100 Tarnished Undermine Real.", fr = "Marchand à Baie-du-Butin pour 100 Réal de Terremine terni.", es = "Vendedor en Bahía del Botín por 100 Real deslustrado de Minahonda.", pt = "Vendedor na Angra do Butim por 100 Real da Inframina Desgastado.", ru = "Торговец в Пиратской Бухте за 100 Потускневший реал Нижней шахты." }
          },
          {
            slot = "LEGS",
            item = 13498,
            place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
            how = "drop"
          },
          {
            slot = "FEET",
            item = 287033,
            place = { de = "Die Schwarzschlundfeste", en = "Blackmaw Hold", fr = "Repaire des Noiregueules", es = "Bastión Faucenegra", pt = "Gruta Bocanera", ru = "Крепость Черночревов" },
            how = "drop"
          },
          {
            slot = "FINGER",
            item = 19325,
            how = "pvp",
            note = { de = "PvP-Ruf, ehrfürchtig.", en = "PvP reputation, Exalted.", fr = "Réputation JcJ, exalté.", es = "Reputación JcJ, exaltado.", pt = "Reputação JxJ, exaltado.", ru = "PvP-репутация, превознесение." }
          },
          {
            slot = "FINGER",
            item = 272408,
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor"
          },
          {
            slot = "TRINKET",
            item = 272437,
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "Für 125 Angelaufener Real aus Undermine; Waffenkunde gegen Ausweichen und Parieren des Bosses.", en = "For 125 Tarnished Undermine Real; Expertise against the boss’s dodges and parries.", fr = "Pour 125 Réal de Terremine terni ; expertise contre les esquives et parades du boss.", es = "Por 125 Real deslustrado de Minahonda; pericia contra las esquivas y paradas del jefe.", pt = "Por 125 Real da Inframina Desgastado; Especialização contra esquivas e aparos do chefe.", ru = "За 125 Потускневший реал Нижней шахты; мастерство против уклонений и парирований босса." }
          },
          {
            slot = "TRINKET",
            item = 18466,
            place = { de = "Düsterbruch", en = "Dire Maul", fr = "Hache-tripes", es = "La Masacre", pt = "Gládio Cruel", ru = "Забытый Город" },
            how = "quest"
          },
          {
            slot = "MAINHAND",
            item = 11684,
            place = { de = "Blackrocktiefen", en = "Blackrock Depths", fr = "Profondeurs de Rochenoire", es = "Profundidades de Roca Negra", pt = "Abismo Rocha Negra", ru = "Глубины Черной горы" },
            how = "drop"
          },
          {
            slot = "SHIELD",
            item = 19321,
            how = "pvp",
            note = { de = "PvP-Ruf, ehrfürchtig.", en = "PvP reputation, Exalted.", fr = "Réputation JcJ, exalté.", es = "Reputación JcJ, exaltado.", pt = "Reputação JxJ, exaltado.", ru = "PvP-репутация, превознесение." }
          },
          {
            slot = "RANGED",
            item = 18323,
            place = { de = "Düsterbruch", en = "Dire Maul", fr = "Hache-tripes", es = "La Masacre", pt = "Gládio Cruel", ru = "Забытый Город" },
            how = "drop"
          }
        }
      }
    },
    sources = { "Icy Veins", "Wowhead", "Warcraft Tavern", "Mobalytics", "Method", "Blizzard", "warcraft.wiki.gg" }
  }
})
