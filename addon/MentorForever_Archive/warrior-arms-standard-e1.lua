-- Mentor Forever: edition 1 of the built-in guide warrior-arms-standard, kept so players can stay on it.
-- Written by tools/guides/archive_guide.py from MentorForever_Warrior/Guide.lua; do not edit by hand.
MentorForever.RegisterArchivedGuide({
  format = "mentor-guide",
  version = 1,
  id = "warrior-arms-standard",
  class = "WARRIOR",
  title = { de = "Krieger: Waffen 1–60", en = "Warrior: Arms 1–60", fr = "Guerrier : Armes 1–60", es = "Guerrero: Armas 1–60", pt = "Guerreiro: Armas 1–60", ru = "Воин: Оружие 1–60" },
  author = "Mentor Forever",
  updated = "2026-12-01",
  game = "1.60.1.71139", -- rule W2: game version this guide is based on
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
      title = { de = "Spielweise", en = "Play style", fr = "Style de jeu", es = "Estilo de juego", pt = "Estilo de jogo", ru = "Стиль игры" },
      text = { de = "Waffen mit Zweihandwaffe: wenige, harte Schläge, Verwunden als Grundlage für Überwältigen über Rausch des Blutes, Krits über Tiefe Wunden und Durchbohren, ab 40 Tödlicher Stoß. Du kämpfst meist in Kampfhaltung; für Wirbelwind, Abfangen und Zuschlagen wechselst du in Berserkerhaltung.", en = "Arms with a two-hander: few, hard hits, Rend as the base for Overpower through Bloodthrill, crits through Deep Wounds and Impale, Mortal Strike from 40. You fight mostly in Battle Stance; for Whirlwind, Intercept and Pummel you switch to Berserker Stance.", fr = "Armes avec une arme à deux mains : peu de coups, mais puissants, Pourfendre comme base pour Fulgurance via Exaltation sanguinaire, critiques via Blessures profondes et Empaler, Frappe mortelle dès 40. Vous combattez surtout en Posture de combat ; pour Tourbillon, Interception et Volée de coups, passez en Posture berserker.", es = "Armas con arma de dos manos: pocos golpes, pero fuertes, Desgarrar como base para Abrumar con Fragor de la sangre, críticos con Heridas profundas e Clavar, Golpe mortal desde el 40. Luchas sobre todo en Actitud de batalla; para Huracán, Interceptar y Zurrar cambias a Actitud rabiosa.", pt = "Armas com arma de duas mãos: poucos golpes, mas fortes, Dilacerar como base para Subjugar via Euforia Sanguínea, críticos via Feridas Profundas e Empalar, Golpe Mortal a partir do 40. Você luta quase sempre na Postura de Batalha; para Redemoinho, Interceptar e Murro muda para Postura de Berserker.", ru = "«Оружие» с двуручным оружием: мало ударов, но сильных; «Кровопускание» — основа для «Превосходство» через «Кровавый восторг», криты через «Глубокие раны» и «Прокалывание», с 40 уровня «Смертельный удар». Сражаетесь в основном в «Боевая стойка»; для «Вихрь», «Перехват» и «Зуботычина» переходите в «Стойка берсерка»." }
    },
    {
      title = { de = "Rotation", en = "Rotation", fr = "Rotation", es = "Rotación", pt = "Rotação", ru = "Ротация" },
      text = { de = "Ein Ziel ab 40: Schlachtruf -> Blutrausch -> Sturmangriff -> Überwältigen, sobald frei -> Verwunden -> bei zähen Gegnern Rüstung zerreißen -> Tödlicher Stoß auf Abklingzeit -> Zerschmettern -> unter 20 % Hinrichten -> überschüssige Wut in Heldenhafter Stoß. Gruppen: Demoralisierender Ruf und Donnerknall, Weitreichende Stöße in Kampfhaltung, dann Berserkerhaltung, Wirbelwind und Spalten. Nach dem Kampf Siegesrausch.", en = "Single target from 40: Battle Shout -> Bloodrage -> Charge -> Overpower whenever available -> Rend -> Sunder Armor on tough enemies -> Mortal Strike on cooldown -> Slam -> Execute below 20% -> spare Rage into Heroic Strike. Groups: Demoralizing Shout and Thunder Clap, Sweeping Strikes in Battle Stance, then Berserker Stance, Whirlwind and Cleave. After the fight Victory Rush.", fr = "Une cible dès 40 : Cri de guerre -> Rage sanguinaire -> Charge -> Fulgurance dès qu’il est disponible -> Pourfendre -> Fracasser armure sur les ennemis coriaces -> Frappe mortelle dès qu’il est prêt -> Heurtoir -> Exécution sous 20 % -> rage en trop dans Frappe héroïque. Groupes : Cri démoralisant et Coup de tonnerre, Attaques circulaires en Posture de combat, puis Posture berserker, Tourbillon et Enchaînement. Après le combat, Ivresse de la victoire.", es = "Un objetivo desde el 40: Grito de guerra -> Sanguinario -> Embestir -> Abrumar cuando esté disponible -> Desgarrar -> Hender armadura contra enemigos duros -> Golpe mortal siempre que esté listo -> Embate -> Ejecutar por debajo del 20 % -> ira sobrante en Golpe heroico. Grupos: Grito desmoralizador y Trueno, Golpes de barrido en Actitud de batalla, luego Actitud rabiosa, Huracán y Mellar. Tras el combate, Ataque de la victoria.", pt = "Um alvo a partir do 40: Brado de Batalha -> Fúria Sanguinária -> Investida -> Subjugar quando disponível -> Dilacerar -> Fender Armadura em inimigos resistentes -> Golpe Mortal sempre que pronto -> Batida -> Executar abaixo de 20% -> raiva sobrando em Golpe Heroico. Grupos: Brado Desmoralizador e Trovoada, Golpes a Esmo na Postura de Batalha, depois Postura de Berserker, Redemoinho e Cutilada. Após o combate, Ímpeto da Vitória.", ru = "Одна цель с 40: «Боевой крик» -> «Кровавая ярость» -> «Рывок» -> «Превосходство», как только доступно -> «Кровопускание» -> «Раскол брони» на крепких врагах -> «Смертельный удар» при каждой возможности -> «Мощный удар» -> «Казнь» ниже 20% -> лишняя ярость в «Удар героя». Группы: «Деморализующий крик» и «Удар грома», «Размашистые удары» в «Боевая стойка», затем «Стойка берсерка», «Вихрь» и «Рассекающий удар». После боя — «Победный раж»." }
    },
    {
      title = { de = "Werte", en = "Stats", fr = "Caractéristiques", es = "Atributos", pt = "Atributos", ru = "Характеристики" },
      text = { de = "Beim Leveln zählt der Waffenschaden am meisten. Danach Stärke (1 Stärke = 2 Angriffskraft), Trefferchance, Beweglichkeit (kritische Treffer) und Ausdauer. Willenskraft und Intelligenz stehen bei allen Quellen ganz hinten.", en = "While levelling, weapon damage matters most. Then Strength (1 Strength = 2 Attack Power), Hit Chance, Agility (critical strikes) and Stamina. Spirit and Intellect come last in every source.", fr = "En montée de niveau, les dégâts de l’arme comptent le plus. Ensuite Force (1 Force = 2 Puissance d’attaque), Chances de toucher, Agilité (coups critiques) et Endurance. Esprit et Intelligence arrivent en dernier dans toutes les sources.", es = "Al subir de nivel, lo que más cuenta es el daño del arma. Después Fuerza (1 Fuerza = 2 Poder de ataque), Prob. de golpe, Agilidad (golpes críticos) y Aguante. Espíritu e Inteligencia van al final en todas las fuentes.", pt = "Ao subir de nível, o dano da arma é o que mais conta. Depois Força (1 Força = 2 Poder de Ataque), Chance de acerto, Agilidade (acertos críticos) e Vigor. Espírito e Intelecto ficam por último em todas as fontes.", ru = "При прокачке важнее всего урон оружия. Затем Сила (1 Сила = 2 силы атаки), Меткость, Ловкость (крит. удары) и Выносливость. Дух и Интеллект у всех источников в самом конце." }
    },
    {
      title = { de = "Ausrüstung", en = "Gear", fr = "Équipement", es = "Equipo", pt = "Equipamento", ru = "Снаряжение" },
      text = { de = "Die Waffe ist das Wichtigste: eine langsame Zweihandwaffe mit hohem Schaden, bei jeder Gelegenheit verbessern. Dungeons lohnen sich wegen der Waffenbelohnungen. Großes Ziel um Stufe 30–40: eine Wirbelwind-Waffe aus der Klassenquest, am besten Wirbelaxt wegen Waffenmeister.", en = "Your weapon matters most: a slow, hard-hitting two-hander, upgraded whenever you can. Dungeons pay off for their weapon rewards. Big goal around level 30–40: a Whirlwind weapon from the class quest, ideally Whirlwind Axe for Weaponmaster.", fr = "L’arme compte le plus : une arme à deux mains lente et puissante, à améliorer à chaque occasion. Les donjons valent le coup pour leurs armes en récompense. Grand objectif vers les niveaux 30 à 40 : une arme Tourbillon de la quête de classe, idéalement Hache de tourbillon pour Maître d’armes.", es = "Lo más importante es el arma: una de dos manos lenta y potente, mejórala siempre que puedas. Las mazmorras compensan por sus armas de recompensa. Gran objetivo hacia el nivel 30–40: un arma Torbellino de la misión de clase, mejor Hacha espirálica por Maestro de armas.", pt = "A arma é o mais importante: uma de duas mãos lenta e forte, melhorada sempre que possível. Masmorras valem a pena pelas armas de recompensa. Grande objetivo por volta do nível 30–40: uma arma Redemoinho da missão de classe, de preferência Machado Redemoinho por causa de Mestre de Armas.", ru = "Главное — оружие: медленное двуручное с высоким уроном, улучшайте его при каждой возможности. Подземелья окупаются наградами-оружием. Большая цель около 30–40 уровня: оружие Вихря из классового задания, лучше всего «Топор Смерча» из-за «Мастер боя»." }
    },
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
      title = { de = "Endgame: Werte", en = "Endgame: stats", fr = "Endgame : caractéristiques", es = "Endgame: atributos", pt = "Endgame: atributos", ru = "Эндгейм: характеристики" },
      text = { de = "Wichtig auf 60 sind Trefferwert, Kritischer Trefferwert und Stärke bzw. Angriffskraft (1 Stärke = 2 Angriffskraft); Beweglichkeit gibt etwas kritische Trefferchance. Eine feste Reihenfolge und Obergrenzen haben die Forever-Guides noch nicht veröffentlicht (zu prüfen).", en = "At 60 Hit, Critical Strike and Strength or Attack Power matter (1 Strength = 2 Attack Power); Agility gives some critical strike chance. The Forever guides have not published a fixed order or caps yet (to verify).", fr = "Au niveau 60 comptent Toucher, Score de crit. et Force ou Puissance d’attaque (1 Force = 2 Puissance d’attaque) ; l’Agilité donne un peu de chances de coup critique. Les guides Forever n’ont pas encore publié d’ordre fixe ni de plafonds (à vérifier).", es = "A nivel 60 importan golpe, golpe crítico y Fuerza o Poder de ataque (1 Fuerza = 2 Poder de ataque); la Agilidad da algo de probabilidad de crítico. Las guías de Forever aún no han publicado un orden fijo ni límites (por comprobar).", pt = "No 60 importam Acerto, Acerto Crítico e Força ou Poder de Ataque (1 Força = 2 Poder de Ataque); Agilidade dá um pouco de chance de crítico. Os guias do Forever ainda não publicaram ordem fixa nem limites (a verificar).", ru = "На 60 важны меткость, критический удар и Сила или сила атаки (1 Сила = 2 силы атаки); Ловкость дает немного шанса крит. удара. Точного порядка и пределов гайды Forever пока не опубликовали (требует проверки)." }
    },
    {
      title = { de = "Endgame: Rotation auf 60 (Furor)", en = "Endgame: rotation at 60 (Fury)", fr = "Endgame : rotation au niveau 60 (Fureur)", es = "Endgame: rotación a nivel 60 (Furia)", pt = "Endgame: rotação no 60 (Fúria)", ru = "Эндгейм: ротация на 60 (Неистовство)" },
      text = { de = "Du bleibst fast immer in Berserkerhaltung. Schlachtruf halten (wirkt auf den ganzen Schlachtzug), Blutdurst und Wirbelwind auf Abklingzeit, unter 20 % Hinrichten, übrige Wut in Heldenhafter Stoß oder gegen mehrere Ziele Spalten. Rüstung zerreißen, falls der Schlachtzug sie braucht. Todeswunsch (+20 % körperlicher Schaden, 5 % mehr erlittener Schaden) nicht direkt vor starkem Schaden zünden; dazu Tollkühnheit für Spitzenschaden.", en = "You stay in Berserker Stance almost all the time. Keep Battle Shout up (it covers the whole raid), Bloodthirst and Whirlwind on cooldown, Execute below 20%, spare Rage into Heroic Strike or Cleave on several targets. Sunder Armor if the raid needs it. Don’t use Death Wish (+20% Physical damage, 5% more damage taken) right before heavy damage; add Recklessness for peak damage.", fr = "Vous restez presque toujours en Posture berserker. Maintenez Cri de guerre (il touche tout le raid), Sanguinaire et Tourbillon dès qu’ils sont prêts, Exécution sous 20 %, rage en trop dans Frappe héroïque ou Enchaînement sur plusieurs cibles. Fracasser armure si le raid en a besoin. Évitez Souhait mortel (+20 % de dégâts physiques, 5 % de dégâts subis en plus) juste avant de gros dégâts ; ajoutez Témérité pour les pics de dégâts.", es = "Te quedas casi siempre en Actitud rabiosa. Mantén Grito de guerra (afecta a toda la banda), Sed de sangre y Huracán siempre que estén listos, Ejecutar por debajo del 20 %, ira sobrante en Golpe heroico o Mellar contra varios objetivos. Hender armadura si la banda lo necesita. No uses Deseo de la Muerte (+20 % de daño físico, un 5 % más de daño recibido) justo antes de mucho daño; añade Temeridad para los picos de daño.", pt = "Você fica quase sempre na Postura de Berserker. Mantenha Brado de Batalha (vale para toda a raide), Sede de Sangue e Redemoinho sempre que prontos, Executar abaixo de 20%, raiva sobrando em Golpe Heroico ou Cutilada contra vários alvos. Fender Armadura se a raide precisar. Não use Desejo de Matar (+20% de dano físico, 5% mais dano sofrido) logo antes de muito dano; some Temeridade para picos de dano.", ru = "Почти всегда оставайтесь в «Стойка берсерка». Держите «Боевой крик» (действует на весь рейд), «Кровожадность» и «Вихрь» — при каждой возможности, «Казнь» ниже 20%, лишнюю ярость — в «Удар героя» или «Рассекающий удар» против нескольких целей. «Раскол брони», если рейду это нужно. Не включайте «Инстинкт смерти» (+20% к физическому урону, на 5% больше получаемого урона) прямо перед сильным уроном; для пиков урона добавьте «Безрассудство»." }
    },
    {
      title = { de = "Endgame: Vorbereitung", en = "Endgame: preparation", fr = "Endgame : préparation", es = "Endgame: preparación", pt = "Endgame: preparação", ru = "Эндгейм: подготовка" },
      text = { de = "Einstimmung für Onyxias Hort: Die Allianz beginnt in der Brennende Steppe, die Horde im Ödland. Die Kette führt durch Blackrocktiefen und Blackrockspitze; das Blut des Drachenchampions bringt am Ende das Drachenfeueramulett. Für Furor brauchst du zwei Einhandwaffen, die Waffenhand möglichst langsam. Konkrete Bestenlisten, Tränke und Elixiere nennen die Forever-Guides noch nicht (zu prüfen).", en = "Attunement for Onyxia's Lair: the Alliance starts in the Burning Steppes, the Horde in the Badlands. The chain runs through Blackrock Depths and Blackrock Spire; the black dragon champion’s blood finally earns the Drakefire Amulet. For Fury you need two one-handers, the main hand as slow as possible. The Forever guides don’t list best-in-slot gear, potions or elixirs yet (to verify).", fr = "Accès à Repaire d'Onyxia : l’Alliance commence dans Steppes ardentes, la Horde dans Terres ingrates (Badlands). La suite passe par Profondeurs de Rochenoire et Pic Rochenoire ; le sang du champion des dragons noirs rapporte enfin l’Amulette drakefeu. En Fureur, il faut deux armes à une main, la main droite aussi lente que possible. Les guides Forever ne donnent pas encore de meilleur équipement, potions ni élixirs (à vérifier).", es = "Acceso a Guarida de Onyxia: la Alianza empieza en Las Estepas Ardientes y la Horda en Tierras Inhóspitas. La cadena pasa por Profundidades de Roca Negra y Cumbre de Roca Negra; la sangre del campeón de los dragones negros da al final el Amuleto Pirodraco. Para Furia necesitas dos armas de una mano, la principal lo más lenta posible. Las guías de Forever aún no indican el mejor equipo, pociones ni elixires (por comprobar).", pt = "Sintonização para Covil de Onyxia: a Aliança começa em Estepes Ardentes e a Horda em Ermos. A cadeia passa por Abismo Rocha Negra e Pico da Rocha Negra; o sangue do campeão dos dragões negros rende por fim o Amuleto da Chama Dracônica. Para Fúria você precisa de duas armas de uma mão, a principal o mais lenta possível. Os guias do Forever ainda não indicam o melhor equipamento, poções ou elixires (a verificar).", ru = "Допуск в «Логово Ониксии»: Альянс начинает в «Пылающие степи», Орда — в «Бесплодные земли». Цепочка идет через «Глубины Черной горы» и «Вершина Черной горы»; кровь чемпиона черных драконов в итоге приносит «Амулет Пламени дракона». Для «Неистовства» нужны два одноручных оружия, в основной руке — как можно медленнее. Лучшее снаряжение, зелья и эликсиры гайды Forever пока не называют (требует проверки)." }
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
  }
})
