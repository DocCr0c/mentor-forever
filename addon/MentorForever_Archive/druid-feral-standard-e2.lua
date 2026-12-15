-- Mentor Forever: edition 2 of the built-in guide druid-feral-standard, kept so players can stay on it.
-- Written by tools/guides/archive_guide.py from MentorForever_Druid/Guide.lua; do not edit by hand.
MentorForever.RegisterArchivedGuide({
  format = "mentor-guide",
  version = 1,
  id = "druid-feral-standard",
  class = "DRUID",
  title = { de = "Druide: Wilder Kampf 1–60", en = "Druid: Feral Combat 1–60", fr = "Druide : Combat farouche 1–60", es = "Druida: Combate feral 1–60", pt = "Druida: Combate Feral 1–60", ru = "Друид: Сила зверя 1–60" },
  author = "Mentor Forever",
  updated = "2026-12-08",
  game = "1.60.1.71139", -- rule W2: game version this guide is based on
  edition = 2,
  talents = {
    {
      key = "fer",
      tree = 2,
      row = 1,
      col = 2,
      max = 5,
      name = { de = "Wildheit", en = "Ferocity", fr = "Férocité", es = "Ferocidad", pt = "Ferocidade", ru = "Свирепость" },
      spell = 16934,
      note = { de = "-1 Wut oder Energie pro Rang für Zermalmen, Urtümlicher Biss, Prankenhieb, Klaue und Krallenhieb (5/5: -5). Spart von Anfang an Wut für Zermalmen.", en = "-1 Rage or Energy per rank for Maul, Primal Bite, Swipe, Claw and Rake (5/5: -5). Saves Rage for Maul right from the start.", fr = "-1 de rage ou d’énergie par rang pour Mutiler, Morsure primordiale, Balayage, Griffe et Griffure (5/5 : -5). Économise la rage de Mutiler dès le début.", es = "-1 de ira o energía por rango para Machaque, Mordisco primigenio, Flagelo, Zarpa y Arañazo (5/5: -5). Ahorra ira para Machaque desde el principio.", pt = "-1 de fúria ou energia por grau para Malho, Mordida Primeva, Patada, Garra e Estraçalhar (5/5: -5). Poupa fúria para Malho desde o começo.", ru = "-1 ярости или энергии за ранг для «Трепка», «Неудержимый укус», «Размах», «Когти» и «Глубокая рана» (5/5: -5). С самого начала экономит ярость для «Трепка»." }
    },
    {
      key = "fs",
      tree = 2,
      row = 2,
      col = 1,
      max = 2,
      name = { de = "Schnelligkeit der Wildnis", en = "Feral Swiftness", fr = "Célérité farouche", es = "Presteza feral", pt = "Rapidez Feral", ru = "Звериная скорость" },
      spell = 17002,
      note = { de = "+15 % Bewegungstempo in Katzengestalt und +2 % Ausweichen pro Rang (2/2: +30 %, +4 %).", en = "+15% movement speed in Cat Form and +2% Dodge per rank (2/2: +30%, +4%).", fr = "+15 % de vitesse de déplacement en Forme de félin et +2 % d’esquive par rang (2/2 : +30 %, +4 %).", es = "+15 % de velocidad de movimiento en Forma felina y +2 % de esquiva por rango (2/2: +30 %, +4 %).", pt = "+15% de velocidade de movimento em Forma de Felino e +2% de esquiva por grau (2/2: +30%, +4%).", ru = "+15% к скорости передвижения в «Облик кошки» и +2% к уклонению за ранг (2/2: +30%, +4%)." }
    },
    {
      key = "fi",
      tree = 2,
      row = 2,
      col = 2,
      max = 3,
      name = { de = "Instinkt der Wildnis", en = "Feral Instinct", fr = "Instinct farouche", es = "Instinto feral", pt = "Instinto Feral", ru = "Животный инстинкт" },
      spell = 16947,
      note = { de = "+10 % Schaden von Prankenhieb pro Rang, und Schleichen wird schwerer entdeckt, als wärst du 1 Stufe höher (3/3: +30 %, 3 Stufen).", en = "+10% damage for Swipe per rank, and Prowl is harder to detect as if you were 1 level higher (3/3: +30%, 3 levels).", fr = "+10 % de dégâts pour Balayage par rang, et Rôder est plus difficile à repérer, comme si vous aviez 1 niveau de plus (3/3 : +30 %, 3 niveaux).", es = "+10 % de daño para Flagelo por rango, y Acechar se detecta peor, como si tuvieras 1 nivel más (3/3: +30 %, 3 niveles).", pt = "+10% de dano para Patada por grau, e Espreitar é mais difícil de detectar, como se você tivesse 1 nível a mais (3/3: +30%, 3 níveis).", ru = "+10% к урону «Размах» за ранг, а «Крадущийся зверь» труднее заметить, будто вы на 1 уровень выше (3/3: +30%, 3 уровня)." }
    },
    {
      key = "fc",
      tree = 2,
      row = 3,
      col = 3,
      max = 1,
      name = { de = "Wilde Attacke", en = "Feral Charge", fr = "Charge farouche", es = "Carga feral", pt = "Investida Feral", ru = "Звериный рывок" },
      spell = 1238122,
      note = { de = "Als Bär stürmst du auf den Gegner zu, machst ihn bewegungsunfähig und unterbrichst Zauber 4 Sek. lang; als Katze springst du aus 8–25 m hinter ihn (30 Sek. Abklingzeit). Schließt die Lücke nach dem Anlocken.", en = "As a bear you charge the enemy, immobilise it and interrupt spells for 4 sec; as a cat you leap behind it from 8–25 yd (30 sec cooldown). Closes the gap after a pull.", fr = "En ours, vous chargez l’ennemi, l’immobilisez et interrompez ses sorts pendant 4 s ; en félin, vous bondissez derrière lui depuis 8–25 m (recharge de 30 s). Réduit la distance après l’attraction.", es = "Como oso cargas contra el enemigo, lo inmovilizas e interrumpes sus hechizos durante 4 s; como felino saltas a su espalda desde 8–25 m (30 s de reutilización). Acorta la distancia tras atraer.", pt = "Como urso você investe contra o inimigo, imobiliza-o e interrompe feitiços por 4 s; como felino salta para trás dele de 8–25 m (30 s de recarga). Fecha a distância após puxar.", ru = "Медведем вы бросаетесь на врага, обездвиживаете его и прерываете заклинания на 4 сек.; кошкой прыгаете ему за спину с 8–25 м (восстановление 30 сек.). Сокращает дистанцию после начала боя." }
    },
    {
      key = "sf",
      tree = 2,
      row = 3,
      col = 2,
      max = 2,
      name = { de = "Ungezähmte Wut", en = "Savage Fury", fr = "Furie sauvage", es = "Furia salvaje", pt = "Fúria Selvagem", ru = "Бешеное неистовство" },
      spell = 16998,
      note = { de = "+5 % Schaden von Klaue, Krallenhieb, Schreddern, Zermalmen und Prankenhieb pro Rang (2/2: +10 %). Voraussetzung für Aufschlitzen.", en = "+5% damage for Claw, Rake, Shred, Maul and Swipe per rank (2/2: +10%). Required for Lacerate.", fr = "+5 % de dégâts pour Griffe, Griffure, Lambeau, Mutiler et Balayage par rang (2/2 : +10 %). Requis pour Lacérer.", es = "+5 % de daño para Zarpa, Arañazo, Triturar, Machaque y Flagelo por rango (2/2: +10 %). Requisito de Lacerar.", pt = "+5% de dano para Garra, Estraçalhar, Despedaçar, Malho e Patada por grau (2/2: +10%). Pré-requisito de Lacerar.", ru = "+5% к урону «Когти», «Глубокая рана», «Полоснуть», «Трепка» и «Размах» за ранг (2/2: +10%). Нужен для «Растерзать»." }
    },
    {
      key = "sc",
      tree = 2,
      row = 3,
      col = 4,
      max = 2,
      name = { de = "Geschärfte Klauen", en = "Sharpened Claws", fr = "Griffes aiguisées", es = "Garras afiladas", pt = "Garras Afiadas", ru = "Острые когти" },
      spell = 16942,
      note = { de = "+3 % kritische Trefferchance in Bären- und Katzengestalt pro Rang (2/2: +6 %). Voraussetzung für Blutraserei.", en = "+3% critical strike chance in Bear and Cat Form per rank (2/2: +6%). Required for Blood Frenzy.", fr = "+3 % de chances de coup critique en forme d’ours et de félin par rang (2/2 : +6 %). Requis pour Frénésie sanglante.", es = "+3 % de prob. de golpe crítico en forma de oso y felina por rango (2/2: +6 %). Requisito de Frenesí sangriento.", pt = "+3% de chance de acerto crítico nas formas de urso e de felino por grau (2/2: +6%). Pré-requisito de Frenesi de Sangue.", ru = "+3% к шансу критического удара в облике медведя и кошки за ранг (2/2: +6%). Нужен для «Кровавое неистовство»." }
    },
    {
      key = "pd",
      tree = 2,
      row = 4,
      col = 3,
      max = 1,
      name = { de = "Disziplin des Raubtiers", en = "Predatory Discipline", fr = "Discipline prédatrice", es = "Disciplina depredadora", pt = "Disciplina Predatória", ru = "Дисциплина хищника" },
      spell = 1328613,
      note = { de = "Wilder Biss verbraucht keine überschüssige Energie mehr, macht aber trotzdem Zusatzschaden danach. Voraussetzung für Machtverschiebung.", en = "Ferocious Bite no longer spends your excess Energy but still deals extra damage based on it. Required for Shifting Power.", fr = "Morsure féroce ne consomme plus l’énergie en trop, mais inflige toujours des dégâts supplémentaires selon elle. Requis pour Puissance fluctuante.", es = "Mordedura feroz ya no gasta la energía sobrante, pero sigue haciendo daño adicional según ella. Requisito de Poder cambiante.", pt = "Mordida Feroz não gasta mais a energia excedente, mas ainda causa dano extra com base nela. Pré-requisito de Poder Cambiante.", ru = "«Свирепый укус» больше не тратит лишнюю энергию, но по-прежнему наносит за счет нее дополнительный урон. Нужен для «Переходящая сила»." }
    },
    {
      key = "lac",
      tree = 2,
      row = 4,
      col = 2,
      max = 1,
      name = { de = "Aufschlitzen", en = "Lacerate", fr = "Lacérer", es = "Lacerar", pt = "Lacerar", ru = "Растерзать" },
      spell = 1328617,
      note = { de = "Blutung für 20 Schaden über 15 Sek. plus 10 % Waffenschaden je vorhandenem Stapel, bis 5 Stapel, viel Bedrohung. Dein Bär hält damit Gegner in Gruppen; höhere Ränge auf 34, 42, 50 und 58 beim Lehrer.", en = "Bleed for 20 damage over 15 sec plus 10% weapon damage per existing stack, up to 5 stacks, high threat. Your bear holds enemies in groups with it; higher ranks at 34, 42, 50 and 58 from the trainer.", fr = "Saignement de 20 points de dégâts en 15 s plus 10 % des dégâts de l’arme par cumul déjà présent, jusqu’à 5 cumuls, beaucoup de menace. Votre ours tient ainsi les ennemis en groupe ; rangs supérieurs à 34, 42, 50 et 58 chez le maître.", es = "Sangrado de 20 de daño en 15 s más el 10 % del daño del arma por cada acumulación existente, hasta 5 acumulaciones, mucha amenaza. Tu oso retiene así a los enemigos en grupo; rangos superiores en el 34, 42, 50 y 58 con el instructor.", pt = "Sangramento de 20 de dano em 15 s mais 10% do dano da arma por acúmulo existente, até 5 acúmulos, muita ameaça. Seu urso segura inimigos em grupo com ele; graus maiores no 34, 42, 50 e 58 com o instrutor.", ru = "Кровотечение на 20 ед. урона за 15 сек. плюс 10% урона оружия за каждый уже наложенный эффект, до 5 эффектов, высокая угроза. Так медведь удерживает врагов в группе; высшие ранги на 34, 42, 50 и 58-м у учителя." }
    },
    {
      key = "bf",
      tree = 2,
      row = 4,
      col = 4,
      max = 2,
      name = { de = "Blutraserei", en = "Blood Frenzy", fr = "Frénésie sanglante", es = "Frenesí sangriento", pt = "Frenesi de Sangue", ru = "Кровавое неистовство" },
      spell = 16958,
      note = { de = "Kritische Treffer in Bärengestalt geben mit 50 / 100 % Chance +5 Wut; nicht periodische kritische Treffer der Katze geben mit 50 / 100 % Chance einen zusätzlichen Combopunkt (2/2: 100 %).", en = "Critical strikes in Bear Form give +5 Rage at a 50 / 100% chance; non-periodic cat critical strikes give an extra combo point at a 50 / 100% chance (2/2: 100%).", fr = "Les critiques en forme d’ours donnent +5 de rage avec 50 / 100 % de chances ; les critiques non périodiques du félin donnent un point de combo de plus avec 50 / 100 % de chances (2/2 : 100 %).", es = "Los críticos en forma de oso dan +5 de ira con un 50 / 100 % de prob.; los críticos no periódicos del felino dan un punto de combo extra con un 50 / 100 % (2/2: 100 %).", pt = "Críticos na forma de urso dão +5 de fúria com 50 / 100% de chance; críticos não periódicos do felino dão um ponto de combo extra com 50 / 100% (2/2: 100%).", ru = "Криты в облике медведя с шансом 50 / 100% дают +5 ярости; непериодические криты кошки с шансом 50 / 100% дают дополнительный прием в серии (2/2: 100%)." }
    },
    {
      key = "ps",
      tree = 2,
      row = 4,
      col = 1,
      max = 3,
      name = { de = "Raubtierschläge", en = "Predatory Strikes", fr = "Frappes de prédateur", es = "Golpes depredadores", pt = "Golpes Predatórios", ru = "Удары хищника" },
      spell = 16972,
      note = { de = "+50 % deiner Stufe als Nahkampf-Angriffskraft in Katzen- und Bärengestalt pro Rang (3/3: 150 %, auf Stufe 60 also +90). Voraussetzung für Beißen und Reißen.", en = "+50% of your level as melee Attack Power in Cat and Bear Form per rank (3/3: 150%, so +90 at level 60). Required for Rend and Tear.", fr = "+50 % de votre niveau en puissance d’attaque en mêlée en forme de félin et d’ours par rang (3/3 : 150 %, soit +90 au niveau 60). Requis pour Pourfendre et déchirer.", es = "+50 % de tu nivel como poder de ataque cuerpo a cuerpo en forma felina y de oso por rango (3/3: 150 %, o sea +90 en el nivel 60). Requisito de Desgarrar y rasgar.", pt = "+50% do seu nível como poder de ataque corpo a corpo nas formas de felino e de urso por grau (3/3: 150%, ou seja +90 no nível 60). Pré-requisito de Rasgar e Despedaçar.", ru = "+50% от вашего уровня к силе атаки ближнего боя в облике кошки и медведя за ранг (3/3: 150%, на 60-м это +90). Нужен для «Рви и терзай»." }
    },
    {
      key = "lotp",
      tree = 2,
      row = 5,
      col = 2,
      max = 1,
      name = { de = "Rudelführer", en = "Leader of the Pack", fr = "Chef de la meute", es = "Líder de la manada", pt = "Líder do Bando", ru = "Вожак стаи" },
      spell = 17007,
      note = { de = "In Katzen- und Bärengestalt +3 % kritische Trefferchance für dich und Gruppe oder Schlachtzug im Umkreis von 45 m. Gilt für Zauber und Angriffe, ist aber nicht mit der Moonkingestalt kombinierbar.", en = "In Cat and Bear Form +3% critical strike chance for you and your party or raid within 45 yd. Applies to spells and attacks but does not stack with Moonkin Form.", fr = "En forme de félin et d’ours, +3 % de chances de coup critique pour vous et votre groupe ou raid à moins de 45 m. S’applique aux sorts et aux attaques, mais ne se cumule pas avec Forme de sélénien.", es = "En forma felina y de oso, +3 % de prob. de golpe crítico para ti y tu grupo o banda a 45 m. Vale para hechizos y ataques, pero no se acumula con Forma de lechúcico lunar.", pt = "Nas formas de felino e de urso, +3% de chance de acerto crítico para você e seu grupo ou raide a até 45 m. Vale para feitiços e ataques, mas não acumula com Forma de Luniscante.", ru = "В облике кошки и медведя +3% к шансу критического удара для вас и группы или рейда в радиусе 45 м. Действует на заклинания и атаки, но не суммируется с «Облик лунного совуха»." }
    },
    {
      key = "ni",
      tree = 2,
      row = 5,
      col = 4,
      max = 2,
      name = { de = "Instinkt der Natur", en = "Natural Instinct", fr = "Instinct naturel", es = "Instinto natural", pt = "Instinto Natural", ru = "Естественный инстинкт" },
      spell = 1223242,
      note = { de = "+10 % kritischer Schadensbonus für Nahkampffähigkeiten und Heilung in Höhe von 12 % deiner Intelligenz pro Rang (2/2: +20 %, 25 %).", en = "+10% critical damage bonus for melee abilities and spell healing equal to 12% of your Intellect per rank (2/2: +20%, 25%).", fr = "+10 % de bonus aux dégâts critiques des techniques de mêlée et des soins égaux à 12 % de votre Intelligence par rang (2/2 : +20 %, 25 %).", es = "+10 % de bonificación al daño crítico de las facultades cuerpo a cuerpo y sanación igual al 12 % de tu Inteligencia por rango (2/2: +20 %, 25 %).", pt = "+10% de bônus de dano crítico para habilidades corpo a corpo e cura igual a 12% do seu Intelecto por grau (2/2: +20%, 25%).", ru = "+10% к бонусу критического урона приемов ближнего боя и исцеление в размере 12% интеллекта за ранг (2/2: +20%, 25%)." }
    },
    {
      key = "rt",
      tree = 2,
      row = 6,
      col = 1,
      max = 5,
      name = { de = "Beißen und Reißen", en = "Rend and Tear", fr = "Pourfendre et déchirer", es = "Desgarrar y rasgar", pt = "Rasgar e Despedaçar", ru = "Рви и терзай" },
      spell = 1223246,
      note = { de = "+3 % Schaden deiner Nahkampffähigkeiten gegen blutende Ziele pro Rang (5/5: +15 %). Krallenhieb, Zerfetzen, Aufschlitzen und Anspringen halten die Blutung aufrecht.", en = "+3% damage for your melee abilities against bleeding targets per rank (5/5: +15%). Rake, Rip, Lacerate and Pounce keep the bleed going.", fr = "+3 % de dégâts pour vos techniques de mêlée contre les cibles qui saignent par rang (5/5 : +15 %). Griffure, Déchirure, Lacérer et Traquenard entretiennent le saignement.", es = "+3 % de daño de tus facultades cuerpo a cuerpo contra objetivos que sangran por rango (5/5: +15 %). Arañazo, Destripar, Lacerar y Lanzarse mantienen el sangrado.", pt = "+3% de dano das suas habilidades corpo a corpo contra alvos sangrando por grau (5/5: +15%). Estraçalhar, Rasgar, Lacerar e Pulo do Gato mantêm o sangramento.", ru = "+3% к урону приемов ближнего боя по кровоточащим целям за ранг (5/5: +15%). «Глубокая рана», «Разорвать», «Растерзать» и «Наскок» поддерживают кровотечение." }
    },
    {
      key = "sp",
      tree = 2,
      row = 7,
      col = 3,
      max = 1,
      name = { de = "Machtverschiebung", en = "Shifting Power", fr = "Puissance fluctuante", es = "Poder cambiante", pt = "Poder Cambiante", ru = "Переходящая сила" },
      spell = 1322605,
      note = { de = "Wandelt sofort 55 % des Grundmanas in 40 Energie um (8 Sek. Abklingzeit). Neu in Forever; unter 50 Energie einsetzen, aber genug Mana zum Heilen behalten.", en = "Instantly converts 55% of base Mana into 40 Energy (8 sec cooldown). New in Forever; use it below 50 Energy, but keep enough Mana to heal.", fr = "Convertit instantanément 55 % du mana de base en 40 d’énergie (recharge de 8 s). Nouveau dans Forever ; à utiliser sous 50 d’énergie, en gardant assez de mana pour vous soigner.", es = "Convierte al instante el 55 % del maná base en 40 de energía (8 s de reutilización). Nuevo en Forever; úsalo por debajo de 50 de energía, pero guarda maná para sanarte.", pt = "Converte na hora 55% da mana base em 40 de energia (8 s de recarga). Novo no Forever; use abaixo de 50 de energia, mas guarde mana para se curar.", ru = "Мгновенно превращает 55% базовой маны в 40 энергии (восстановление 8 сек.). Новое в Forever; используйте при энергии ниже 50, но оставляйте ману на лечение." }
    },
    {
      key = "pb",
      tree = 2,
      row = 7,
      col = 2,
      max = 1,
      name = { de = "Urtümlicher Biss", en = "Primal Bite", fr = "Morsure primordiale", es = "Mordisco primigenio", pt = "Mordida Primeva", ru = "Неудержимый укус" },
      spell = 407995,
      note = { de = "Biss für 100 % Waffenschaden plus 42 mit sehr viel Bedrohung (20 Wut, 6 Sek. Abklingzeit); dein wichtigster Bärenangriff. Höhere Ränge auf 50 und 60 beim Lehrer.", en = "Bite for 100% weapon damage plus 42 with very high threat (20 Rage, 6 sec cooldown); your most important bear attack. Higher ranks at 50 and 60 from the trainer.", fr = "Morsure de 100 % des dégâts de l’arme plus 42 avec énormément de menace (20 de rage, recharge de 6 s) ; votre attaque d’ours la plus importante. Rangs supérieurs à 50 et 60 chez le maître.", es = "Mordisco del 100 % del daño del arma más 42 con muchísima amenaza (20 de ira, 6 s de reutilización); tu ataque de oso más importante. Rangos superiores en el 50 y el 60 con el instructor.", pt = "Mordida de 100% do dano da arma mais 42 com muita ameaça (20 de fúria, 6 s de recarga); seu ataque de urso mais importante. Graus maiores no 50 e no 60 com o instrutor.", ru = "Укус на 100% урона оружия плюс 42 с очень высокой угрозой (20 ярости, восстановление 6 сек.); ваша главная атака медведя. Высшие ранги на 50 и 60-м у учителя." }
    },
    {
      key = "hotw",
      tree = 3,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Herz der Wildnis", en = "Heart of the Wild", fr = "Cœur de fauve", es = "Corazón de lo Salvaje", pt = "Coração das Selvas", ru = "Сердце дикой природы" },
      spell = 17003,
      note = { de = "+2 % Intelligenz pro Rang, dazu +4 % Ausdauer in Bärengestalt und +2 % Stärke in Katzengestalt (5/5: +10 %, +20 %, +10 %).", en = "+2% Intellect per rank, plus +4% Stamina in Bear Form and +2% Strength in Cat Form (5/5: +10%, +20%, +10%).", fr = "+2 % d’Intelligence par rang, plus +4 % d’Endurance en forme d’ours et +2 % de Force en forme de félin (5/5 : +10 %, +20 %, +10 %).", es = "+2 % de Inteligencia por rango, más +4 % de Aguante en forma de oso y +2 % de Fuerza en forma felina (5/5: +10 %, +20 %, +10 %).", pt = "+2% de Intelecto por grau, mais +4% de Vigor na forma de urso e +2% de Força na forma de felino (5/5: +10%, +20%, +10%).", ru = "+2% к интеллекту за ранг, плюс +4% к выносливости в облике медведя и +2% к силе в облике кошки (5/5: +10%, +20%, +10%)." }
    },
    {
      key = "gen",
      tree = 1,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Genesis", en = "Genesis", fr = "Genèse", es = "Génesis", pt = "Gênese", ru = "Сотворение" },
      spell = 1223081,
      note = { de = "+2 % periodischer Schaden und periodische Heilung pro Rang (5/5: +10 %): verstärkt Krallenhieb, Zerfetzen, Aufschlitzen, Anspringen und Verjüngung.", en = "+2% periodic damage and healing per rank (5/5: +10%): strengthens Rake, Rip, Lacerate, Pounce and Rejuvenation.", fr = "+2 % de dégâts et de soins périodiques par rang (5/5 : +10 %) : renforce Griffure, Déchirure, Lacérer, Traquenard et Récupération.", es = "+2 % de daño y sanación periódicos por rango (5/5: +10 %): refuerza Arañazo, Destripar, Lacerar, Lanzarse y Rejuvenecimiento.", pt = "+2% de dano e cura periódicos por grau (5/5: +10%): reforça Estraçalhar, Rasgar, Lacerar, Pulo do Gato e Rejuvenescer.", ru = "+2% к периодическому урону и исцелению за ранг (5/5: +10%): усиливает «Глубокая рана», «Разорвать», «Растерзать», «Наскок» и «Омоложение»." }
    },
    {
      key = "nr",
      tree = 1,
      row = 2,
      col = 4,
      max = 2,
      name = { de = "Reichweite der Natur", en = "Nature's Reach", fr = "Allonge de la Nature", es = "Alcance de la naturaleza", pt = "Alcance da Natureza", ru = "Предел сил Природы" },
      spell = 16819,
      note = { de = "+2 % Trefferchance pro Rang (2/2: +4 %), dazu mehr Reichweite für Gleichgewichtszauber. Laut Guide fast die Hälfte der 9 % gegen Schlachtzugbosse.", en = "+2% hit chance per rank (2/2: +4%), plus more range for Balance spells. According to the guide almost half of the 9% needed against raid bosses.", fr = "+2 % de toucher par rang (2/2 : +4 %), plus de portée pour les sorts d’Équilibre. Selon le guide, près de la moitié des 9 % nécessaires contre les boss de raid.", es = "+2 % de golpe por rango (2/2: +4 %), más alcance para los hechizos de Equilibrio. Según la guía, casi la mitad del 9 % necesario contra jefes de banda.", pt = "+2% de acerto por grau (2/2: +4%), mais alcance para feitiços de Equilíbrio. Segundo o guia, quase metade dos 9% necessários contra chefes de raide.", ru = "+2% к меткости за ранг (2/2: +4%), плюс дальность заклинаний баланса. По гайду это почти половина из 9%, нужных против рейдовых боссов." }
    },
    {
      key = "nm",
      tree = 1,
      row = 2,
      col = 3,
      max = 2,
      name = { de = "Erhabenheit der Natur", en = "Nature's Majesty", fr = "Majesté de la nature", es = "Majestuosidad de la naturaleza", pt = "Majestade da Natureza", ru = "Величие природы" },
      spell = 1223082,
      note = { de = "+2 % kritische Trefferchance für Zauber und Nahkampfangriffe pro Rang (2/2: +4 %).", en = "+2% critical strike chance for spells and melee attacks per rank (2/2: +4%).", fr = "+2 % de chances de coup critique des sorts et des attaques de mêlée par rang (2/2 : +4 %).", es = "+2 % de prob. de golpe crítico con hechizos y ataques cuerpo a cuerpo por rango (2/2: +4 %).", pt = "+2% de chance de acerto crítico para feitiços e ataques corpo a corpo por grau (2/2: +4%).", ru = "+2% к шансу критического удара заклинаниями и атаками ближнего боя за ранг (2/2: +4%)." }
    },
    {
      key = "fur",
      tree = 2,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Ingrimm", en = "Furor", fr = "Fureur", es = "Furor", pt = "Furor", ru = "Гнев" },
      spell = 17056,
      note = { de = "Pro Rang 20 % Chance auf 10 Wut beim Wechsel in die Bärengestalt; die Katzengestalt bekommt 20 % der zuletzt vorhandenen Energie zurück plus 2 Energie je Sekunde außerhalb der Bärengestalt, höchstens 20 (5/5: 100 %, 10 je Sek., bis 100).", en = "Per rank a 20% chance for 10 Rage when shifting into Bear Form; Cat Form gets back 20% of the Energy you last had plus 2 Energy per second spent outside Bear Form, up to 20 (5/5: 100%, 10 per sec, up to 100).", fr = "Par rang, 20 % de chances de gagner 10 de rage en passant en forme d’ours ; la forme de félin récupère 20 % de l’énergie que vous aviez plus 2 d’énergie par seconde hors forme d’ours, jusqu’à 20 (5/5 : 100 %, 10 par s, jusqu’à 100).", es = "Por rango, 20 % de prob. de obtener 10 de ira al pasar a forma de oso; la forma felina recupera el 20 % de la energía que tenías más 2 de energía por segundo fuera de la forma de oso, hasta 20 (5/5: 100 %, 10 por s, hasta 100).", pt = "Por grau, 20% de chance de 10 de fúria ao entrar na forma de urso; a forma de felino recupera 20% da energia que você tinha mais 2 de energia por segundo fora da forma de urso, até 20 (5/5: 100%, 10 por s, até 100).", ru = "За ранг 20% шанса получить 10 ярости при переходе в облик медведя; облик кошки возвращает 20% последней энергии плюс 2 энергии в секунду вне облика медведя, не более 20 (5/5: 100%, 10 в сек., до 100)." }
    }
  },
  talentOrder = { "fer", "fer", "fer", "fer", "fer", "fs", "fs", "fi", "fi", "fi", "fc", "sf", "sf", "sc", "sc", "pd", "lac", "bf", "bf", "ps", "lotp", "ps", "ps", "ni", "ni", "rt", "rt", "rt", "rt", "rt", "sp", "pb", "hotw", "hotw", "hotw", "hotw", "hotw", "gen", "gen", "gen", "gen", "gen", "nr", "nr", "nm", "nm", "fur", "fur", "fur", "fur", "fur" },
  trainer = {
    {
      level = 1,
      items = {
        {
          ["do"] = "learn",
          spells = { 5185 }
        },
        {
          ["do"] = "learn",
          spells = { 1126 }
        },
        {
          ["do"] = "learn",
          spells = { 5176 }
        },
        {
          ["do"] = "info",
          note = { de = "Erste Klassenquest: Nach den ersten Quests im Startgebiet auf Teldrassil bekommst du ein Schreiben; es führt dich zum Druidenlehrer im großen Baum des Startdorfs.", en = "First class quest: after the first quests in the starting area on Teldrassil you get a written note; it leads you to the druid trainer in the great tree of the starting village.", fr = "Première quête de classe : après les premières quêtes de la zone de départ sur Teldrassil, vous recevez un écrit ; il vous mène au maître druide dans le grand arbre du village de départ.", es = "Primera misión de clase: tras las primeras misiones de la zona inicial en Teldrassil recibes un escrito; te lleva al instructor de druidas en el gran árbol de la aldea inicial.", pt = "Primeira missão de classe: depois das primeiras missões na zona inicial em Teldrassil você recebe um escrito; ele leva ao instrutor de druidas na grande árvore da vila inicial.", ru = "Первое классовое задание: после первых заданий в стартовой зоне на «Тельдрассил» вы получаете записку; она ведет к учителю друидов в большом дереве стартовой деревни." },
          races = { "NIGHTELF" }
        },
        {
          ["do"] = "info",
          note = { de = "Erste Klassenquest: Nach den ersten Quests im Startlager in Mulgore bekommst du ein Schreiben; es führt dich zum Druidenlehrer im selben Lager.", en = "First class quest: after the first quests in the starting camp in Mulgore you get a written note; it leads you to the druid trainer in the same camp.", fr = "Première quête de classe : après les premières quêtes du camp de départ en Mulgore, vous recevez un écrit ; il vous mène au maître druide du même camp.", es = "Primera misión de clase: tras las primeras misiones del campamento inicial en Mulgore recibes un escrito; te lleva al instructor de druidas del mismo campamento.", pt = "Primeira missão de classe: depois das primeiras missões no acampamento inicial em Mulgore você recebe um escrito; ele leva ao instrutor de druidas do mesmo acampamento.", ru = "Первое классовое задание: после первых заданий в стартовом лагере в «Мулгор» вы получаете записку; она ведет к учителю друидов в том же лагере." },
          races = { "TAUREN" }
        }
      }
    },
    {
      level = 2,
      items = {
        {
          ["do"] = "info",
          note = { de = "Erste Klassenquest (neu in Forever, ab Stufe 2): Auf der Startinsel gibt man dir ein gefaltetes Pergament; lies es und sprich mit dem Druidenlehrer der Startinsel.", en = "First class quest (new in Forever, from level 2): on the starting island you are handed a folded parchment; read it and talk to the druid trainer of the starting island.", fr = "Première quête de classe (nouvelle dans Forever, dès le niveau 2) : sur l’île de départ, on vous remet un parchemin plié ; lisez-le et parlez au maître druide de l’île de départ.", es = "Primera misión de clase (nueva en Forever, desde el nivel 2): en la isla inicial te dan un pergamino doblado; léelo y habla con el instructor de druidas de la isla inicial.", pt = "Primeira missão de classe (nova no Forever, a partir do nível 2): na ilha inicial você recebe um pergaminho dobrado; leia e fale com o instrutor de druidas da ilha inicial.", ru = "Первое классовое задание (новое в Forever, со 2-го уровня): на стартовом острове вам дают сложенный пергамент; прочтите его и поговорите с учителем друидов стартового острова." },
          races = { "SKYBORNE" }
        }
      }
    },
    {
      level = 4,
      items = {
        {
          ["do"] = "learn",
          spells = { 8921 }
        },
        {
          ["do"] = "learn",
          spells = { 774 }
        }
      }
    },
    {
      level = 6,
      items = {
        {
          ["do"] = "learn",
          spells = { 467 }
        },
        {
          ["do"] = "learn",
          spells = { 5177 }
        }
      }
    },
    {
      level = 8,
      items = {
        {
          ["do"] = "learn",
          spells = { 339 }
        },
        {
          ["do"] = "learn",
          spells = { 5186 }
        }
      }
    },
    {
      level = 10,
      items = {
        {
          ["do"] = "info",
          note = { de = "Bärengestalt lernst du über eine Klassenquest, nicht beim Lehrer. Nachtelfen und Tauren: Kette über die Hauptstadt, Moonglade und einen Kampf in Dunkelküste bzw. im Brachland; Himmelsgeborene: eigene, kürzere Quest auf der Startinsel. Mach sie sofort mit 10, die Bärengestalt ist dein größter Sprung beim frühen Leveln.", en = "Bear Form is learned from a class quest, not from the trainer. Night Elves and Tauren: chain via the capital, Moonglade and a fight in Darkshore or The Barrens; Skyborne: a shorter quest of their own on the starting island. Do it right at 10, Bear Form is your biggest early levelling jump.", fr = "Forme d’ours s’apprend par une quête de classe, pas auprès du maître. Elfes de la nuit et Taurens : chaîne par la capitale, Reflet-de-Lune et un combat à Sombrivage (Darkshore) ou dans Les Tarides ; Éolides : une quête à eux, plus courte, sur l’île de départ. Faites-la dès 10, la forme d’ours est votre plus grand bond en début de montée.", es = "Forma de oso se aprende con una misión de clase, no con el instructor. Elfos de la noche y tauren: cadena por la capital, Claro de la Luna y una pelea en Costa Oscura o en Los Baldíos; Cielonatos: una misión propia y más corta en la isla inicial. Hazla nada más llegar al 10: la forma de oso es tu mayor salto al principio.", pt = "Forma de Urso é aprendido em uma missão de classe, não com o instrutor. Elfos noturnos e taurens: cadeia pela capital, Clareira da Lua e uma luta em Costa Negra ou em Sertões; Celonatos: uma missão própria e mais curta na ilha inicial. Faça logo no 10: a forma de urso é o seu maior salto no começo.", ru = "Облик медведя изучается в классовом задании, а не у учителя. Ночные эльфы и таурены: цепочка через столицу, «Лунная поляна» и бой в «Темные берега» или в «Степи»; небеснорожденные: свое, более короткое задание на стартовом острове. Выполняйте сразу на 10-м: облик медведя — самый большой скачок в начале прокачки." }
        },
        {
          ["do"] = "learn",
          spells = { 99 }
        },
        {
          ["do"] = "info",
          note = { de = "Knurren lernst du über eine Klassenquest, nicht beim Lehrer. Laut Spieldaten kommt es zusammen mit Bärengestalt aus der Bärengestalt-Quest auf Stufe 10.", en = "Growl is learned from a class quest, not from the trainer. According to the game data it comes together with Bear Form from the Bear Form quest at level 10.", fr = "Grondement s’apprend par une quête de classe, pas auprès du maître. Selon les données du jeu, il s’obtient avec Forme d’ours par la quête de la forme d’ours au niveau 10.", es = "Bramido se aprende con una misión de clase, no con el instructor. Según los datos del juego, llega junto con Forma de oso con la misión de la forma de oso en el nivel 10.", pt = "Rosnar é aprendido em uma missão de classe, não com o instrutor. Segundo os dados do jogo, vem junto com Forma de Urso da missão da forma de urso no nível 10.", ru = "Рык изучается в классовом задании, а не у учителя. По игровым данным он дается вместе с «Облик медведя» за задание на облик медведя на 10-м уровне." }
        },
        {
          ["do"] = "learn",
          spells = { 5232 }
        },
        {
          ["do"] = "info",
          note = { de = "Zermalmen lernst du über eine Klassenquest, nicht beim Lehrer. Laut Spieldaten kommt es zusammen mit Bärengestalt aus der Bärengestalt-Quest auf Stufe 10.", en = "Maul is learned from a class quest, not from the trainer. According to the game data it comes together with Bear Form from the Bear Form quest at level 10.", fr = "Mutiler s’apprend par une quête de classe, pas auprès du maître. Selon les données du jeu, il s’obtient avec Forme d’ours par la quête de la forme d’ours au niveau 10.", es = "Machaque se aprende con una misión de clase, no con el instructor. Según los datos del juego, llega junto con Forma de oso con la misión de la forma de oso en el nivel 10.", pt = "Malho é aprendido em uma missão de classe, não com o instrutor. Segundo os dados do jogo, vem junto com Forma de Urso da missão da forma de urso no nível 10.", ru = "Трепка изучается в классовом задании, а не у учителя. По игровым данным он дается вместе с «Облик медведя» за задание на облик медведя на 10-м уровне." }
        },
        {
          ["do"] = "learn",
          spells = { 8924 }
        },
        {
          ["do"] = "learn",
          spells = { 16689 }
        },
        {
          ["do"] = "learn",
          spells = { 1058 }
        },
        {
          ["do"] = "info",
          note = { de = "Teleportieren: Moonglade lernst du über eine Klassenquest, nicht beim Lehrer. Du lernst den Teleport auf Stufe 10 beim Annehmen der Quest zur Moonglade: Nachtelfen und Tauren in der Bärengestalt-Reihe, Himmelsgeborene in Sturmwind oder Thunder Bluff.", en = "Teleport: Moonglade is learned from a class quest, not from the trainer. You learn the teleport at level 10 when you accept the quest to Moonglade: Night Elves and Tauren in the Bear Form chain, Skyborne in Stormwind City or Thunder Bluff.", fr = "Téléportation : Reflet-de-Lune s’apprend par une quête de classe, pas auprès du maître. Vous apprenez la téléportation au niveau 10 en acceptant la quête pour Reflet-de-Lune : Elfes de la nuit et Taurens dans la suite de la forme d’ours, Éolides à Hurlevent ou Thunder Bluff.", es = "Teletransporte a: Claro de la Luna se aprende con una misión de clase, no con el instructor. Aprendes el teletransporte en el nivel 10 al aceptar la misión a Claro de la Luna: elfos de la noche y taurens en la cadena de la forma de oso, Cielonatos en Ciudad de Ventormenta o Cima del Trueno.", pt = "Teleporte: Clareira da Lua é aprendido em uma missão de classe, não com o instrutor. Você aprende o teleporte no nível 10 ao aceitar a missão para Clareira da Lua: elfos noturnos e taurens na série da forma de urso, Celonatos em Ventobravo ou Penhasco do Trovão.", ru = "Телепортация: Лунная поляна изучается в классовом задании, а не у учителя. Телепорт изучается на 10-м уровне, когда вы берете задание в «Лунная поляна»: ночные эльфы и таурены в цепочке облика медведя, небеснорожденные в «Штормград» или «Громовой Утес»." }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest für Bärengestalt: Ein Druidenlehrer schickt dich nach Darnassus. Von dort per Teleport zur Moonglade, zu einem Bärengeist und zurück. Dann benutzt du einen Staub an einem Stein in Dunkelküste und besiegst den Gegner, der erscheint. Die letzte Abgabe lehrt die Bärengestalt.", en = "Class quest for Bear Form: a druid trainer sends you to Darnassus. From there teleport to Moonglade, visit a bear spirit and return. Then use a dust at a stone in Darkshore and defeat the foe that appears. The last hand-in teaches Bear Form.", fr = "Quête de classe pour Forme d’ours : un maître druide vous envoie à Darnassus. De là, téléportez-vous à Reflet-de-Lune, allez voir un esprit de l’ours et revenez. Utilisez ensuite une poussière sur une pierre à Sombrivage (Darkshore) et vainquez l’adversaire qui apparaît. La dernière remise apprend la forme d’ours.", es = "Misión de clase para Forma de oso: un instructor de druidas te envía a Darnassus. Desde allí, teletranspórtate a Claro de la Luna, visita a un espíritu del oso y vuelve. Luego usa un polvo en una piedra de Costa Oscura y derrota al enemigo que aparece. La última entrega enseña la forma de oso.", pt = "Missão de classe para Forma de Urso: um instrutor de druidas manda você a Darnassus. De lá, teleporte para Clareira da Lua, visite um espírito do urso e volte. Depois use um pó numa pedra em Costa Negra e derrote o inimigo que aparece. A última entrega ensina a forma de urso.", ru = "Классовое задание на «Облик медведя»: учитель друидов отправляет вас в «Дарнасс». Оттуда телепортом в «Лунная поляна», к духу медведя и обратно. Затем используйте пыль у камня в «Темные берега» и победите появившегося противника. Последняя сдача обучает облику медведя." },
          races = { "NIGHTELF" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest für Bärengestalt: Ein Druidenlehrer in Mulgore schickt dich nach Thunder Bluff. Von dort per Teleport zur Moonglade, zu einem Bärengeist und zurück. Dann benutzt du einen Staub an einem Stein in Brachland und besiegst den Gegner, der erscheint. Die letzte Abgabe lehrt die Bärengestalt.", en = "Class quest for Bear Form: a druid trainer in Mulgore sends you to Thunder Bluff. From there teleport to Moonglade, visit a bear spirit and return. Then use a dust at a stone in The Barrens and defeat the foe that appears. The last hand-in teaches Bear Form.", fr = "Quête de classe pour Forme d’ours : un maître druide de Mulgore vous envoie aux Thunder Bluff. De là, téléportez-vous à Reflet-de-Lune, allez voir un esprit de l’ours et revenez. Utilisez ensuite une poussière sur une pierre dans Les Tarides et vainquez l’adversaire qui apparaît. La dernière remise apprend la forme d’ours.", es = "Misión de clase para Forma de oso: un instructor de druidas de Mulgore te envía a Cima del Trueno. Desde allí, teletranspórtate a Claro de la Luna, visita a un espíritu del oso y vuelve. Luego usa un polvo en una piedra de Los Baldíos y derrota al enemigo que aparece. La última entrega enseña la forma de oso.", pt = "Missão de classe para Forma de Urso: um instrutor de druidas em Mulgore manda você a Penhasco do Trovão. De lá, teleporte para Clareira da Lua, visite um espírito do urso e volte. Depois use um pó numa pedra em Sertões e derrote o inimigo que aparece. A última entrega ensina a forma de urso.", ru = "Классовое задание на «Облик медведя»: учитель друидов в «Мулгор» отправляет вас в «Громовой Утес». Оттуда телепортом в «Лунная поляна», к духу медведя и обратно. Затем используйте пыль у камня в «Степи» и победите появившегося противника. Последняя сдача обучает облику медведя." },
          races = { "TAUREN" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest für Bärengestalt (neu in Forever): Ein Druidenlehrer der Startinsel schickt dich zu einem Bärengeist. Besiege danach eine Gegnerin in einer Höhle im Hochland der Insel; die Abgabe lehrt Bärengestalt, Knurren und Zermalmen. Danach führt dich eine zweite Kette in die Hauptstadt (Sturmwind oder Thunder Bluff) und zur Moonglade.", en = "Class quest for Bear Form (new in Forever): a druid trainer of the starting island sends you to a bear spirit. Then defeat a foe in a cave in the island’s highlands; the hand-in teaches Bear Form, Growl and Maul. A second chain then leads you to the capital (Stormwind City or Thunder Bluff) and on to Moonglade.", fr = "Quête de classe pour Forme d’ours (nouvelle dans Forever) : un maître druide de l’île de départ vous envoie voir un esprit de l’ours. Vainquez ensuite une adversaire dans une grotte des hautes terres de l’île ; la remise apprend la forme d’ours, Grondement et Mutiler. Une seconde chaîne vous mène ensuite à la capitale (Hurlevent ou Thunder Bluff) puis à Reflet-de-Lune.", es = "Misión de clase para Forma de oso (nueva en Forever): un instructor de druidas de la isla inicial te envía a un espíritu del oso. Después derrota a una enemiga en una cueva de las tierras altas de la isla; la entrega enseña la forma de oso, Bramido y Machaque. Después, una segunda cadena te lleva a la capital (Ciudad de Ventormenta o Cima del Trueno) y a Claro de la Luna.", pt = "Missão de classe para Forma de Urso (nova no Forever): um instrutor de druidas da ilha inicial manda você a um espírito do urso. Depois derrote uma inimiga numa caverna das terras altas da ilha; a entrega ensina a forma de urso, Rosnar e Malho. Depois, uma segunda cadeia leva você à capital (Ventobravo ou Penhasco do Trovão) e a Clareira da Lua.", ru = "Классовое задание на «Облик медведя» (новое в Forever): учитель друидов стартового острова отправляет вас к духу медведя. Затем победите противницу в пещере в нагорье острова; сдача обучает облику медведя, «Рык» и «Трепка». Затем вторая цепочка ведет в столицу («Штормград» или «Громовой Утес») и дальше в «Лунная поляна»." },
          races = { "SKYBORNE" }
        }
      }
    },
    {
      level = 12,
      items = {
        {
          ["do"] = "learn",
          spells = { 5229 }
        },
        {
          ["do"] = "learn",
          spells = { 8936 }
        },
        {
          ["do"] = "learn",
          spells = { 437138 }
        }
      }
    },
    {
      level = 14,
      items = {
        {
          ["do"] = "learn",
          spells = { 5211 }
        },
        {
          ["do"] = "info",
          note = { de = "Vergiftung heilen lernst du über eine Klassenquest, nicht beim Lehrer. Ab 14: vom Lehrer in Darnassus oder Thunder Bluff zur Moonglade, dann Probe, Zutaten und Salbe in Dunkelküste (Allianz) bzw. im Brachland (Horde).", en = "Cure Poison is learned from a class quest, not from the trainer. From 14: from the trainer in Darnassus or Thunder Bluff to Moonglade, then a sample, ingredients and a salve in Darkshore (Alliance) or The Barrens (Horde).", fr = "Guérison du poison s’apprend par une quête de classe, pas auprès du maître. Dès 14 : du maître de Darnassus ou de Thunder Bluff jusqu’à Reflet-de-Lune, puis un échantillon, des ingrédients et un onguent à Sombrivage (Darkshore) (Alliance) ou dans Les Tarides (Horde).", es = "Curar veneno se aprende con una misión de clase, no con el instructor. Desde el 14: del instructor de Darnassus o Cima del Trueno a Claro de la Luna; luego una muestra, ingredientes y un ungüento en Costa Oscura (Alianza) o en Los Baldíos (Horda).", pt = "Curar Veneno é aprendido em uma missão de classe, não com o instrutor. A partir do 14: do instrutor em Darnassus ou Penhasco do Trovão para Clareira da Lua; depois uma amostra, ingredientes e um unguento em Costa Negra (Aliança) ou em Sertões (Horda).", ru = "Выведение яда изучается в классовом задании, а не у учителя. С 14-го: от учителя в «Дарнасс» или «Громовой Утес» в «Лунная поляна», затем проба, ингредиенты и мазь в «Темные берега» (Альянс) или в «Степи» (Орда)." }
        },
        {
          ["do"] = "learn",
          spells = { 5187 }
        },
        {
          ["do"] = "learn",
          spells = { 782 }
        },
        {
          ["do"] = "learn",
          spells = { 5178 }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest für Vergiftung heilen (Ablauf beim Zauber oben). Erledige sie zusammen mit der Wassergestalt-Quest ab 16: Beide führen zur Moonglade und in dieselben Gebiete. Verlasse Dunkelküste bzw. das Brachland erst, wenn alle Aufgaben beider Ketten dort fertig sind.", en = "Class quest for Cure Poison (steps at the spell above). Do it together with the Aquatic Form quest from 16: both lead to Moonglade and into the same zones. Do not leave Darkshore or The Barrens until every task of both chains there is done.", fr = "Quête de classe pour Guérison du poison (étapes au sort ci-dessus). Faites-la avec la quête de la forme aquatique dès 16 : les deux mènent à Reflet-de-Lune et dans les mêmes zones. Ne quittez pas Sombrivage (Darkshore) ou Les Tarides avant d’y avoir fini toutes les tâches des deux chaînes.", es = "Misión de clase para Curar veneno (pasos en el hechizo de arriba). Hazla junto con la misión de la forma acuática desde el 16: ambas llevan a Claro de la Luna y a las mismas zonas. No dejes Costa Oscura o Los Baldíos hasta terminar allí todas las tareas de ambas cadenas.", pt = "Missão de classe para Curar Veneno (etapas no feitiço acima). Faça junto com a missão da forma aquática a partir do 16: ambas levam a Clareira da Lua e às mesmas zonas. Não saia de Costa Negra ou de Sertões antes de concluir lá todas as tarefas das duas cadeias.", ru = "Классовое задание на «Выведение яда» (шаги — у заклинания выше). Выполняйте вместе с заданием на водный облик с 16-го: оба ведут в «Лунная поляна» и в те же зоны. Не покидайте «Темные берега» или «Степи», пока не закончите там все поручения обеих цепочек." }
        }
      }
    },
    {
      level = 16,
      items = {
        {
          ["do"] = "info",
          note = { de = "Wassergestalt lernst du über eine Klassenquest, nicht beim Lehrer. Ab 16: Prüfungen an der Moonglade und zwei Anhängerhälften aus Kisten an fernen Küsten. Belohnung zur Wahl: ein Gürtel oder ein Götze, der die Manakosten der Gestaltwandlung senkt.", en = "Aquatic Form is learned from a class quest, not from the trainer. From 16: trials in Moonglade and two pendant halves from lockboxes on distant coasts. Reward of your choice: a belt or an idol that lowers the Mana cost of shapeshifting.", fr = "Forme aquatique s’apprend par une quête de classe, pas auprès du maître. Dès 16 : épreuves à Reflet-de-Lune et deux moitiés de pendentif dans des coffres sur des côtes lointaines. Récompense au choix : une ceinture ou une idole qui réduit le coût en mana des changements de forme.", es = "Forma acuática se aprende con una misión de clase, no con el instructor. Desde el 16: pruebas en Claro de la Luna y dos mitades de colgante en cofres en costas lejanas. Recompensa a elegir: un cinturón o un ídolo que reduce el coste de maná de los cambios de forma.", pt = "Forma Aquática é aprendido em uma missão de classe, não com o instrutor. A partir do 16: provas em Clareira da Lua e duas metades de pingente em baús em costas distantes. Recompensa à escolha: um cinto ou um ídolo que reduz o custo de mana das transformações.", ru = "Водный облик изучается в классовом задании, а не у учителя. С 16-го: испытания в «Лунная поляна» и две половинки кулона из сундуков на далеких берегах. Награда на выбор: пояс или идол, снижающий стоимость смены облика." }
        },
        {
          ["do"] = "learn",
          spells = { 8925 }
        },
        {
          ["do"] = "learn",
          spells = { 1430 }
        },
        {
          ["do"] = "learn",
          spells = { 779 }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest für Wassergestalt: In der Moonglade holst du eine Schmuckkugel vom Grund des Sees und bringst sie in 5 Minuten zu einem Druiden am Schrein. Die Anhängerhälften liegen in Kisten: Allianz an der Nordküste von Dunkelküste und an der Westküste von Westfall, Horde in Silberwald und im Norden des Brachland. Am Schrein fügst du sie zusammen.", en = "Class quest for Aquatic Form: in Moonglade you fetch a bauble from the bottom of the lake and bring it to a druid at the shrine within 5 minutes. The pendant halves lie in lockboxes: Alliance on the north coast of Darkshore and the west coast of Westfall, Horde in Silverpine Forest and in the north of The Barrens. You join them at the shrine.", fr = "Quête de classe pour Forme aquatique : à Reflet-de-Lune, vous récupérez une babiole au fond du lac et l’apportez en 5 minutes à un druide du sanctuaire. Les moitiés du pendentif sont dans des coffres : Alliance sur la côte nord de Sombrivage (Darkshore) et la côte ouest de Marche de l'Ouest (Westfall), Horde à Forêt des Pins argentés (Silverpine Forest) et dans le nord de Les Tarides. Vous les assemblez au sanctuaire.", es = "Misión de clase para Forma acuática: en Claro de la Luna sacas un abalorio del fondo del lago y lo llevas en 5 minutos a un druida del santuario. Las mitades del colgante están en cofres: Alianza en la costa norte de Costa Oscura y en la costa oeste de Páramos de Poniente; Horda en Bosque de Argénteos y en el norte de Los Baldíos. Las unes en el santuario.", pt = "Missão de classe para Forma Aquática: em Clareira da Lua você pega uma bugiganga no fundo do lago e a leva em 5 minutos a um druida no santuário. As metades do pingente estão em baús: Aliança na costa norte de Costa Negra e na costa oeste de Cerro Oeste; Horda em Floresta de Pinhaprata e no norte de Sertões. Você as une no santuário.", ru = "Классовое задание на «Водный облик»: в «Лунная поляна» вы достаете безделушку со дна озера и за 5 минут относите друиду у святилища. Половинки кулона лежат в сундуках: Альянс — на северном берегу «Темные берега» и на западном берегу «Западный Край», Орда — в «Серебряный бор» и на севере «Степи». Соединяете их у святилища." }
        }
      }
    },
    {
      level = 18,
      items = {
        {
          ["do"] = "learn",
          spells = { 1062 }
        },
        {
          ["do"] = "learn",
          spells = { 770 }
        },
        {
          ["do"] = "learn",
          spells = { 2637 }
        },
        {
          ["do"] = "learn",
          spells = { 6808 }
        },
        {
          ["do"] = "learn",
          spells = { 16810 }
        },
        {
          ["do"] = "learn",
          spells = { 8938 }
        }
      }
    },
    {
      level = 20,
      items = {
        {
          ["do"] = "info",
          note = { de = "Katzengestalt lernst du über eine Klassenquest, nicht beim Lehrer. Laut Questdaten und Guides lehrt dich die letzte Abgabe der Katzengestalt-Quest auf Stufe 20 die Katzengestalt zusammen mit Klaue, Schleichen und Zerfetzen. Die Spieldaten führen diesen Rang noch als Lehrerzauber: Steht er nach der Quest beim Lehrer, dort kaufen.", en = "Cat Form is learned from a class quest, not from the trainer. According to quest data and guides, the last hand-in of the Cat Form quest at level 20 teaches Cat Form together with Claw, Prowl and Rip. The game data still lists this rank as a trainer spell: if the trainer offers it after the quest, buy it there.", fr = "Forme de félin s’apprend par une quête de classe, pas auprès du maître. Selon les données de quête et les guides, la dernière remise de la quête de la forme de félin au niveau 20 apprend Forme de félin avec Griffe, Rôder et Déchirure. Les données du jeu indiquent encore ce rang chez le maître : s’il le propose après la quête, achetez-le là.", es = "Forma felina se aprende con una misión de clase, no con el instructor. Según los datos de misión y las guías, la última entrega de la misión de la forma felina en el nivel 20 enseña Forma felina junto con Zarpa, Acechar y Destripar. Los datos del juego aún muestran este rango en el instructor: si te lo ofrece tras la misión, cómpralo allí.", pt = "Forma de Felino é aprendido em uma missão de classe, não com o instrutor. Segundo os dados de missão e os guias, a última entrega da missão da forma de felino no nível 20 ensina Forma de Felino junto com Garra, Espreitar e Rasgar. Os dados do jogo ainda listam este grau no instrutor: se ele oferecer após a missão, compre lá.", ru = "Облик кошки изучается в классовом задании, а не у учителя. По данным заданий и гайдам, последняя сдача задания на облик кошки на 20-м уровне обучает «Облик кошки» вместе с «Когти», «Крадущийся зверь» и «Разорвать». Игровые данные все еще числят этот ранг у учителя: если он предлагает его после задания, купите там." }
        },
        {
          ["do"] = "info",
          note = { de = "Klaue lernst du über eine Klassenquest, nicht beim Lehrer. Laut Questdaten und Guides lehrt dich die letzte Abgabe der Katzengestalt-Quest auf Stufe 20 die Katzengestalt zusammen mit Klaue, Schleichen und Zerfetzen. Die Spieldaten führen diesen Rang noch als Lehrerzauber: Steht er nach der Quest beim Lehrer, dort kaufen.", en = "Claw is learned from a class quest, not from the trainer. According to quest data and guides, the last hand-in of the Cat Form quest at level 20 teaches Cat Form together with Claw, Prowl and Rip. The game data still lists this rank as a trainer spell: if the trainer offers it after the quest, buy it there.", fr = "Griffe s’apprend par une quête de classe, pas auprès du maître. Selon les données de quête et les guides, la dernière remise de la quête de la forme de félin au niveau 20 apprend Forme de félin avec Griffe, Rôder et Déchirure. Les données du jeu indiquent encore ce rang chez le maître : s’il le propose après la quête, achetez-le là.", es = "Zarpa se aprende con una misión de clase, no con el instructor. Según los datos de misión y las guías, la última entrega de la misión de la forma felina en el nivel 20 enseña Forma felina junto con Zarpa, Acechar y Destripar. Los datos del juego aún muestran este rango en el instructor: si te lo ofrece tras la misión, cómpralo allí.", pt = "Garra é aprendido em uma missão de classe, não com o instrutor. Segundo os dados de missão e os guias, a última entrega da missão da forma de felino no nível 20 ensina Forma de Felino junto com Garra, Espreitar e Rasgar. Os dados do jogo ainda listam este grau no instrutor: se ele oferecer após a missão, compre lá.", ru = "Когти изучается в классовом задании, а не у учителя. По данным заданий и гайдам, последняя сдача задания на облик кошки на 20-м уровне обучает «Облик кошки» вместе с «Когти», «Крадущийся зверь» и «Разорвать». Игровые данные все еще числят этот ранг у учителя: если он предлагает его после задания, купите там." }
        },
        {
          ["do"] = "learn",
          spells = { 1735 }
        },
        {
          ["do"] = "learn",
          spells = { 5188 }
        },
        {
          ["do"] = "learn",
          spells = { 6756 }
        },
        {
          ["do"] = "learn",
          spells = { 16864 }
        },
        {
          ["do"] = "info",
          note = { de = "Schleichen lernst du über eine Klassenquest, nicht beim Lehrer. Laut Questdaten und Guides lehrt dich die letzte Abgabe der Katzengestalt-Quest auf Stufe 20 die Katzengestalt zusammen mit Klaue, Schleichen und Zerfetzen. Die Spieldaten führen diesen Rang noch als Lehrerzauber: Steht er nach der Quest beim Lehrer, dort kaufen.", en = "Prowl is learned from a class quest, not from the trainer. According to quest data and guides, the last hand-in of the Cat Form quest at level 20 teaches Cat Form together with Claw, Prowl and Rip. The game data still lists this rank as a trainer spell: if the trainer offers it after the quest, buy it there.", fr = "Rôder s’apprend par une quête de classe, pas auprès du maître. Selon les données de quête et les guides, la dernière remise de la quête de la forme de félin au niveau 20 apprend Forme de félin avec Griffe, Rôder et Déchirure. Les données du jeu indiquent encore ce rang chez le maître : s’il le propose après la quête, achetez-le là.", es = "Acechar se aprende con una misión de clase, no con el instructor. Según los datos de misión y las guías, la última entrega de la misión de la forma felina en el nivel 20 enseña Forma felina junto con Zarpa, Acechar y Destripar. Los datos del juego aún muestran este rango en el instructor: si te lo ofrece tras la misión, cómpralo allí.", pt = "Espreitar é aprendido em uma missão de classe, não com o instrutor. Segundo os dados de missão e os guias, a última entrega da missão da forma de felino no nível 20 ensina Forma de Felino junto com Garra, Espreitar e Rasgar. Os dados do jogo ainda listam este grau no instrutor: se ele oferecer após a missão, compre lá.", ru = "Крадущийся зверь изучается в классовом задании, а не у учителя. По данным заданий и гайдам, последняя сдача задания на облик кошки на 20-м уровне обучает «Облик кошки» вместе с «Когти», «Крадущийся зверь» и «Разорвать». Игровые данные все еще числят этот ранг у учителя: если он предлагает его после задания, купите там." }
        },
        {
          ["do"] = "learn",
          spells = { 20484 }
        },
        {
          ["do"] = "info",
          note = { de = "Zerfetzen lernst du über eine Klassenquest, nicht beim Lehrer. Laut Questdaten und Guides lehrt dich die letzte Abgabe der Katzengestalt-Quest auf Stufe 20 die Katzengestalt zusammen mit Klaue, Schleichen und Zerfetzen. Die Spieldaten führen diesen Rang noch als Lehrerzauber: Steht er nach der Quest beim Lehrer, dort kaufen.", en = "Rip is learned from a class quest, not from the trainer. According to quest data and guides, the last hand-in of the Cat Form quest at level 20 teaches Cat Form together with Claw, Prowl and Rip. The game data still lists this rank as a trainer spell: if the trainer offers it after the quest, buy it there.", fr = "Déchirure s’apprend par une quête de classe, pas auprès du maître. Selon les données de quête et les guides, la dernière remise de la quête de la forme de félin au niveau 20 apprend Forme de félin avec Griffe, Rôder et Déchirure. Les données du jeu indiquent encore ce rang chez le maître : s’il le propose après la quête, achetez-le là.", es = "Destripar se aprende con una misión de clase, no con el instructor. Según los datos de misión y las guías, la última entrega de la misión de la forma felina en el nivel 20 enseña Forma felina junto con Zarpa, Acechar y Destripar. Los datos del juego aún muestran este rango en el instructor: si te lo ofrece tras la misión, cómpralo allí.", pt = "Rasgar é aprendido em uma missão de classe, não com o instrutor. Segundo os dados de missão e os guias, a última entrega da missão da forma de felino no nível 20 ensina Forma de Felino junto com Garra, Espreitar e Rasgar. Os dados do jogo ainda listam este grau no instrutor: se ele oferecer após a missão, compre lá.", ru = "Разорвать изучается в классовом задании, а не у учителя. По данным заданий и гайдам, последняя сдача задания на облик кошки на 20-м уровне обучает «Облик кошки» вместе с «Когти», «Крадущийся зверь» и «Разорвать». Игровые данные все еще числят этот ранг у учителя: если он предлагает его после задания, купите там." }
        },
        {
          ["do"] = "learn",
          spells = { 5221 },
          note = { de = "Anders als Klaue, Schleichen und Zerfetzen kommt Schreddern nicht aus der Katzengestalt-Quest: Du kaufst es hier.", en = "Unlike Claw, Prowl and Rip, Shred does not come from the Cat Form quest: you buy it here.", fr = "Contrairement à Griffe, Rôder et Déchirure, Lambeau ne vient pas de la quête de la forme de félin : vous l’achetez ici.", es = "A diferencia de Zarpa, Acechar y Destripar, Triturar no viene de la misión de la forma felina: lo compras aquí.", pt = "Ao contrário de Garra, Espreitar e Rasgar, Despedaçar não vem da missão da forma de felino: você compra aqui.", ru = "В отличие от «Когти», «Крадущийся зверь» и «Разорвать», «Полоснуть» не дается за задание на облик кошки: его покупают здесь." }
        },
        {
          ["do"] = "optional",
          spells = { 2912 },
          note = { de = "Gehört zum Gleichgewicht-Druiden (Sternenfeuer braucht Talente wie Finsternis); Wilder Kampf nutzt den Zauber laut Guides nicht.", en = "Belongs to the Balance druid (Starfire needs talents such as Eclipse); according to the guides Feral does not use it.", fr = "Appartient au druide Équilibre (Feu stellaire a besoin de talents comme Éclipse) ; selon les guides, la spécialisation farouche ne s’en sert pas.", es = "Pertenece al druida de Equilibrio (Fuego estelar necesita talentos como Eclipse); según las guías, el feral no lo usa.", pt = "Pertence ao druida de Equilíbrio (Fogo Estelar precisa de talentos como Eclipse); segundo os guias, o feral não o usa.", ru = "Относится к друиду баланса («Звездный огонь» нуждается в талантах вроде «Затмение»); по гайдам «Сила зверя» его не использует." }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest für Katzengestalt (neu in Forever): vom Lehrer in Darnassus oder Thunder Bluff zur Moonglade, zum Katzengeist im Süden (Himmelsgeborene: zu einem windgeborenen Katzengeist). Drei Relikte holst du aus einem Grabhügel; eine Statue am Eingang tarnt dich 5 Minuten lang. Die Abgabe in der Hauptstadt lehrt Katzengestalt, Klaue, Schleichen und Zerfetzen.", en = "Class quest for Cat Form (new in Forever): from the trainer in Darnassus or Thunder Bluff to Moonglade and the cat spirit in the south (Skyborne: a windborne cat spirit). You fetch three relics from a barrow; a statue at the entrance hides you for 5 minutes. The hand-in in the capital teaches Cat Form, Claw, Prowl and Rip.", fr = "Quête de classe pour Forme de félin (nouvelle dans Forever) : du maître de Darnassus ou des Thunder Bluff jusqu’à Reflet-de-Lune et l’esprit du félin au sud (Éolides : un esprit de félin éolien). Vous récupérez trois reliques dans un tertre ; une statue à l’entrée vous dissimule pendant 5 minutes. La remise dans la capitale apprend la forme de félin, Griffe, Rôder et Déchirure.", es = "Misión de clase para Forma felina (nueva en Forever): del instructor de Darnassus o Cima del Trueno a Claro de la Luna y al espíritu felino del sur (Cielonatos: un espíritu felino del viento). Sacas tres reliquias de un túmulo; una estatua en la entrada te oculta durante 5 minutos. La entrega en la capital enseña la forma felina, Zarpa, Acechar y Destripar.", pt = "Missão de classe para Forma de Felino (nova no Forever): do instrutor em Darnassus ou Penhasco do Trovão para Clareira da Lua e o espírito felino no sul (Celonatos: um espírito felino do vento). Você pega três relíquias num túmulo; uma estátua na entrada oculta você por 5 minutos. A entrega na capital ensina a forma de felino, Garra, Espreitar e Rasgar.", ru = "Классовое задание на «Облик кошки» (новое в Forever): от учителя в «Дарнасс» или «Громовой Утес» в «Лунная поляна» к духу кошки на юге (небеснорожденные — к духу ветреной кошки). Три реликвии вы достаете из кургана; статуя у входа скрывает вас на 5 минут. Сдача в столице обучает облику кошки, «Когти», «Крадущийся зверь» и «Разорвать»." }
        },
        {
          ["do"] = "info",
          note = { de = "Ab 20 bringt dir ein Waffenmeister Stangenwaffen bei; Zweihandwaffen sind für Wilder Kampf die beste Wahl, weil ihre DPS in den Gestalten zählt.", en = "From 20 a weapon master teaches you polearms; two-handed weapons are the best choice for Feral because their DPS counts in forms.", fr = "Dès 20, un maître d’armes vous apprend les armes d’hast ; les armes à deux mains sont le meilleur choix en farouche, car leur DPS compte en forme.", es = "Desde el 20 un maestro de armas te enseña armas de asta; las armas a dos manos son la mejor opción para el feral porque su DPS cuenta en las formas.", pt = "A partir do 20 um mestre de armas ensina armas de haste; armas de duas mãos são a melhor escolha para o feral porque o DPS delas conta nas formas.", ru = "С 20-го мастер оружия обучает древковому оружию; двуручное оружие — лучший выбор для «Силы зверя», ведь его DPS учитывается в обликах." }
        }
      }
    },
    {
      level = 22,
      items = {
        {
          ["do"] = "learn",
          spells = { 8926 }
        },
        {
          ["do"] = "learn",
          spells = { 2090 }
        },
        {
          ["do"] = "learn",
          spells = { 2908 }
        },
        {
          ["do"] = "optional",
          spells = { 5179 },
          note = { de = "Ab 20 kämpfst du in Katzen- oder Bärengestalt; keine Wilder-Kampf-Rotation der Guides nutzt Zorn danach noch. Nur lernen, wenn du weiter mit Zaubern anlockst.", en = "From 20 you fight in Cat or Bear Form; no Feral rotation in the guides uses Wrath after that. Only learn it if you keep pulling with spells.", fr = "Dès 20, vous combattez en forme de félin ou d’ours ; aucune rotation farouche des guides n’utilise encore Colère. À apprendre seulement si vous attirez toujours avec des sorts.", es = "Desde el 20 luchas en forma felina o de oso; ninguna rotación feral de las guías usa ya Cólera. Apréndelo solo si sigues atrayendo con hechizos.", pt = "A partir do 20 você luta em forma de felino ou de urso; nenhuma rotação feral dos guias usa mais Ira. Aprenda só se continuar puxando com feitiços.", ru = "С 20-го вы сражаетесь в облике кошки или медведя; ни одна ротация «Силы зверя» в гайдах больше не использует «Гнев». Изучайте, только если и дальше начинаете бой заклинаниями." }
        }
      }
    },
    {
      level = 24,
      items = {
        {
          ["do"] = "learn",
          spells = { 1328618 }
        },
        {
          ["do"] = "learn",
          spells = { 1822 }
        },
        {
          ["do"] = "learn",
          spells = { 8939 }
        },
        {
          ["do"] = "learn",
          spells = { 2782 }
        },
        {
          ["do"] = "learn",
          spells = { 1237948 }
        },
        {
          ["do"] = "learn",
          spells = { 780 }
        },
        {
          ["do"] = "learn",
          spells = { 1075 }
        }
      }
    },
    {
      level = 26,
      items = {
        {
          ["do"] = "learn",
          spells = { 2893 }
        },
        {
          ["do"] = "learn",
          spells = { 1850 }
        },
        {
          ["do"] = "learn",
          spells = { 5189 }
        },
        {
          ["do"] = "learn",
          spells = { 6809 }
        },
        {
          ["do"] = "optional",
          spells = { 8949 },
          note = { de = "Gehört zum Gleichgewicht-Druiden (Sternenfeuer braucht Talente wie Finsternis); Wilder Kampf nutzt den Zauber laut Guides nicht.", en = "Belongs to the Balance druid (Starfire needs talents such as Eclipse); according to the guides Feral does not use it.", fr = "Appartient au druide Équilibre (Feu stellaire a besoin de talents comme Éclipse) ; selon les guides, la spécialisation farouche ne s’en sert pas.", es = "Pertenece al druida de Equilibrio (Fuego estelar necesita talentos como Eclipse); según las guías, el feral no lo usa.", pt = "Pertence ao druida de Equilíbrio (Fogo Estelar precisa de talentos como Eclipse); segundo os guias, o feral não o usa.", ru = "Относится к друиду баланса («Звездный огонь» нуждается в талантах вроде «Затмение»); по гайдам «Сила зверя» его не использует." }
        }
      }
    },
    {
      level = 28,
      items = {
        {
          ["do"] = "learn",
          spells = { 5209 }
        },
        {
          ["do"] = "learn",
          spells = { 3029 }
        },
        {
          ["do"] = "learn",
          spells = { 8998 }
        },
        {
          ["do"] = "learn",
          spells = { 5195 }
        },
        {
          ["do"] = "learn",
          spells = { 8927 }
        },
        {
          ["do"] = "learn",
          spells = { 16811 }
        },
        {
          ["do"] = "learn",
          spells = { 2091 }
        },
        {
          ["do"] = "learn",
          spells = { 9492 }
        }
      }
    },
    {
      level = 30,
      items = {
        {
          ["do"] = "learn",
          spells = { 6798 }
        },
        {
          ["do"] = "learn",
          spells = { 778 }
        },
        {
          ["do"] = "learn",
          spells = { 5234 }
        },
        {
          ["do"] = "learn",
          spells = { 20739 }
        },
        {
          ["do"] = "learn",
          spells = { 8940 }
        },
        {
          ["do"] = "learn",
          spells = { 6800 }
        },
        {
          ["do"] = "learn",
          spells = { 740 }
        },
        {
          ["do"] = "learn",
          spells = { 783 }
        },
        {
          ["do"] = "optional",
          spells = { 5180 },
          note = { de = "Ab 20 kämpfst du in Katzen- oder Bärengestalt; keine Wilder-Kampf-Rotation der Guides nutzt Zorn danach noch. Nur lernen, wenn du weiter mit Zaubern anlockst.", en = "From 20 you fight in Cat or Bear Form; no Feral rotation in the guides uses Wrath after that. Only learn it if you keep pulling with spells.", fr = "Dès 20, vous combattez en forme de félin ou d’ours ; aucune rotation farouche des guides n’utilise encore Colère. À apprendre seulement si vous attirez toujours avec des sorts.", es = "Desde el 20 luchas en forma felina o de oso; ninguna rotación feral de las guías usa ya Cólera. Apréndelo solo si sigues atrayendo con hechizos.", pt = "A partir do 20 você luta em forma de felino ou de urso; nenhuma rotação feral dos guias usa mais Ira. Aprenda só se continuar puxando com feitiços.", ru = "С 20-го вы сражаетесь в облике кошки или медведя; ни одна ротация «Силы зверя» в гайдах больше не использует «Гнев». Изучайте, только если и дальше начинаете бой заклинаниями." }
        }
      }
    },
    {
      level = 32,
      items = {
        {
          ["do"] = "learn",
          spells = { 9490 }
        },
        {
          ["do"] = "learn",
          spells = { 22568 }
        },
        {
          ["do"] = "learn",
          spells = { 6778 }
        },
        {
          ["do"] = "learn",
          spells = { 1328829 }
        },
        {
          ["do"] = "learn",
          spells = { 6785 }
        },
        {
          ["do"] = "learn",
          spells = { 5225 }
        }
      }
    },
    {
      level = 34,
      items = {
        {
          ["do"] = "learn",
          spells = { 1328616 }
        },
        {
          ["do"] = "learn",
          spells = { 8972 }
        },
        {
          ["do"] = "learn",
          spells = { 8928 }
        },
        {
          ["do"] = "learn",
          spells = { 1823 }
        },
        {
          ["do"] = "learn",
          spells = { 3627 }
        },
        {
          ["do"] = "optional",
          spells = { 8950 },
          note = { de = "Gehört zum Gleichgewicht-Druiden (Sternenfeuer braucht Talente wie Finsternis); Wilder Kampf nutzt den Zauber laut Guides nicht.", en = "Belongs to the Balance druid (Starfire needs talents such as Eclipse); according to the guides Feral does not use it.", fr = "Appartient au druide Équilibre (Feu stellaire a besoin de talents comme Éclipse) ; selon les guides, la spécialisation farouche ne s’en sert pas.", es = "Pertenece al druida de Equilibrio (Fuego estelar necesita talentos como Eclipse); según las guías, el feral no lo usa.", pt = "Pertence ao druida de Equilíbrio (Fogo Estelar precisa de talentos como Eclipse); segundo os guias, o feral não o usa.", ru = "Относится к друиду баланса («Звездный огонь» нуждается в талантах вроде «Затмение»); по гайдам «Сила зверя» его не использует." }
        },
        {
          ["do"] = "learn",
          spells = { 769 }
        },
        {
          ["do"] = "learn",
          spells = { 8914 }
        }
      }
    },
    {
      level = 36,
      items = {
        {
          ["do"] = "learn",
          spells = { 22842 }
        },
        {
          ["do"] = "learn",
          spells = { 9005 }
        },
        {
          ["do"] = "learn",
          spells = { 8941 }
        },
        {
          ["do"] = "learn",
          spells = { 1237949 }
        },
        {
          ["do"] = "learn",
          spells = { 9493 }
        }
      }
    },
    {
      level = 38,
      items = {
        {
          ["do"] = "learn",
          spells = { 5201 }
        },
        {
          ["do"] = "learn",
          spells = { 5196 }
        },
        {
          ["do"] = "learn",
          spells = { 8903 }
        },
        {
          ["do"] = "learn",
          spells = { 18657 }
        },
        {
          ["do"] = "learn",
          spells = { 16812 }
        },
        {
          ["do"] = "learn",
          spells = { 8992 }
        },
        {
          ["do"] = "learn",
          spells = { 8955 }
        },
        {
          ["do"] = "optional",
          spells = { 6780 },
          note = { de = "Ab 20 kämpfst du in Katzen- oder Bärengestalt; keine Wilder-Kampf-Rotation der Guides nutzt Zorn danach noch. Nur lernen, wenn du weiter mit Zaubern anlockst.", en = "From 20 you fight in Cat or Bear Form; no Feral rotation in the guides uses Wrath after that. Only learn it if you keep pulling with spells.", fr = "Dès 20, vous combattez en forme de félin ou d’ours ; aucune rotation farouche des guides n’utilise encore Colère. À apprendre seulement si vous attirez toujours avec des sorts.", es = "Desde el 20 luchas en forma felina o de oso; ninguna rotación feral de las guías usa ya Cólera. Apréndelo solo si sigues atrayendo con hechizos.", pt = "A partir do 20 você luta em forma de felino ou de urso; nenhuma rotação feral dos guias usa mais Ira. Aprenda só se continuar puxando com feitiços.", ru = "С 20-го вы сражаетесь в облике кошки или медведя; ни одна ротация «Силы зверя» в гайдах больше не использует «Гнев». Изучайте, только если и дальше начинаете бой заклинаниями." }
        }
      }
    },
    {
      level = 40,
      items = {
        {
          ["do"] = "learn",
          spells = { 9000 }
        },
        {
          ["do"] = "learn",
          spells = { 9634 }
        },
        {
          ["do"] = "learn",
          spells = { 20719 }
        },
        {
          ["do"] = "learn",
          spells = { 22827 }
        },
        {
          ["do"] = "optional",
          spells = { 16914 },
          note = { de = "Kanalisierter Flächenzauber des Gleichgewicht-Druiden; die Wilder-Kampf-Rotationen der Guides nutzen ihn nicht.", en = "Channelled area spell of the Balance druid; the Feral rotations in the guides do not use it.", fr = "Sort de zone canalisé du druide Équilibre ; les rotations farouches des guides ne l’utilisent pas.", es = "Hechizo de área canalizado del druida de Equilibrio; las rotaciones ferales de las guías no lo usan.", pt = "Feitiço de área canalizado do druida de Equilíbrio; as rotações ferais dos guias não o usam.", ru = "Поддерживаемое заклинание по площади для друида баланса; ротации «Силы зверя» в гайдах его не используют." }
        },
        {
          ["do"] = "learn",
          spells = { 29166 }
        },
        {
          ["do"] = "learn",
          spells = { 8907 }
        },
        {
          ["do"] = "learn",
          spells = { 8929 }
        },
        {
          ["do"] = "learn",
          spells = { 6783 }
        },
        {
          ["do"] = "learn",
          spells = { 20742 }
        },
        {
          ["do"] = "learn",
          spells = { 8910 }
        },
        {
          ["do"] = "learn",
          spells = { 8918 }
        },
        {
          ["do"] = "info",
          note = { de = "Ab 40: zweite Talentverteilung für 50 Gold bei jedem Druidenlehrer. Damit hast du zum Beispiel eine Bären-Verteilung zum Tanken in Dungeons oder Wiederherstellung zum Heilen dabei.", en = "From 40: second spec for 50 gold at any druid trainer. It lets you keep, for example, a bear spec for dungeon tanking or Restoration for healing.", fr = "Dès 40 : seconde spécialisation pour 50 pièces d’or chez n’importe quel maître druide. Vous gardez ainsi par exemple une spécialisation ours pour tanker en donjon ou Restauration pour soigner.", es = "Desde el 40: segunda especialización por 50 de oro con cualquier instructor de druidas. Así tienes, por ejemplo, una de oso para tanquear mazmorras o Restauración para sanar.", pt = "A partir do 40: segunda especialização por 50 de ouro com qualquer instrutor de druidas. Assim você tem, por exemplo, uma de urso para tanquear masmorras ou Restauração para curar.", ru = "С 40-го: вторая специализация за 50 золотых у любого учителя друидов. Так у вас будет, например, медвежья для танкования в подземельях или лечебная." }
        }
      }
    },
    {
      level = 42,
      items = {
        {
          ["do"] = "learn",
          spells = { 9747 }
        },
        {
          ["do"] = "learn",
          spells = { 9749 }
        },
        {
          ["do"] = "learn",
          spells = { 414644 }
        },
        {
          ["do"] = "learn",
          spells = { 9745 }
        },
        {
          ["do"] = "learn",
          spells = { 6787 }
        },
        {
          ["do"] = "learn",
          spells = { 9750 }
        },
        {
          ["do"] = "optional",
          spells = { 8951 },
          note = { de = "Gehört zum Gleichgewicht-Druiden (Sternenfeuer braucht Talente wie Finsternis); Wilder Kampf nutzt den Zauber laut Guides nicht.", en = "Belongs to the Balance druid (Starfire needs talents such as Eclipse); according to the guides Feral does not use it.", fr = "Appartient au druide Équilibre (Feu stellaire a besoin de talents comme Éclipse) ; selon les guides, la spécialisation farouche ne s’en sert pas.", es = "Pertenece al druida de Equilibrio (Fuego estelar necesita talentos como Eclipse); según las guías, el feral no lo usa.", pt = "Pertence ao druida de Equilíbrio (Fogo Estelar precisa de talentos como Eclipse); segundo os guias, o feral não o usa.", ru = "Относится к друиду баланса («Звездный огонь» нуждается в талантах вроде «Затмение»); по гайдам «Сила зверя» его не использует." }
        }
      }
    },
    {
      level = 44,
      items = {
        {
          ["do"] = "learn",
          spells = { 22812 }
        },
        {
          ["do"] = "learn",
          spells = { 9758 }
        },
        {
          ["do"] = "learn",
          spells = { 1824 }
        },
        {
          ["do"] = "learn",
          spells = { 9752 }
        },
        {
          ["do"] = "learn",
          spells = { 9754 }
        },
        {
          ["do"] = "learn",
          spells = { 9756 }
        }
      }
    },
    {
      level = 46,
      items = {
        {
          ["do"] = "learn",
          spells = { 8983 }
        },
        {
          ["do"] = "learn",
          spells = { 9821 }
        },
        {
          ["do"] = "learn",
          spells = { 9833 }
        },
        {
          ["do"] = "learn",
          spells = { 9823 }
        },
        {
          ["do"] = "learn",
          spells = { 9839 }
        },
        {
          ["do"] = "learn",
          spells = { 9829 }
        },
        {
          ["do"] = "optional",
          spells = { 8905 },
          note = { de = "Ab 20 kämpfst du in Katzen- oder Bärengestalt; keine Wilder-Kampf-Rotation der Guides nutzt Zorn danach noch. Nur lernen, wenn du weiter mit Zaubern anlockst.", en = "From 20 you fight in Cat or Bear Form; no Feral rotation in the guides uses Wrath after that. Only learn it if you keep pulling with spells.", fr = "Dès 20, vous combattez en forme de félin ou d’ours ; aucune rotation farouche des guides n’utilise encore Colère. À apprendre seulement si vous attirez toujours avec des sorts.", es = "Desde el 20 luchas en forma felina o de oso; ninguna rotación feral de las guías usa ya Cólera. Apréndelo solo si sigues atrayendo con hechizos.", pt = "A partir do 20 você luta em forma de felino ou de urso; nenhuma rotação feral dos guias usa mais Ira. Aprenda só se continuar puxando com feitiços.", ru = "С 20-го вы сражаетесь в облике кошки или медведя; ни одна ротация «Силы зверя» в гайдах больше не использует «Гнев». Изучайте, только если и дальше начинаете бой заклинаниями." }
        }
      }
    },
    {
      level = 48,
      items = {
        {
          ["do"] = "learn",
          spells = { 9849 }
        },
        {
          ["do"] = "learn",
          spells = { 9852 }
        },
        {
          ["do"] = "learn",
          spells = { 22828 }
        },
        {
          ["do"] = "learn",
          spells = { 16813 }
        },
        {
          ["do"] = "learn",
          spells = { 9856 }
        },
        {
          ["do"] = "learn",
          spells = { 1237950 }
        }
      }
    },
    {
      level = 50,
      items = {
        {
          ["do"] = "learn",
          spells = { 21849 }
        },
        {
          ["do"] = "learn",
          spells = { 9888 }
        },
        {
          ["do"] = "optional",
          spells = { 17401 },
          note = { de = "Kanalisierter Flächenzauber des Gleichgewicht-Druiden; die Wilder-Kampf-Rotationen der Guides nutzen ihn nicht.", en = "Channelled area spell of the Balance druid; the Feral rotations in the guides do not use it.", fr = "Sort de zone canalisé du druide Équilibre ; les rotations farouches des guides ne l’utilisent pas.", es = "Hechizo de área canalizado del druida de Equilibrio; las rotaciones ferales de las guías no lo usan.", pt = "Feitiço de área canalizado do druida de Equilíbrio; as rotações ferais dos guias não o usam.", ru = "Поддерживаемое заклинание по площади для друида баланса; ротации «Силы зверя» в гайдах его не используют." }
        },
        {
          ["do"] = "learn",
          spells = { 1235826 }
        },
        {
          ["do"] = "learn",
          spells = { 9884 }
        },
        {
          ["do"] = "learn",
          spells = { 9880 }
        },
        {
          ["do"] = "learn",
          spells = { 1238069 }
        },
        {
          ["do"] = "learn",
          spells = { 9866 }
        },
        {
          ["do"] = "learn",
          spells = { 20747 }
        },
        {
          ["do"] = "optional",
          spells = { 9875 },
          note = { de = "Gehört zum Gleichgewicht-Druiden (Sternenfeuer braucht Talente wie Finsternis); Wilder Kampf nutzt den Zauber laut Guides nicht.", en = "Belongs to the Balance druid (Starfire needs talents such as Eclipse); according to the guides Feral does not use it.", fr = "Appartient au druide Équilibre (Feu stellaire a besoin de talents comme Éclipse) ; selon les guides, la spécialisation farouche ne s’en sert pas.", es = "Pertenece al druida de Equilibrio (Fuego estelar necesita talentos como Eclipse); según las guías, el feral no lo usa.", pt = "Pertence ao druida de Equilíbrio (Fogo Estelar precisa de talentos como Eclipse); segundo os guias, o feral não o usa.", ru = "Относится к друиду баланса («Звездный огонь» нуждается в талантах вроде «Затмение»); по гайдам «Сила зверя» его не использует." }
        },
        {
          ["do"] = "learn",
          spells = { 9862 }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest (Queststufe 52): Ein Druidenlehrer schickt dich zu einem Druiden im Un'Goro-Krater. Nach einer Sammelaufgabe und einem Test an einem großen Saurier holst du im Versunkener Tempel eine Ranke vom Wächter ganz unten. Belohnung zur Wahl: Brust für Wilder Kampf, Gegenstand für Wiederherstellung oder Stab für Gleichgewicht. Laut Questdaten vergeben sie Druidenlehrer in Thunder Bluff, Darnassus, Sturmwind, Feralas, Teufelswald und an der Moonglade, also für beide Fraktionen.", en = "Class quest (quest level 52): a druid trainer sends you to a druid in Un'Goro Crater. After a gathering task and a test on a large saurian you fetch a vine from the guardian at the very bottom of Sunken Temple. Reward of your choice: a Feral chest, a Restoration item or a Balance staff. According to quest data druid trainers in Thunder Bluff, Darnassus, Stormwind City, Feralas, Felwood and Moonglade give it, so for both factions.", fr = "Quête de classe (niveau de quête 52) : un maître druide vous envoie voir un druide au Cratère d'Un'Goro. Après une collecte et un test sur un grand saurien, vous récupérez une liane sur le gardien tout au fond du Temple englouti. Récompense au choix : torse farouche, objet de Restauration ou bâton d’Équilibre. Selon les données de quête, des maîtres druides des Thunder Bluff, de Darnassus, de Hurlevent, de Feralas, de Gangrebois (Felwood) et de Reflet-de-Lune la donnent, donc pour les deux factions.", es = "Misión de clase (nivel de misión 52): un instructor de druidas te envía a un druida en el Cráter de Un'Goro. Tras una recolección y una prueba con un gran saurio, sacas una enredadera al guardián del fondo del Templo Sumergido. Recompensa a elegir: pecho feral, objeto de Restauración o bastón de Equilibrio. Según los datos de misión la dan instructores de druidas de Cima del Trueno, Darnassus, Ciudad de Ventormenta, Feralas, Frondavil y Claro de la Luna, es decir, para ambas facciones.", pt = "Missão de classe (nível de missão 52): um instrutor de druidas manda você a um druida na Cratera Un'Goro. Depois de uma coleta e de um teste num grande sáurio, você pega uma vinha do guardião bem no fundo do Templo Submerso. Recompensa à escolha: peitoral feral, item de Restauração ou cajado de Equilíbrio. Segundo os dados de missão, instrutores de druidas em Penhasco do Trovão, Darnassus, Ventobravo, Feralas, Selva Maleva e Clareira da Lua a dão, ou seja, para as duas facções.", ru = "Классовое задание (уровень задания 52): учитель друидов отправляет вас к друиду в «Кратер Ун'Горо». После сбора и проверки на крупном ящере вы забираете лозу у стража на самом дне «Затонувший храм». Награда на выбор: доспех для груди для «Силы зверя», предмет для «Исцеления» или посох для баланса. По данным заданий его выдают учителя друидов в «Громовой Утес», «Дарнасс», «Штормград», «Фералас», «Оскверненный лес» и «Лунная поляна», то есть для обеих фракций." }
        }
      }
    },
    {
      level = 52,
      items = {
        {
          ["do"] = "learn",
          spells = { 9892 }
        },
        {
          ["do"] = "learn",
          spells = { 9898 }
        },
        {
          ["do"] = "learn",
          spells = { 9834 }
        },
        {
          ["do"] = "learn",
          spells = { 9840 }
        },
        {
          ["do"] = "learn",
          spells = { 9894 }
        }
      }
    },
    {
      level = 54,
      items = {
        {
          ["do"] = "learn",
          spells = { 9907 }
        },
        {
          ["do"] = "learn",
          spells = { 9904 }
        },
        {
          ["do"] = "learn",
          spells = { 9857 }
        },
        {
          ["do"] = "learn",
          spells = { 9830 }
        },
        {
          ["do"] = "learn",
          spells = { 9901 }
        },
        {
          ["do"] = "learn",
          spells = { 9908 }
        },
        {
          ["do"] = "learn",
          spells = { 9910 }
        },
        {
          ["do"] = "optional",
          spells = { 9912 },
          note = { de = "Ab 20 kämpfst du in Katzen- oder Bärengestalt; keine Wilder-Kampf-Rotation der Guides nutzt Zorn danach noch. Nur lernen, wenn du weiter mit Zaubern anlockst.", en = "From 20 you fight in Cat or Bear Form; no Feral rotation in the guides uses Wrath after that. Only learn it if you keep pulling with spells.", fr = "Dès 20, vous combattez en forme de félin ou d’ours ; aucune rotation farouche des guides n’utilise encore Colère. À apprendre seulement si vous attirez toujours avec des sorts.", es = "Desde el 20 luchas en forma felina o de oso; ninguna rotación feral de las guías usa ya Cólera. Apréndelo solo si sigues atrayendo con hechizos.", pt = "A partir do 20 você luta em forma de felino ou de urso; nenhuma rotação feral dos guias usa mais Ira. Aprenda só se continuar puxando com feitiços.", ru = "С 20-го вы сражаетесь в облике кошки или медведя; ни одна ротация «Силы зверя» в гайдах больше не использует «Гнев». Изучайте, только если и дальше начинаете бой заклинаниями." }
        }
      }
    },
    {
      level = 56,
      items = {
        {
          ["do"] = "learn",
          spells = { 22829 }
        },
        {
          ["do"] = "learn",
          spells = { 9889 }
        },
        {
          ["do"] = "learn",
          spells = { 9827 }
        }
      }
    },
    {
      level = 58,
      items = {
        {
          ["do"] = "learn",
          spells = { 9850 }
        },
        {
          ["do"] = "learn",
          spells = { 9853 }
        },
        {
          ["do"] = "learn",
          spells = { 18658 }
        },
        {
          ["do"] = "learn",
          spells = { 1235827 }
        },
        {
          ["do"] = "learn",
          spells = { 9881 }
        },
        {
          ["do"] = "learn",
          spells = { 9835 }
        },
        {
          ["do"] = "learn",
          spells = { 17329 }
        },
        {
          ["do"] = "learn",
          spells = { 9867 }
        },
        {
          ["do"] = "learn",
          spells = { 9841 }
        },
        {
          ["do"] = "optional",
          spells = { 9876 },
          note = { de = "Gehört zum Gleichgewicht-Druiden (Sternenfeuer braucht Talente wie Finsternis); Wilder Kampf nutzt den Zauber laut Guides nicht.", en = "Belongs to the Balance druid (Starfire needs talents such as Eclipse); according to the guides Feral does not use it.", fr = "Appartient au druide Équilibre (Feu stellaire a besoin de talents comme Éclipse) ; selon les guides, la spécialisation farouche ne s’en sert pas.", es = "Pertenece al druida de Equilibrio (Fuego estelar necesita talentos como Eclipse); según las guías, el feral no lo usa.", pt = "Pertence ao druida de Equilíbrio (Fogo Estelar precisa de talentos como Eclipse); segundo os guias, o feral não o usa.", ru = "Относится к друиду баланса («Звездный огонь» нуждается в талантах вроде «Затмение»); по гайдам «Сила зверя» его не использует." }
        }
      }
    },
    {
      level = 60,
      items = {
        {
          ["do"] = "learn",
          spells = { 31018 }
        },
        {
          ["do"] = "learn",
          spells = { 21850 }
        },
        {
          ["do"] = "learn",
          spells = { 25297 }
        },
        {
          ["do"] = "optional",
          spells = { 17402 },
          note = { de = "Kanalisierter Flächenzauber des Gleichgewicht-Druiden; die Wilder-Kampf-Rotationen der Guides nutzen ihn nicht.", en = "Channelled area spell of the Balance druid; the Feral rotations in the guides do not use it.", fr = "Sort de zone canalisé du druide Équilibre ; les rotations farouches des guides ne l’utilisent pas.", es = "Hechizo de área canalizado del druida de Equilibrio; las rotaciones ferales de las guías no lo usan.", pt = "Feitiço de área canalizado do druida de Equilíbrio; as rotações ferais dos guias não o usam.", ru = "Поддерживаемое заклинание по площади для друида баланса; ротации «Силы зверя» в гайдах его не используют." }
        },
        {
          ["do"] = "learn",
          spells = { 9885 }
        },
        {
          ["do"] = "learn",
          spells = { 1238070 }
        },
        {
          ["do"] = "learn",
          spells = { 9913 }
        },
        {
          ["do"] = "learn",
          spells = { 20748 }
        },
        {
          ["do"] = "learn",
          spells = { 9858 }
        },
        {
          ["do"] = "learn",
          spells = { 25299 }
        },
        {
          ["do"] = "learn",
          spells = { 1237951 }
        },
        {
          ["do"] = "learn",
          spells = { 9896 }
        },
        {
          ["do"] = "optional",
          spells = { 25298 },
          note = { de = "Gehört zum Gleichgewicht-Druiden (Sternenfeuer braucht Talente wie Finsternis); Wilder Kampf nutzt den Zauber laut Guides nicht.", en = "Belongs to the Balance druid (Starfire needs talents such as Eclipse); according to the guides Feral does not use it.", fr = "Appartient au druide Équilibre (Feu stellaire a besoin de talents comme Éclipse) ; selon les guides, la spécialisation farouche ne s’en sert pas.", es = "Pertenece al druida de Equilibrio (Fuego estelar necesita talentos como Eclipse); según las guías, el feral no lo usa.", pt = "Pertence ao druida de Equilíbrio (Fogo Estelar precisa de talentos como Eclipse); segundo os guias, o feral não o usa.", ru = "Относится к друиду баланса («Звездный огонь» нуждается в талантах вроде «Затмение»); по гайдам «Сила зверя» его не использует." }
        },
        {
          ["do"] = "learn",
          spells = { 9863 }
        }
      }
    }
  },
  macros = {
    {
      key = "M01",
      level = 30,
      name = { de = "Gestalten", en = "Forms", fr = "Formes", es = "Formas", pt = "Formas", ru = "Облики" },
      body = "#showtooltip\n/cast [swimming] {spell:1066}; [outdoors] {spell:783}; {spell:768}",
      icon = 132112,
      note = { de = "Eine Taste für alle Reisegestalten: im Wasser Wassergestalt, im Freien Reisegestalt, in Gebäuden Katzengestalt.", en = "One key for every travel form: Aquatic Form in water, Travel Form outdoors, Cat Form indoors.", fr = "Une touche pour toutes les formes de voyage : Forme aquatique dans l’eau, Forme de voyage en extérieur, Forme de félin en intérieur.", es = "Una tecla para todas las formas de viaje: Forma acuática en el agua, Forma de viaje al aire libre, Forma felina en interiores.", pt = "Uma tecla para todas as formas de viagem: Forma Aquática na água, Forma de Viagem ao ar livre, Forma de Felino em ambientes fechados.", ru = "Одна клавиша для всех походных обликов: в воде «Водный облик», на открытой местности «Походный облик», в помещениях «Облик кошки»." }
    },
    {
      key = "M02",
      level = 12,
      name = { de = "Heilen Maus", en = "Mouseover heal", fr = "Soin survol", es = "Cura ratón", pt = "Cura mouse", ru = "Лечение" },
      body = "#showtooltip\n/cast [@mouseover,help,nodead][help,nodead][@player] {spell:8936}",
      icon = 136085,
      note = { de = "Nachwachsen auf den Verbündeten unter der Maus, sonst auf dein freundliches Ziel, sonst auf dich selbst; du musst das Ziel nicht wechseln.", en = "Regrowth on the ally under your mouse, otherwise on your friendly target, otherwise on yourself; you do not have to switch targets.", fr = "Rétablissement sur l’allié sous la souris, sinon sur votre cible amicale, sinon sur vous-même ; inutile de changer de cible.", es = "Recrecimiento sobre el aliado bajo el ratón; si no, sobre tu objetivo amistoso; si no, sobre ti; no tienes que cambiar de objetivo.", pt = "Recrescimento no aliado sob o mouse; senão no seu alvo amigo; senão em você; não precisa trocar de alvo.", ru = "«Восстановление» на союзника под курсором, иначе на дружественную цель, иначе на себя; менять цель не нужно." }
    }
  },
  tips = {
    {
      level = 1,
      text = { de = "Halte Mal der Wildnis und ab 6 Dornen immer aktiv. Locke mit Zorn an und erledige den Rest im Nahkampf, wenn das Mana knapp wird.", en = "Keep Mark of the Wild and, from 6, Thorns up at all times. Pull with Wrath and finish in melee when Mana runs low.", fr = "Gardez toujours Marque du fauve et, dès 6, Epines. Attirez avec Colère et finissez en mêlée quand le mana baisse.", es = "Mantén siempre Marca de lo salvaje y, desde el 6, Espinas. Atrae con Cólera y remata cuerpo a cuerpo cuando te quede poco maná.", pt = "Mantenha sempre Marca do Indomado e, a partir do 6, Espinhos. Puxe com Ira e finalize corpo a corpo quando a mana acabar.", ru = "Всегда держите «Знак дикой природы», а с 6-го и «Шипы». Начинайте бой «Гнев», а когда мана кончается, добивайте в ближнем бою." }
    },
    {
      level = 4,
      text = { de = "Neue Zauber und Ränge gibt es ab jetzt auf jeder geraden Stufe: geh jedes zweite Level zum Lehrer. Verjüngung heilt über Zeit auch während des Kampfes.", en = "From now on new spells and ranks come at every even level: visit the trainer every other level. Rejuvenation heals over time even during a fight.", fr = "Désormais, nouveaux sorts et rangs arrivent à chaque niveau pair : passez chez le maître tous les deux niveaux. Récupération soigne sur la durée même en combat.", es = "Desde ahora hay hechizos y rangos nuevos en cada nivel par: visita al instructor cada dos niveles. Rejuvenecimiento sana en el tiempo incluso en combate.", pt = "De agora em diante há feitiços e graus novos a cada nível par: visite o instrutor a cada dois níveis. Rejuvenescer cura ao longo do tempo mesmo em combate.", ru = "Теперь новые заклинания и ранги появляются на каждом четном уровне: заходите к учителю через уровень. «Омоложение» лечит со временем даже в бою." }
    },
    {
      level = 8,
      text = { de = "Wucherwurzeln wirkt in Forever auch in Gebäuden, aber immer nur auf ein Ziel. Halte damit einen zweiten Gegner fest.", en = "In Forever Entangling Roots also works indoors, but only on one target at a time. Use it to hold a second enemy.", fr = "Dans Forever, Sarments fonctionne aussi en intérieur, mais sur une seule cible à la fois. Immobilisez ainsi un second ennemi.", es = "En Forever Enredaderas también funciona en interiores, pero solo sobre un objetivo a la vez. Úsalo para retener a un segundo enemigo.", pt = "No Forever Raízes Enredantes funciona também em ambientes fechados, mas só num alvo por vez. Use para segurar um segundo inimigo.", ru = "В Forever «Гнев деревьев» действует и в помещениях, но только на одну цель. Удерживайте так второго врага." }
    },
    {
      level = 10,
      text = { de = "Griff der Natur wirkt jetzt für jeden Druiden und auch in Gestalt: Der nächste Nahkampfangreifer wird festgewurzelt. Gut zur Flucht oder zum Abstandgewinnen.", en = "Nature's Grasp now works for every druid and also in form: the next melee attacker gets rooted. Good for escaping or gaining distance.", fr = "Emprise de la nature fonctionne désormais pour tous les druides, même en forme : le prochain attaquant en mêlée est immobilisé. Utile pour fuir ou prendre de la distance.", es = "Gracia de la naturaleza funciona ahora para todos los druidas y también en forma: el siguiente atacante cuerpo a cuerpo queda enraizado. Útil para huir o ganar distancia.", pt = "Enredamento agora funciona para todo druida e também na forma: o próximo atacante corpo a corpo fica enraizado. Bom para fugir ou ganhar distância.", ru = "«Природный захват» теперь есть у каждого друида и действует в облике: следующий атакующий в ближнем бою опутывается корнями. Полезно, чтобы сбежать или разорвать дистанцию." }
    },
    {
      level = 10,
      text = { de = "Kriegsdonner geht in Forever auch in Gestalt: bis zu 5 Gegner 2 Sek. betäuben, ohne die Bärengestalt zu verlassen.", en = "In Forever War Stomp also works in form: stun up to 5 enemies for 2 sec without leaving Bear Form.", fr = "Dans Forever, Choc martial fonctionne aussi en forme : étourdissez jusqu’à 5 ennemis 2 s sans quitter la forme d’ours.", es = "En Forever Pisotón de guerra también funciona en forma: aturde hasta 5 enemigos 2 s sin salir de la forma de oso.", pt = "No Forever Pisada de Guerra funciona também na forma: atordoe até 5 inimigos por 2 s sem sair da forma de urso.", ru = "В Forever «Громовая поступь» работает и в облике: оглушите до 5 врагов на 2 сек., не выходя из облика медведя." },
      races = { "TAUREN" }
    },
    {
      level = 12,
      text = { de = "Neu ist Wiederbelebung: holt einen toten Spieler außerhalb des Kampfes zurück. Wutanfall gibt sofort 10 Wut und weitere 20 über 10 Sek., senkt aber deine Rüstung.", en = "New is Revive: brings a dead player back out of combat. Enrage gives 10 Rage at once and another 20 over 10 sec, but lowers your armor.", fr = "Nouveau : Ressusciter ramène un joueur mort hors combat. Enrager donne 10 de rage aussitôt et 20 de plus en 10 s, mais réduit votre armure.", es = "Nuevo: Revivir revive a un jugador muerto fuera de combate. Enfurecer da 10 de ira al instante y otros 20 en 10 s, pero reduce tu armadura.", pt = "Novidade: Reviver traz um jogador morto de volta fora de combate. Enfurecer dá 10 de fúria na hora e mais 20 em 10 s, mas reduz sua armadura.", ru = "Новое: «Оживление» воскрешает погибшего игрока вне боя. «Исступление» сразу дает 10 ярости и еще 20 за 10 сек., но снижает броню." }
    },
    {
      level = 16,
      text = { de = "Bei der Wassergestalt-Quest lohnt der Götze als Belohnung: -40 Mana für jede Gestaltwandlung. Er belegt den Reliktplatz.", en = "For the Aquatic Form quest the idol is the reward to take: -40 Mana for every shapeshift. It goes in the relic slot.", fr = "Pour la quête de la forme aquatique, prenez l’idole : -40 de mana à chaque changement de forme. Elle se place dans l’emplacement de relique.", es = "En la misión de la forma acuática conviene el ídolo: -40 de maná en cada cambio de forma. Va en la ranura de reliquia.", pt = "Na missão da forma aquática vale a pena o ídolo: -40 de mana a cada transformação. Ele vai no espaço de relíquia.", ru = "В задании на водный облик берите идол: -40 маны за каждую смену облика. Он занимает ячейку реликвии." }
    },
    {
      level = 18,
      text = { de = "Feenfeuer kostet in Bären- und Katzengestalt nichts (6 Sek. Abklingzeit). Locke damit aus der Ferne an, ohne die Gestalt zu verlassen.", en = "Faerie Fire costs nothing in Bear and Cat Form (6 sec cooldown). Pull with it from range without leaving your form.", fr = "Lucioles ne coûte rien en forme d’ours et de félin (recharge de 6 s). Attirez ainsi à distance sans quitter la forme.", es = "Fuego feérico no cuesta nada en forma de oso y felina (6 s de reutilización). Atrae con él a distancia sin salir de la forma.", pt = "Fogo Feérico não custa nada nas formas de urso e de felino (6 s de recarga). Puxe com ele à distância sem sair da forma.", ru = "«Волшебный огонь» в облике медведя и кошки ничего не стоит (восстановление 6 сек.). Начинайте им бой издалека, не выходя из облика." }
    },
    {
      level = 20,
      text = { de = "Ab 20 ist Omen der Klarsicht für jeden Druiden aktiv: Zauber und Angriffe machen die nächste Fähigkeit manchmal kostenlos (Zorn verbraucht das nicht).", en = "From 20 Omen of Clarity is active for every druid: spells and attacks sometimes make the next ability free (Wrath does not use it up).", fr = "Dès 20, Augure de clarté est actif pour tous les druides : sorts et attaques rendent parfois la technique suivante gratuite (Colère ne le consomme pas).", es = "Desde el 20 Augurio de claridad está activo para todos los druidas: hechizos y ataques a veces dejan gratis la siguiente facultad (Cólera no lo consume).", pt = "A partir do 20 Presságio de Clareza fica ativo para todo druida: feitiços e ataques às vezes deixam a próxima habilidade grátis (Ira não o consome).", ru = "С 20-го «Знамение ясности» есть у каждого друида: заклинания и атаки иногда делают следующий прием бесплатным («Гнев» его не расходует)." }
    },
    {
      level = 24,
      text = { de = "Krallenhieb und Zerfetzen lohnen nur, wenn das Ziel lange genug lebt; gegen schwache Gegner direkt Wilder Biss.", en = "Rake and Rip only pay off if the target lives long enough; against weak enemies use Ferocious Bite right away.", fr = "Griffure et Déchirure ne valent que si la cible vit assez longtemps ; contre les ennemis faibles, Morsure féroce directement.", es = "Arañazo y Destripar solo compensan si el objetivo vive lo suficiente; contra enemigos débiles, Mordedura feroz directamente.", pt = "Estraçalhar e Rasgar só compensam se o alvo viver o bastante; contra inimigos fracos, use Mordida Feroz direto.", ru = "«Глубокая рана» и «Разорвать» окупаются, только если цель проживет достаточно; против слабых врагов сразу «Свирепый укус»." }
    },
    {
      level = 26,
      text = { de = "Aufschlitzen erzeugt viel Bedrohung: Bau in der Bärengestalt 5 Stapel auf, wenn du in Dungeons tankst. Spurt beschleunigt dich, ohne Schleichen zu brechen.", en = "Lacerate creates a lot of threat: build 5 stacks in Bear Form when you tank dungeons. Dash speeds you up without breaking Prowl.", fr = "Lacérer génère beaucoup de menace : montez 5 cumuls en forme d’ours quand vous tankez en donjon. Célérité vous accélère sans rompre Rôder.", es = "Lacerar genera mucha amenaza: acumula 5 en forma de oso cuando tanquees mazmorras. Diligencia te acelera sin romper Acechar.", pt = "Lacerar gera muita ameaça: acumule 5 na forma de urso ao tanquear masmorras. Arremetida acelera você sem quebrar Espreitar.", ru = "«Растерзать» создает много угрозы: в облике медведя набирайте 5 эффектов, когда танкуете в подземельях. «Порыв» ускоряет, не прерывая «Крадущийся зверь»." }
    },
    {
      level = 30,
      text = { de = "Reisegestalt macht dich im Freien 40 % schneller. Rudelführer gibt deiner Gruppe +3 % kritische Trefferchance, solange du in Katzen- oder Bärengestalt bist.", en = "Travel Form makes you 40% faster outdoors. Leader of the Pack gives your party +3% critical strike chance while you are in Cat or Bear Form.", fr = "Forme de voyage vous rend 40 % plus rapide en extérieur. Chef de la meute donne +3 % de chances de critique à votre groupe tant que vous êtes en félin ou en ours.", es = "Forma de viaje te hace un 40 % más rápido al aire libre. Líder de la manada da a tu grupo +3 % de prob. de crítico mientras estés en forma felina o de oso.", pt = "Forma de Viagem deixa você 40% mais rápido ao ar livre. Líder do Bando dá ao seu grupo +3% de chance de crítico enquanto você estiver em forma de felino ou urso.", ru = "«Походный облик» ускоряет вас на 40% на открытой местности. «Вожак стаи» дает группе +3% к шансу крита, пока вы в облике кошки или медведя." }
    },
    {
      level = 32,
      text = { de = "Eröffne aus Schleichen von hinten mit Verheeren. Bereitschaft: Bei voller Energie außerhalb des Kampfes kostet die nächste Fähigkeit 10 Energie weniger.", en = "Open from Prowl behind the target with Ravage. Poised: at full Energy out of combat your next ability costs 10 Energy less.", fr = "Ouvrez depuis Rôder dans le dos avec Ravage. En garde : à énergie pleine hors combat, votre prochaine technique coûte 10 d’énergie de moins.", es = "Abre desde Acechar por la espalda con Devastar. Disposición: con la energía llena fuera de combate, tu siguiente facultad cuesta 10 de energía menos.", pt = "Abra a partir de Espreitar pelas costas com Assolar. Presteza: com energia cheia fora de combate, sua próxima habilidade custa 10 de energia a menos.", ru = "Начинайте из «Крадущийся зверь» со спины «Накинуться». «Собранность»: при полной энергии вне боя следующий прием стоит на 10 энергии меньше." }
    },
    {
      level = 32,
      text = { de = "Schattenmimik gibt dir seit einem Hotfix keinen Zugriff mehr auf Verheeren und Anspringen; dafür brauchst du Schleichen.", en = "Since a hotfix Shadowmeld no longer gives you access to Ravage and Pounce; you need Prowl for them.", fr = "Depuis un correctif, Camouflage dans l'ombre ne donne plus accès à Ravage et Traquenard ; il vous faut Rôder.", es = "Desde una corrección, Fusión de las Sombras ya no da acceso a Devastar y Lanzarse; necesitas Acechar.", pt = "Desde uma correção, Fusão Sombria não dá mais acesso a Assolar e Pulo do Gato; você precisa de Espreitar.", ru = "После исправления «Слиться с тенью» больше не дает доступа к «Накинуться» и «Наскок»; для них нужен «Крадущийся зверь»." },
      races = { "NIGHTELF" }
    },
    {
      level = 36,
      text = { de = "Rasende Regeneration wandelt Wut in Gesundheit um und kann mit genug Wut bis zu 100 % heilen. Dein Notknopf in der Bärengestalt.", en = "Frenzied Regeneration turns Rage into Health and can heal up to 100% with enough Rage. Your emergency button in Bear Form.", fr = "Régénération frénétique convertit la rage en vie et peut soigner jusqu’à 100 % avec assez de rage. Votre bouton d’urgence en forme d’ours.", es = "Regeneración frenética convierte la ira en salud y puede sanar hasta el 100 % con ira suficiente. Tu botón de emergencia en forma de oso.", pt = "Regeneração Frenética converte fúria em vida e pode curar até 100% com fúria suficiente. Seu botão de emergência na forma de urso.", ru = "«Неистовое восстановление» превращает ярость в здоровье и при достатке ярости лечит до 100%. Ваша экстренная кнопка в облике медведя." }
    },
    {
      level = 40,
      text = { de = "Machtverschiebung ab jetzt unter 50 Energie, aber nicht übertreiben: Sie kostet Mana, das dir sonst zum Heilen fehlt. Lern auch Terrorbärengestalt und Anregen.", en = "Use Shifting Power from now on below 50 Energy, but do not overdo it: it costs Mana you may need for healing. Also learn Dire Bear Form and Innervate.", fr = "Utilisez désormais Puissance fluctuante sous 50 d’énergie, sans en abuser : il coûte du mana qui pourrait vous manquer pour vous soigner. Apprenez aussi Forme d’ours redoutable et Innervation.", es = "Usa desde ahora Poder cambiante por debajo de 50 de energía, sin abusar: cuesta maná que puede faltarte para sanarte. Aprende también Forma de oso nefasto e Enervar.", pt = "Use a partir de agora Poder Cambiante abaixo de 50 de energia, sem exagerar: custa mana que pode faltar para se curar. Aprenda também Forma de Urso Hediondo e Avivar.", ru = "Теперь используйте «Переходящая сила» при энергии ниже 50, но без перебора: она стоит маны, которой может не хватить на лечение. Изучите также «Облик лютого медведя» и «Озарение»." }
    },
    {
      level = 41,
      text = { de = "Urtümlicher Biss ist ab jetzt dein wichtigster Bärenangriff: benutze ihn, sobald er bereit ist.", en = "Primal Bite is now your most important bear attack: use it whenever it is ready.", fr = "Morsure primordiale est désormais votre attaque d’ours la plus importante : utilisez-la dès qu’elle est prête.", es = "Mordisco primigenio es ahora tu ataque de oso más importante: úsalo en cuanto esté listo.", pt = "Mordida Primeva agora é seu ataque de urso mais importante: use assim que estiver pronto.", ru = "«Неудержимый укус» теперь ваша главная атака медведя: используйте ее по готовности." }
    },
    {
      level = 44,
      text = { de = "Baumrinde geht in Forever auch in Gestalt: -20 % körperlicher Schaden für 15 Sek. Beim Questen ruhig oft einsetzen.", en = "In Forever Barkskin also works in form: -20% physical damage for 15 sec. Use it often while questing.", fr = "Dans Forever, Ecorce fonctionne aussi en forme : -20 % de dégâts physiques pendant 15 s. Utilisez-la souvent en quêtant.", es = "En Forever Pielcorteza también funciona en forma: -20 % de daño físico durante 15 s. Úsala a menudo al hacer misiones.", pt = "No Forever Pele de Árvore funciona também na forma: -20% de dano físico por 15 s. Use com frequência ao fazer missões.", ru = "В Forever «Дубовая кожа» работает и в облике: -20% физического урона на 15 сек. При выполнении заданий используйте почаще." }
    },
    {
      level = 50,
      text = { de = "Gabe der Wildnis gibt deiner ganzen Gruppe oder dem Schlachtzug auf einmal das Mal der Wildnis.", en = "Gift of the Wild gives your whole party or raid the Mark of the Wild at once.", fr = "Don du fauve donne d’un coup la Marque du fauve à tout votre groupe ou raid.", es = "Regalo de lo salvaje da a la vez la Marca de lo salvaje a todo tu grupo o banda.", pt = "Dádiva do Indomado dá a Marca do Indomado de uma vez a todo o seu grupo ou raide.", ru = "«Дар леса» сразу дает знак дикой природы всей группе или рейду." }
    },
    {
      level = 58,
      text = { de = "Vorbereitung auf 60: Tränke und andere Verbrauchsgüter wirken in Gestalt. Sammle Trefferchance bis 9 %, als Bär Verteidigung bis 440.", en = "Preparing for 60: potions and other consumables work in form. Collect hit chance up to 9%, as a bear Defense up to 440.", fr = "Préparation au 60 : les potions et autres consommables marchent en forme. Visez 9 % de toucher, en ours 440 de défense.", es = "Preparación para el 60: las pociones y demás consumibles funcionan en forma. Reúne golpe hasta el 9 %; como oso, defensa hasta 440.", pt = "Preparação para o 60: poções e outros consumíveis funcionam na forma. Junte acerto até 9%; como urso, defesa até 440.", ru = "Подготовка к 60-му: зелья и другие расходуемые предметы работают в облике. Набирайте меткость до 9%, медведем — защиту до 440." }
    },
    {
      level = 60,
      text = { de = "Auf 60 die Schlachtzug-Talente wählen (siehe „Endgame“) und die zweite Talentverteilung für Katze und Bär oder Heilung nutzen.", en = "At 60 pick the raid talents (see “Endgame”) and use the second spec for cat and bear or for healing.", fr = "Au niveau 60, choisissez les talents de raid (voir « Endgame ») et utilisez la seconde spécialisation pour le félin et l’ours ou pour soigner.", es = "En el 60 elige los talentos de banda (ver «Endgame») y usa la segunda especialización para felino y oso o para sanar.", pt = "No 60 escolha os talentos de raide (veja “Endgame”) e use a segunda especialização para felino e urso ou para curar.", ru = "На 60-м выберите рейдовые таланты (см. «Endgame») и используйте вторую специализацию для кошки и медведя или для лечения." }
    }
  },
  notes = {
    {
      title = { de = "Was in Forever anders ist", en = "What is different in Forever", fr = "Ce qui change dans Forever", es = "Qué cambia en Forever", pt = "O que muda no Forever", ru = "Что изменилось в Forever" },
      text = { de = "In Gestalten zählt die DPS deiner Waffe (Angriffstempo 1,0 Sek. als Katze, 2,5 Sek. als Bär), Waffenverzauberungen wirken, die meisten Tränke gehen ohne Gestaltwechsel, Volksfähigkeiten auch. Katzengestalt gibt es per Klassenquest, Griff der Natur und Omen der Klarsicht hat jeder Druide, Feenfeuer geht kostenlos in Gestalt. Neu sind Wiederbelebung, Aufschlitzen, Urtümlicher Biss, Machtverschiebung und Bereitschaft; Wilde Attacke hat eine Katzenversion. Stangenwaffen ab 20, zweite Talentverteilung ab 40.", en = "In forms your weapon’s DPS counts (attack speed 1.0 sec as a cat, 2.5 sec as a bear), weapon enchants work, most potions no longer need a shift out, and racials work too. Cat Form comes from a class quest, every druid has Nature's Grasp and Omen of Clarity, and Faerie Fire is free in form. New are Revive, Lacerate, Primal Bite, Shifting Power and Poised; Feral Charge has a cat version. Polearms from 20, second spec from 40.", fr = "En forme, le DPS de votre arme compte (vitesse d’attaque 1,0 s en félin, 2,5 s en ours), les enchantements d’arme fonctionnent, la plupart des potions ne demandent plus de quitter la forme, les techniques raciales non plus. Forme de félin s’obtient par une quête de classe, tous les druides ont Emprise de la nature et Augure de clarté, Lucioles est gratuit en forme. Nouveaux : Ressusciter, Lacérer, Morsure primordiale, Puissance fluctuante et En garde ; Charge farouche a une version félin. Armes d’hast dès 20, seconde spécialisation dès 40.", es = "En las formas cuenta el DPS de tu arma (velocidad de ataque de 1,0 s como felino y 2,5 s como oso), los encantamientos de arma funcionan, la mayoría de pociones ya no exigen salir de la forma y las facultades raciales tampoco. Forma felina se obtiene con una misión de clase, todos los druidas tienen Gracia de la naturaleza y Augurio de claridad, y Fuego feérico es gratis en forma. Nuevos: Revivir, Lacerar, Mordisco primigenio, Poder cambiante y Disposición; Carga feral tiene versión felina. Armas de asta desde el 20, segunda especialización desde el 40.", pt = "Nas formas conta o DPS da sua arma (velocidade de ataque de 1,0 s como felino e 2,5 s como urso), encantamentos de arma funcionam, a maioria das poções não exige mais sair da forma, e as habilidades raciais também. Forma de Felino vem de uma missão de classe, todo druida tem Enredamento e Presságio de Clareza, e Fogo Feérico é grátis na forma. Novos: Reviver, Lacerar, Mordida Primeva, Poder Cambiante e Presteza; Investida Feral tem versão de felino. Armas de haste a partir do 20, segunda especialização a partir do 40.", ru = "В обликах учитывается DPS оружия (скорость атаки 1,0 сек. у кошки, 2,5 сек. у медведя), чары на оружие работают, большинство зелий и расовые способности доступны без выхода из облика. «Облик кошки» дает классовое задание, «Природный захват» и «Знамение ясности» есть у каждого друида, «Волшебный огонь» в облике бесплатен. Новые: «Оживление», «Растерзать», «Неудержимый укус», «Переходящая сила» и «Собранность»; у «Звериный рывок» есть версия для кошки. Древковое оружие с 20-го, вторая специализация с 40-го." }
    },
    {
      title = { de = "Talentpfad und Alternative", en = "Talent path and alternative", fr = "Voie de talents et variante", es = "Ruta de talentos y alternativa", pt = "Rota de talentos e alternativa", ru = "Путь талантов и вариант" },
      text = { de = "Bis 41 gehen alle Punkte in Wilder Kampf: Wilde Attacke auf 20, Rudelführer auf 30, Machtverschiebung auf 40, Urtümlicher Biss auf 41. Danach Herz der Wildnis, Genesis, Reichweite der Natur und Erhabenheit der Natur, zuletzt Ingrimm; am Ende 9/37/5. Ein zweiter Guide wählt dieselben Talente außerhalb von Wilder Kampf. Willst du in Dungeons tanken, tausche Ingrimm gegen Dickes Fell und Schreddernde Angriffe.", en = "Until 41 every point goes into Feral: Feral Charge at 20, Leader of the Pack at 30, Shifting Power at 40, Primal Bite at 41. Then Heart of the Wild, Genesis, Nature's Reach and Nature's Majesty, and Furor last; it ends at 9/37/5. A second guide picks the same talents outside Feral. If you want to tank dungeons, swap Furor for Thick Hide and Shredding Attacks.", fr = "Jusqu’à 41, tous les points vont en farouche : Charge farouche à 20, Chef de la meute à 30, Puissance fluctuante à 40, Morsure primordiale à 41. Ensuite Cœur de fauve, Genèse, Allonge de la Nature et Majesté de la nature, et Fureur en dernier ; fin à 9/37/5. Un second guide choisit les mêmes talents hors farouche. Pour tanker en donjon, remplacez Fureur par Peau épaisse et Attaques lacérantes.", es = "Hasta el 41 todos los puntos van a Combate feral: Carga feral en el 20, Líder de la manada en el 30, Poder cambiante en el 40, Mordisco primigenio en el 41. Después Corazón de lo Salvaje, Génesis, Alcance de la naturaleza y Majestuosidad de la naturaleza, y Furor al final; termina en 9/37/5. Otra guía elige los mismos talentos fuera de Combate feral. Si quieres tanquear mazmorras, cambia Furor por Pellejo grueso y Ataques trituradores.", pt = "Até o 41 todos os pontos vão para Combate Feral: Investida Feral no 20, Líder do Bando no 30, Poder Cambiante no 40, Mordida Primeva no 41. Depois Coração das Selvas, Gênese, Alcance da Natureza e Majestade da Natureza, e Furor por último; termina em 9/37/5. Outro guia escolhe os mesmos talentos fora do Combate Feral. Se quiser tanquear masmorras, troque Furor por Pelego Grosso e Ataques Retalhadores.", ru = "До 41-го все очки идут в «Силу зверя»: «Звериный рывок» на 20-м, «Вожак стаи» на 30-м, «Переходящая сила» на 40-м, «Неудержимый укус» на 41-м. Затем «Сердце дикой природы», «Сотворение», «Предел сил Природы» и «Величие природы», последним «Гнев»; итог 9/37/5. Второй гайд берет те же таланты вне «Силы зверя». Если хотите танковать в подземельях, замените «Гнев» на «Плотная шкура» и «Растерзать противника»." }
    },
    {
      title = { de = "Gestalten, Mana und Heilen", en = "Forms, Mana and healing", fr = "Formes, mana et soins", es = "Formas, maná y sanación", pt = "Formas, mana e cura", ru = "Облики, мана и лечение" },
      text = { de = "Katze für einzelne Gegner, Bär für Gruppen und gefährliche Kämpfe. Heilzauber gehen nicht in Gestalt: zwischen den Kämpfen verlassen, mit Verjüngung, Nachwachsen oder Heilende Berührung heilen und Mana sammeln. Machtverschiebung und jeder Gestaltwechsel kosten Mana; der Götze aus der Wassergestalt-Quest und Ingrimm machen das billiger.", en = "Cat for single enemies, bear for groups and dangerous fights. Healing spells do not work in form: leave it between fights, heal with Rejuvenation, Regrowth or Healing Touch and recover Mana. Shifting Power and every shapeshift cost Mana; the idol from the Aquatic Form quest and Furor make that cheaper.", fr = "Félin contre un ennemi seul, ours contre les groupes et les combats dangereux. Les sorts de soins ne marchent pas en forme : quittez-la entre les combats, soignez-vous avec Récupération, Rétablissement ou Toucher guérisseur et récupérez du mana. Puissance fluctuante et chaque changement de forme coûtent du mana ; l’idole de la quête de la forme aquatique et Fureur réduisent ce coût.", es = "Felino para enemigos solos, oso para grupos y peleas peligrosas. Los hechizos de sanación no funcionan en forma: sal de ella entre combates, sánate con Rejuvenecimiento, Recrecimiento o Toque curativo y recupera maná. Poder cambiante y cada cambio de forma cuestan maná; el ídolo de la misión de la forma acuática y Furor lo abaratan.", pt = "Felino para inimigos sozinhos, urso para grupos e lutas perigosas. Feitiços de cura não funcionam na forma: saia dela entre os combates, cure-se com Rejuvenescer, Recrescimento ou Toque de Cura e recupere mana. Poder Cambiante e cada troca de forma custam mana; o ídolo da missão da forma aquática e Furor deixam isso mais barato.", ru = "Кошка — против одиночных врагов, медведь — против групп и в опасных боях. Исцеляющие заклинания в облике не работают: между боями выходите из него, лечитесь «Омоложение», «Восстановление» или «Целительное прикосновение» и восстанавливайте ману. «Переходящая сила» и каждая смена облика стоят маны; идол из задания на водный облик и «Гнев» делают это дешевле." }
    },
    {
      title = { de = "Volk: Nachtelf", en = "Race: Night Elf", fr = "Race : Elfe de la nuit", es = "Raza: Elfo de la noche", pt = "Raça: Elfo Noturno", ru = "Раса: Ночной эльф" },
      text = { de = "Elunes Licht gibt 15 Sek. lang +10 % kritische Trefferchance für Zauber und Angriffe (3 Min.). Schnelligkeit: +1 % Ausweichen, +2 % Tempo, und als Druide wirst du in Schleichen schwerer entdeckt. Schattenmimik (im Kampf 2 Min. Abklingzeit) und Irrwischgeist kommen dazu. Zwei Guides nennen Nachtelfen die beste Allianz-Wahl.", en = "Elune's Light gives +10% critical strike chance for spells and attacks for 15 sec (3 min). Quickness: +1% Dodge, +2% speed, and as a druid you are harder to detect in Prowl. Plus Shadowmeld (2 min cooldown in combat) and Wisp Spirit. Two guides call Night Elves the best Alliance choice.", fr = "Lumière d’Élune donne +10 % de chances de critique aux sorts et attaques pendant 15 s (3 min). Rapidité : +1 % d’esquive, +2 % de vitesse et, en druide, vous êtes plus difficile à repérer en Rôder. S’y ajoutent Camouflage dans l'ombre (2 min de recharge en combat) et Esprit feu follet. Deux guides font des Elfes de la nuit le meilleur choix de l’Alliance.", es = "Luz de Elune da +10 % de prob. de crítico a hechizos y ataques durante 15 s (3 min). Prontitud: +1 % de esquiva, +2 % de velocidad y, como druida, cuesta más detectarte en Acechar. Además Fusión de las Sombras (2 min de reutilización en combate) y Espíritu de fuego fatuo. Dos guías consideran a los elfos de la noche la mejor opción de la Alianza.", pt = "Luz de Eluna dá +10% de chance de crítico a feitiços e ataques por 15 s (3 min). Rapidez: +1% de esquiva, +2% de velocidade e, como druida, você é mais difícil de detectar em Espreitar. Além disso, Fusão Sombria (2 min de recarga em combate) e Espírito de Fogo-fátuo. Dois guias consideram os elfos noturnos a melhor escolha da Aliança.", ru = "«Свет Элуны» на 15 сек. дает +10% к шансу крита заклинаниями и атаками (3 мин.). «Расторопность»: +1% к уклонению, +2% к скорости, а друида в «Крадущийся зверь» труднее заметить. Плюс «Слиться с тенью» (в бою восстановление 2 мин.) и «Дух огонька». Два гайда называют ночных эльфов лучшим выбором Альянса." },
      races = { "NIGHTELF" }
    },
    {
      title = { de = "Volk: Tauren", en = "Race: Tauren", fr = "Race : Tauren", es = "Raza: Tauren", pt = "Raça: Tauren", ru = "Раса: Таурен" },
      text = { de = "Kriegsdonner betäubt bis zu 5 Gegner 2 Sek. lang (1,5 Min.) und geht auch in Gestalt. Durchhaltevermögen gibt +5 % Gesundheit, gut zum Tanken. Grüner Daumen lässt neben einem Kraut ein zweites wachsen, das du auch ohne Kräuterkunde pflücken kannst; Ebenenlaufen macht dich beim Laufen nach und nach schneller (bis +60 %, nicht beritten). Zwei Guides nennen Tauren die beste Horde-Wahl, vor allem als Bär.", en = "War Stomp stuns up to 5 enemies for 2 sec (1.5 min) and works in form too. Endurance gives +5% Health, good for tanking. Cultivation grows a second herb next to one that you can pick even without Herbalism; Plainsrunning makes you gradually faster while running (up to +60%, not mounted). Two guides call Tauren the best Horde choice, especially as a bear.", fr = "Choc martial étourdit jusqu’à 5 ennemis pendant 2 s (1 min 30) et fonctionne aussi en forme. Endurance donne +5 % de vie, utile pour tanker. Culture fait pousser une seconde herbe que vous pouvez cueillir même sans Herboristerie ; Course dans les plaines vous accélère peu à peu en courant (jusqu’à +60 %, pas sur une monture). Deux guides font des Taurens le meilleur choix de la Horde, surtout en ours.", es = "Pisotón de guerra aturde hasta 5 enemigos durante 2 s (1,5 min) y funciona también en forma. Aguante da +5 % de salud, útil para tanquear. Cultivo hace crecer una segunda hierba que puedes recoger incluso sin Herboristería; Correr planicies te acelera poco a poco al correr (hasta +60 %, no en montura). Dos guías consideran a los tauren la mejor opción de la Horda, sobre todo como oso.", pt = "Pisada de Guerra atordoa até 5 inimigos por 2 s (1,5 min) e funciona também na forma. Resistência dá +5% de vida, bom para tanquear. Cultivo faz crescer uma segunda erva que você colhe mesmo sem Herborismo; Vencer Planícies acelera você aos poucos ao correr (até +60%, não montado). Dois guias consideram os taurens a melhor escolha da Horda, sobretudo como urso.", ru = "«Громовая поступь» оглушает до 5 врагов на 2 сек. (1,5 мин.) и работает в облике. «Закалка» дает +5% к здоровью — полезно для танка. «Проращивание» выращивает рядом вторую траву, которую можно собрать и без травничества; «Бег по равнинам» постепенно ускоряет на бегу (до +60%, не верхом). Два гайда называют тауренов лучшим выбором Орды, особенно для медведя." },
      races = { "TAUREN" }
    },
    {
      title = { de = "Volk: Himmelsgeborener der Windformer", en = "Race: Windshaper Skyborne", fr = "Race : Éolide sculpte-vents", es = "Raza: Cielonato Formavientos", pt = "Raça: Celonato Moldavento", ru = "Раса: Небеснорожденный из Ваятелей ветра" },
      text = { de = "Himmelsgeborene spielen als einziges Druidenvolk auf beiden Seiten und haben eigene Gestaltmodelle und eigene Quests für Bär und Katze. Windgesegnet gibt dauerhaft +2 % Tempo, Elementareinblick +5 % Schaden gegen Elementare, Luftwandeln lässt dich gleiten. Allianz: Leylinie lesen steigert 15 Sek. lang Gesundheits- und Manaregeneration um 50 % (nicht während Anregen); Horde: Himmelssicht +15 % Tempo für 15 Sek. (2 Min.). Ein Guide empfiehlt sie für Katze und Gleichgewicht.", en = "Skyborne are the only druid race on both sides and have their own form models and their own quests for bear and cat. Wind Blessed gives a permanent +2% Haste, Elemental Insight +5% damage against elementals, Walk on Air lets you glide. Alliance: Read Leyline raises Health and Mana regeneration by 50% for 15 sec (not during Innervate); Horde: Skysight +15% speed for 15 sec (2 min). One guide recommends them for cat and Balance.", fr = "Les Éolides sont la seule race de druide des deux côtés et ont leurs propres modèles de forme et leurs propres quêtes pour l’ours et le félin. Bénédiction du vent donne +2 % de hâte en permanence, Connaissance élémentaire +5 % de dégâts contre les élémentaires, Marche sur l’air vous fait planer. Alliance : Lecture des lignes telluriques augmente de 50 % la régénération de vie et de mana pendant 15 s (pas pendant Innervation) ; Horde : Vue céleste +15 % de vitesse pendant 15 s (2 min). Un guide les recommande pour le félin et l’Équilibre.", es = "Los Cielonatos son la única raza de druida en ambos bandos y tienen modelos de forma y misiones propias para oso y felino. Bendición del viento da +2 % de celeridad permanente, Perspicacia elemental +5 % de daño contra elementales y Caminar sobre el aire te deja planear. Alianza: Leer línea Ley sube un 50 % la regeneración de salud y maná durante 15 s (no durante Enervar); Horda: Visión cielonata +15 % de velocidad durante 15 s (2 min). Una guía los recomienda para felino y Equilibrio.", pt = "Os Celonatos são a única raça de druida nos dois lados e têm modelos de forma e missões próprias para urso e felino. Benção do Vento dá +2% de Aceleração permanente, Percepção Elemental +5% de dano contra elementais e Andar no Ar deixa você planar. Aliança: Ler Meridiano aumenta em 50% a regeneração de vida e mana por 15 s (não durante Avivar); Horda: Visão do Céu +15% de velocidade por 15 s (2 min). Um guia os recomenda para felino e Equilíbrio.", ru = "Небеснорожденные — единственная раса друидов на обеих сторонах, у них свои модели обликов и свои задания на медведя и кошку. «Благословение ветра» навсегда дает +2% к скорости, «Знание элементалей» +5% урона по элементалям, «Левитация» позволяет планировать. Альянс: «Чтение силовой линии» на 15 сек. повышает восполнение здоровья и маны на 50% (не во время «Озарение»); Орда: «Небесный взор» +15% к скорости на 15 сек. (2 мин.). Один гайд советует их для кошки и баланса." },
      races = { "SKYBORNE" }
    },
    {
      title = { de = "Endgame: Schlachtzüge in Forever", en = "Endgame: raids in Forever", fr = "Endgame : raids dans Forever", es = "Endgame: bandas en Forever", pt = "Endgame: raides no Forever", ru = "Endgame: рейды в Forever" },
      text = { de = "Ab 9. Dezember öffnen drei Schlachtzüge der Stufe 60 mit wöchentlicher Sperre: „Barrow Deeps“ (10 Spieler, 8 Bosse) im Hyjal, „Hyjal Summit“ (20 Spieler, 13 Bosse) und Onyxias Hort (40 Spieler) in den Marschen von Dustwallow; die beiden neuen Namen stehen noch nicht im Client (zu prüfen). Für Onyxia braucht jedes Mitglied Drachenfeueramulett im Inventar. Geschmolzener Kern ist zum Start nicht dabei.", en = "From 9 December three level 60 raids open with a weekly lockout: “Barrow Deeps” (10 players, 8 bosses) inside Mount Hyjal, “Hyjal Summit” (20 players, 13 bosses) and Onyxia's Lair (40 players) in Dustwallow Marsh; the two new names are not in the client yet (to verify). For Onyxia every member needs Drakefire Amulet in their bags. Molten Core is not part of the start.", fr = "Dès le 9 décembre, trois raids de niveau 60 ouvrent avec un verrouillage hebdomadaire : « Barrow Deeps » (10 joueurs, 8 boss) dans Mont Hyjal, « Hyjal Summit » (20 joueurs, 13 boss) et Repaire d'Onyxia (40 joueurs) dans Marécage d'Âprefange ; les deux nouveaux noms ne figurent pas encore dans le client (à vérifier). Pour Onyxia, chaque membre doit avoir Amulette drakefeu dans ses sacs. Cœur du Magma ne fait pas partie du lancement.", es = "Desde el 9 de diciembre abren tres bandas de nivel 60 con bloqueo semanal: «Barrow Deeps» (10 jugadores, 8 jefes) en el Monte Hyjal, «Hyjal Summit» (20 jugadores, 13 jefes) y Guarida de Onyxia (40 jugadores) en Marjal Revolcafango; los dos nombres nuevos aún no están en el cliente (por comprobar). Para Onyxia cada miembro necesita Amuleto Pirodraco en las bolsas. Núcleo de Magma no forma parte del inicio.", pt = "A partir de 9 de dezembro abrem três raides de nível 60 com bloqueio semanal: “Barrow Deeps” (10 jogadores, 8 chefes) no Monte Hyjal, “Hyjal Summit” (20 jogadores, 13 chefes) e Covil de Onyxia (40 jogadores) em Pântano Vadeoso; os dois nomes novos ainda não estão no cliente (a verificar). Para Onyxia cada membro precisa de Amuleto da Chama Dracônica nas bolsas. Núcleo Derretido não faz parte do início.", ru = "С 9 декабря открываются три рейда 60-го уровня с еженедельным сохранением: «Barrow Deeps» (10 игроков, 8 боссов) в «Гора Хиджал», «Hyjal Summit» (20 игроков, 13 боссов) и «Логово Ониксии» (40 игроков) в «Пылевые топи»; двух новых названий пока нет в клиенте (требует проверки). Для Ониксии каждому участнику нужен «Амулет Пламени дракона» в сумке. «Огненные Недра» на старте нет." }
    },
    {
      title = { de = "Endgame: Aufgabe des Druiden in Wilder Kampf", en = "Endgame: the Feral druid’s job", fr = "Endgame : rôle du druide farouche", es = "Endgame: tarea del druida feral", pt = "Endgame: papel do druida feral", ru = "Endgame: задача друида «Силы зверя»" },
      text = { de = "Im Schlachtzug machst du als Katze Nahkampfschaden oder tankst als Bär, oft als zweiter Tank. Du bringst Mal der Wildnis bzw. Gabe der Wildnis, Dornen, Feenfeuer, Demoralisierendes Gebrüll und Rudelführer (+3 % kritische Trefferchance, nur von Wilder Kampf, nicht mit Moonkingestalt). Dazu Wiedergeburt, Anregen und Fluch aufheben.", en = "In raids you deal melee damage as a cat or tank as a bear, often as the second tank. You bring Mark of the Wild or Gift of the Wild, Thorns, Faerie Fire, Demoralizing Roar and Leader of the Pack (+3% critical strike chance, only from Feral, not together with Moonkin Form). Plus Rebirth, Innervate and Remove Curse.", fr = "En raid, vous infligez des dégâts de mêlée en félin ou tankez en ours, souvent comme second tank. Vous apportez Marque du fauve ou Don du fauve, Epines, Lucioles, Rugissement démoralisant et Chef de la meute (+3 % de critique, seulement en farouche, pas avec Forme de sélénien). Plus Renaissance, Innervation et Délivrance de la malédiction.", es = "En banda haces daño cuerpo a cuerpo como felino o tanqueas como oso, a menudo como segundo tanque. Aportas Marca de lo salvaje o Regalo de lo salvaje, Espinas, Fuego feérico, Clamor desmoralizador y Líder de la manada (+3 % de crítico, solo del feral, no junto con Forma de lechúcico lunar). Además Renacer, Enervar y Deshacer maldición.", pt = "Em raides você causa dano corpo a corpo como felino ou tanqueia como urso, muitas vezes como segundo tanque. Você traz Marca do Indomado ou Dádiva do Indomado, Espinhos, Fogo Feérico, Rugido Desmoralizante e Líder do Bando (+3% de crítico, só do feral, não junto com Forma de Luniscante). Além de Renascimento, Avivar e Remover Maldição.", ru = "В рейде вы наносите урон в ближнем бою кошкой или танкуете медведем, часто вторым танком. Вы даете «Знак дикой природы» или «Дар леса», «Шипы», «Волшебный огонь», «Устрашающий рев» и «Вожак стаи» (+3% к шансу крита, только от «Силы зверя», не вместе с «Облик лунного совуха»). Плюс «Возрождение», «Озарение» и «Снятие проклятья»." }
    },
    {
      title = { de = "Endgame: Talente für Schlachtzüge (9/37/5)", en = "Endgame: raid talents (9/37/5)", fr = "Endgame : talents de raid (9/37/5)", es = "Endgame: talentos de banda (9/37/5)", pt = "Endgame: talentos de raide (9/37/5)", ru = "Endgame: рейдовые таланты (9/37/5)" },
      text = { de = "Ein Guide spielt auf 60 eine Mischverteilung für Katze und Bär: wie dein Levelpfad, aber Schreddernde Angriffe 3 und Dickes Fell 2 statt Ingrimm. Ein zweiter Guide nimmt für reine Katzen Naturalist statt Urtümlicher Biss und Dickes Fell, für reine Bären Ingrimm und Naturalist statt Machtverschiebung und Instinkt der Wildnis.", en = "One guide plays a mixed spec for cat and bear at 60: like your levelling path, but Shredding Attacks 3 and Thick Hide 2 instead of Furor. A second guide takes Naturalist instead of Primal Bite and Thick Hide for pure cats, and Furor and Naturalist instead of Shifting Power and Feral Instinct for pure bears.", fr = "Un guide joue au niveau 60 une répartition mixte félin et ours : comme votre voie de montée, mais Attaques lacérantes 3 et Peau épaisse 2 au lieu de Fureur. Un second guide prend Naturaliste au lieu de Morsure primordiale et Peau épaisse pour un félin pur, et Fureur et Naturaliste au lieu de Puissance fluctuante et Instinct farouche pour un ours pur.", es = "Una guía juega en el 60 un reparto mixto de felino y oso: como tu ruta de subida, pero Ataques trituradores 3 y Pellejo grueso 2 en lugar de Furor. Otra guía toma Naturalista en lugar de Mordisco primigenio y Pellejo grueso para el felino puro, y Furor y Naturalista en lugar de Poder cambiante y Instinto feral para el oso puro.", pt = "Um guia joga no 60 uma distribuição mista de felino e urso: como sua rota de subida, mas Ataques Retalhadores 3 e Pelego Grosso 2 no lugar de Furor. Outro guia usa Naturalista no lugar de Mordida Primeva e Pelego Grosso para felino puro, e Furor e Naturalista no lugar de Poder Cambiante e Instinto Feral para urso puro.", ru = "Один гайд на 60-м играет смешанную сборку для кошки и медведя: как ваш путь прокачки, но «Растерзать противника» 3 и «Плотная шкура» 2 вместо «Гнев». Второй гайд для чистой кошки берет «Натуралист» вместо «Неудержимый укус» и «Плотная шкура», для чистого медведя — «Гнев» и «Натуралист» вместо «Переходящая сила» и «Животный инстинкт»." }
    },
    {
      title = { de = "Endgame: Vorbereitung", en = "Endgame: preparation", fr = "Endgame : préparation", es = "Endgame: preparación", pt = "Endgame: preparação", ru = "Endgame: подготовка" },
      text = { de = "Farme Die Schwarzschlundfeste und Die Terrasse des Formers, die beiden neuen Dungeons für die Höchststufe, dazu Stratholme, Blackrockspitze, Blackrocktiefen und Scholomance. Starte früh die Onyxia-Questreihe (Brennende Steppe für die Allianz, Ödland für die Horde). Halte Tränke und andere Verbrauchsgüter bereit; sie wirken in Gestalt. Feste Bestenlisten für Wilder Kampf gibt es laut Guides noch nicht.", en = "Farm Blackmaw Hold and The Shaper's Terrace, the two new dungeons for the level cap, plus Stratholme, Blackrock Spire, Blackrock Depths and Scholomance. Start the Onyxia quest chain early (Burning Steppes for the Alliance, Badlands for the Horde). Keep potions and other consumables ready; they work in form. According to the guides there are no fixed best-in-slot lists for Feral yet.", fr = "Farmez Repaire des Noiregueules et La terrasse du Façonneur, les deux nouveaux donjons pour le niveau maximum, plus Stratholme, Pic Rochenoire, Profondeurs de Rochenoire et Scholomance. Lancez tôt la suite de quêtes d’Onyxia (Steppes ardentes pour l’Alliance, Terres ingrates (Badlands) pour la Horde). Gardez potions et autres consommables ; ils fonctionnent en forme. Selon les guides, il n’existe pas encore de liste figée du meilleur équipement farouche.", es = "Farmea Bastión Faucenegra y El Bancal del Creador, las dos mazmorras nuevas para el nivel máximo, además de Stratholme, Cumbre de Roca Negra, Profundidades de Roca Negra y Scholomance. Empieza pronto la cadena de Onyxia (Las Estepas Ardientes para la Alianza, Tierras Inhóspitas para la Horda). Ten pociones y demás consumibles; funcionan en forma. Según las guías aún no hay listas fijas del mejor equipo feral.", pt = "Farme Gruta Bocanera e O Terraço do Moldador, as duas masmorras novas para o nível máximo, além de Stratholme, Pico da Rocha Negra, Abismo Rocha Negra e Scolomântia. Comece cedo a série de Onyxia (Estepes Ardentes para a Aliança, Ermos para a Horda). Tenha poções e outros consumíveis; funcionam na forma. Segundo os guias ainda não há listas fixas do melhor equipamento feral.", ru = "Фармите «Крепость Черночревов» и «Терраса Создателя» — два новых подземелья для максимального уровня, а также «Стратхольм», «Вершина Черной горы», «Глубины Черной горы» и «Некроситет». Рано начните цепочку Ониксии («Пылающие степи» для Альянса, «Бесплодные земли» для Орды). Держите зелья и другие расходуемые предметы; они работают в облике. По гайдам твердых списков лучшей экипировки для «Силы зверя» пока нет." }
    },
    {
      title = { de = "Endgame: Umskillen", en = "Endgame: respeccing", fr = "Endgame : changer de talents", es = "Endgame: reasignar talentos", pt = "Endgame: redistribuir talentos", ru = "Endgame: смена талантов" },
      text = { de = "Talente setzt du beim Klassenlehrer einer Hauptstadt zurück. Mit der zweiten Talentverteilung (ab 40, 50 Gold) hast du zum Beispiel Katze für Schaden und Bär zum Tanken oder Wiederherstellung zum Heilen und wechselst außerhalb des Kampfes.", en = "You reset talents at a class trainer in a capital. With the second spec (from 40, 50 gold) you keep, for example, cat for damage and bear for tanking, or Restoration for healing, and switch out of combat.", fr = "Vous réinitialisez vos talents chez un maître de classe d’une capitale. Avec la seconde spécialisation (dès 40, 50 po), vous gardez par exemple le félin pour les dégâts et l’ours pour tanker, ou Restauration pour soigner, et changez hors combat.", es = "Los talentos se reinician con un instructor de clase de una capital. Con la segunda especialización (desde el 40, 50 de oro) tienes, por ejemplo, felino para daño y oso para tanquear, o Restauración para sanar, y cambias fuera de combate.", pt = "Os talentos são redefinidos com um instrutor de classe de uma capital. Com a segunda especialização (a partir do 40, 50 de ouro) você tem, por exemplo, felino para dano e urso para tanquear, ou Restauração para curar, e troca fora de combate.", ru = "Таланты сбрасываются у учителя класса в столице. Со второй специализацией (с 40-го, 50 золотых) у вас, например, кошка для урона и медведь для танкования или «Исцеление» для лечения; переключаетесь вне боя." }
    }
  },
  playstyle = {
    about = { de = "Dieser Guide levelt dich als Druide in Wilder Kampf, wie es alle geprüften Forever-Guides empfehlen. Bis 10 kämpfst du mit Zorn und Mondfeuer, ab 10 in Bärengestalt, ab 20 vor allem in Katzengestalt. In Forever zählt in Gestalten die DPS deiner Waffe, Waffenverzauberungen wirken, und Tränke gehen ohne Gestaltwechsel; eine gute Zweihandwaffe ist darum dein wichtigster Gegenstand. Die Gestalten lernst du über Klassenquests: Bärengestalt auf 10, Vergiftung heilen auf 14, Wassergestalt auf 16 und neu Katzengestalt auf 20. Ab 26 baut Aufschlitzen in der Bärengestalt Bedrohung auf, ab 40 wandelt Machtverschiebung Mana in Energie um, ab 41 kommt Urtümlicher Biss. Auf 60 spielt Wilder Kampf im Schlachtzug Nahkampfschaden als Katze oder tankt als Bär; mit der zweiten Talentverteilung ab 40 hast du beides.", en = "This guide levels you as a Feral druid, as every Forever guide checked recommends. Until 10 you fight with Wrath and Moonfire, from 10 in Bear Form, from 20 mostly in Cat Form. In Forever your weapon’s DPS counts in forms, weapon enchants work and potions no longer need a shift out, so a good two-handed weapon is your most important item. You learn the forms through class quests: Bear Form at 10, Cure Poison at 14, Aquatic Form at 16 and, new, Cat Form at 20. From 26 Lacerate builds threat in Bear Form, from 40 Shifting Power turns Mana into Energy, and Primal Bite follows at 41. At 60 Feral deals melee damage as a cat in raids or tanks as a bear; the second spec from 40 lets you keep both.", fr = "Ce guide vous fait monter en druide farouche, comme le recommandent tous les guides Forever consultés. Jusqu’à 10, vous combattez avec Colère et Eclat lunaire, dès 10 en Forme d’ours, dès 20 surtout en Forme de félin. Dans Forever, le DPS de votre arme compte en forme, les enchantements d’arme fonctionnent et les potions ne demandent plus de quitter la forme : une bonne arme à deux mains est donc votre objet le plus important. Vous apprenez les formes par des quêtes de classe : Forme d’ours à 10, Guérison du poison à 14, Forme aquatique à 16 et, nouveau, Forme de félin à 20. Dès 26, Lacérer génère de la menace en forme d’ours, dès 40 Puissance fluctuante convertit le mana en énergie, puis Morsure primordiale arrive à 41. Au niveau 60, le druide farouche inflige des dégâts de mêlée en félin en raid ou tanke en ours ; la seconde spécialisation dès 40 permet les deux.", es = "Esta guía te sube como druida feral, como recomiendan todas las guías de Forever consultadas. Hasta el 10 luchas con Cólera y Fuegolunar, desde el 10 en Forma de oso y desde el 20 sobre todo en Forma felina. En Forever el DPS de tu arma cuenta en las formas, los encantamientos de arma funcionan y las pociones ya no exigen salir de la forma, así que una buena arma a dos manos es tu objeto más importante. Las formas se aprenden con misiones de clase: Forma de oso en el 10, Curar veneno en el 14, Forma acuática en el 16 y, nueva, Forma felina en el 20. Desde el 26 Lacerar genera amenaza en forma de oso, desde el 40 Poder cambiante convierte maná en energía y en el 41 llega Mordisco primigenio. En el 60 el feral hace daño cuerpo a cuerpo como felino en banda o tanquea como oso; la segunda especialización desde el 40 te deja tener ambas.", pt = "Este guia leva você ao 60 como druida feral, como recomendam todos os guias de Forever consultados. Até o 10 você luta com Ira e Fogo Lunar, a partir do 10 em Forma de Urso e a partir do 20 sobretudo em Forma de Felino. No Forever o DPS da sua arma conta nas formas, encantamentos de arma funcionam e poções não exigem mais sair da forma, então uma boa arma de duas mãos é seu item mais importante. As formas são aprendidas em missões de classe: Forma de Urso no 10, Curar Veneno no 14, Forma Aquática no 16 e, nova, Forma de Felino no 20. A partir do 26 Lacerar gera ameaça na forma de urso, a partir do 40 Poder Cambiante converte mana em energia e no 41 vem Mordida Primeva. No 60 o feral causa dano corpo a corpo como felino em raides ou tanqueia como urso; a segunda especialização a partir do 40 permite as duas.", ru = "Этот гайд ведет вас до 60-го друидом «Силы зверя», как советуют все проверенные гайды по Forever. До 10-го вы сражаетесь «Гнев» и «Лунный огонь», с 10-го в «Облик медведя», с 20-го в основном в «Облик кошки». В Forever в обликах учитывается DPS вашего оружия, чары на оружие работают, а зелья пьются без выхода из облика, поэтому хорошее двуручное оружие — ваш главный предмет. Облики вы получаете за классовые задания: «Облик медведя» на 10-м, «Выведение яда» на 14-м, «Водный облик» на 16-м и, впервые, «Облик кошки» на 20-м. С 26-го «Растерзать» создает угрозу в облике медведя, с 40-го «Переходящая сила» превращает ману в энергию, на 41-м приходит «Неудержимый укус». На 60-м друид «Силы зверя» в рейде наносит урон в ближнем бою кошкой или танкует медведем; вторая специализация с 40-го позволяет иметь оба варианта." },
    phases = {
      {
        level = 1,
        title = { de = "Stufe 1–9", en = "Levels 1–9", fr = "Niveaux 1–9", es = "Niveles 1–9", pt = "Níveis 1–9", ru = "Уровни 1–9" },
        text = { de = "Mal der Wildnis und Dornen immer aktiv halten.\n1. Mit Zorn anlocken.\n2. Mondfeuer auf das Ziel.\n3. Zorn, bis der Gegner fast tot ist, dann mit Nahkampf erledigen.\nZwischen den Kämpfen mit Verjüngung oder Heilende Berührung heilen.", en = "Keep Mark of the Wild and Thorns up at all times.\n1. Pull with Wrath.\n2. Moonfire on the target.\n3. Wrath until the enemy is nearly dead, then finish it in melee.\nHeal between fights with Rejuvenation or Healing Touch.", fr = "Gardez toujours Marque du fauve et Epines.\n1. Attirez avec Colère.\n2. Eclat lunaire sur la cible.\n3. Colère jusqu’à ce que l’ennemi soit presque mort, puis achevez-le en mêlée.\nSoignez-vous entre les combats avec Récupération ou Toucher guérisseur.", es = "Mantén siempre Marca de lo salvaje y Espinas.\n1. Atrae con Cólera.\n2. Fuegolunar sobre el objetivo.\n3. Cólera hasta que el enemigo esté casi muerto; remátalo cuerpo a cuerpo.\nSánate entre combates con Rejuvenecimiento o Toque curativo.", pt = "Mantenha sempre Marca do Indomado e Espinhos.\n1. Puxe com Ira.\n2. Fogo Lunar no alvo.\n3. Ira até o inimigo estar quase morto; finalize corpo a corpo.\nCure-se entre os combates com Rejuvenescer ou Toque de Cura.", ru = "Всегда держите «Знак дикой природы» и «Шипы».\n1. Начинайте бой «Гнев».\n2. «Лунный огонь» на цель.\n3. «Гнев», пока враг почти не умрет, затем добейте в ближнем бою.\nМежду боями лечитесь «Омоложение» или «Целительное прикосновение»." },
        spells = { 1126, 467, 5176, 8921, 774, 5185 }
      },
      {
        level = 10,
        title = { de = "Stufe 10–19 (Bärengestalt)", en = "Levels 10–19 (Bear Form)", fr = "Niveaux 10–19 (forme d’ours)", es = "Niveles 10–19 (forma de oso)", pt = "Níveis 10–19 (forma de urso)", ru = "Уровни 10–19 (облик медведя)" },
        text = { de = "1. Zweimal Zorn, dann Mondfeuer.\n2. Kommt der Gegner heran: Bärengestalt.\n3. Wutanfall für Wut, dann Demoralisierendes Gebrüll.\n4. Zermalmen als Hauptangriff.\nMehrere Gegner: Bärengestalt, Wutanfall, Demoralisierendes Gebrüll, ab 16 Prankenhieb. Ab 14 betäubt Hieb. Zum Heilen die Gestalt verlassen.", en = "1. Wrath twice, then Moonfire.\n2. When the enemy closes in: Bear Form.\n3. Enrage for Rage, then Demoralizing Roar.\n4. Maul as your main attack.\nSeveral enemies: Bear Form, Enrage, Demoralizing Roar, from 16 Swipe. From 14 Bash stuns. Leave the form to heal.", fr = "1. Deux fois Colère, puis Eclat lunaire.\n2. Quand l’ennemi arrive : Forme d’ours.\n3. Enrager pour la rage, puis Rugissement démoralisant.\n4. Mutiler comme attaque principale.\nPlusieurs ennemis : Forme d’ours, Enrager, Rugissement démoralisant, dès 16 Balayage. Dès 14, Sonner étourdit. Quittez la forme pour vous soigner.", es = "1. Dos veces Cólera y luego Fuegolunar.\n2. Cuando el enemigo se acerque: Forma de oso.\n3. Enfurecer para la ira y luego Clamor desmoralizador.\n4. Machaque como ataque principal.\nVarios enemigos: Forma de oso, Enfurecer, Clamor desmoralizador y desde el 16 Flagelo. Desde el 14 Azote aturde. Sal de la forma para sanarte.", pt = "1. Duas vezes Ira, depois Fogo Lunar.\n2. Quando o inimigo chegar: Forma de Urso.\n3. Enfurecer para fúria, depois Rugido Desmoralizante.\n4. Malho como ataque principal.\nVários inimigos: Forma de Urso, Enfurecer, Rugido Desmoralizante e a partir do 16 Patada. A partir do 14 Trombar atordoa. Saia da forma para se curar.", ru = "1. Дважды «Гнев», затем «Лунный огонь».\n2. Когда враг подошел: «Облик медведя».\n3. «Исступление» ради ярости, затем «Устрашающий рев».\n4. «Трепка» как основная атака.\nНесколько врагов: «Облик медведя», «Исступление», «Устрашающий рев», с 16-го «Размах». С 14-го «Оглушить» оглушает. Для лечения выходите из облика." },
        spells = { 5176, 8921, 5487, 5229, 99, 6807, 779, 5211 }
      },
      {
        level = 20,
        title = { de = "Stufe 20–31 (Katzengestalt)", en = "Levels 20–31 (Cat Form)", fr = "Niveaux 20–31 (forme de félin)", es = "Niveles 20–31 (forma felina)", pt = "Níveis 20–31 (forma de felino)", ru = "Уровни 20–31 (облик кошки)" },
        text = { de = "1. Schleichen, von hinten mit Schreddern eröffnen.\n2. Feenfeuer (in Gestalt ohne Kosten).\n3. Krallenhieb, solange seine Blutung nicht läuft.\n4. Klaue (hinter dem Ziel Schreddern) bis zu 5 Combopunkten.\n5. Zerfetzen, wenn das Ziel noch lange lebt, sonst Wilder Biss (ab 24).\nAbstand schließen mit Wilde Attacke. Mehrere Gegner: in die Bärengestalt wechseln.", en = "1. Prowl, open from behind with Shred.\n2. Faerie Fire (no cost in form).\n3. Rake while its bleed is not running.\n4. Claw (Shred when behind) up to 5 combo points.\n5. Rip if the target will live a while, otherwise Ferocious Bite (from 24).\nClose the gap with Feral Charge. Several enemies: switch to Bear Form.", fr = "1. Rôder, ouvrez par derrière avec Lambeau.\n2. Lucioles (sans coût en forme).\n3. Griffure tant que son saignement n’est pas actif.\n4. Griffe (Lambeau si vous êtes derrière) jusqu’à 5 points de combo.\n5. Déchirure si la cible va encore vivre longtemps, sinon Morsure féroce (dès 24).\nRéduisez la distance avec Charge farouche. Plusieurs ennemis : passez en Forme d’ours.", es = "1. Acechar y abre por la espalda con Triturar.\n2. Fuego feérico (sin coste en forma).\n3. Arañazo mientras su sangrado no esté activo.\n4. Zarpa (Triturar si estás detrás) hasta 5 puntos de combo.\n5. Destripar si el objetivo va a vivir un rato; si no, Mordedura feroz (desde el 24).\nAcorta distancias con Carga feral. Varios enemigos: cambia a Forma de oso.", pt = "1. Espreitar e abra pelas costas com Despedaçar.\n2. Fogo Feérico (sem custo na forma).\n3. Estraçalhar enquanto o sangramento não estiver ativo.\n4. Garra (Despedaçar se estiver atrás) até 5 pontos de combo.\n5. Rasgar se o alvo ainda viver um bom tempo; senão Mordida Feroz (a partir do 24).\nFeche a distância com Investida Feral. Vários inimigos: mude para Forma de Urso.", ru = "1. «Крадущийся зверь», начинайте со спины «Полоснуть».\n2. «Волшебный огонь» (в облике бесплатно).\n3. «Глубокая рана», пока его кровотечение не действует.\n4. «Когти» (со спины «Полоснуть») до 5 приемов в серии.\n5. «Разорвать», если цель проживет еще долго, иначе «Свирепый укус» (с 24-го).\nСокращайте дистанцию «Звериный рывок». Несколько врагов: переходите в «Облик медведя»." },
        spells = { 5215, 5221, 770, 1822, 1082, 1079, 1328618, 1238122 }
      },
      {
        level = 32,
        title = { de = "Stufe 32–39 (Verheeren, Aufschlitzen)", en = "Levels 32–39 (Ravage, Lacerate)", fr = "Niveaux 32–39 (Ravage, Lacérer)", es = "Niveles 32–39 (Devastar, Lacerar)", pt = "Níveis 32–39 (Assolar, Lacerar)", ru = "Уровни 32–39 (накинуться, растерзать)" },
        text = { de = "Katze:\n1. Aus Schleichen von hinten mit Verheeren eröffnen (bei schnellem Anlocken Schleichen weglassen).\n2. Feenfeuer, Krallenhieb.\n3. Klaue oder Schreddern bis 4–5 Combopunkte.\n4. Zerfetzen mit 4–5 Punkten, Wilder Biss mit 4–5 Punkten und mindestens 70 Energie.\nBär (Gruppen, Dungeons): Aufschlitzen auf 5 Stapel, Demoralisierendes Gebrüll, dann Prankenhieb gegen mehrere oder Zermalmen gegen einen Gegner. Ab 36 heilt Rasende Regeneration aus Wut.", en = "Cat:\n1. Open from Prowl behind the target with Ravage (skip Prowl when chain-pulling).\n2. Faerie Fire, Rake.\n3. Claw or Shred to 4–5 combo points.\n4. Rip at 4–5 points, Ferocious Bite at 4–5 points and at least 70 Energy.\nBear (groups, dungeons): Lacerate to 5 stacks, Demoralizing Roar, then Swipe against several or Maul against one enemy. From 36 Frenzied Regeneration heals you from Rage.", fr = "Félin :\n1. Ouvrez depuis Rôder dans le dos avec Ravage (sans Rôder quand vous enchaînez).\n2. Lucioles, Griffure.\n3. Griffe ou Lambeau jusqu’à 4–5 points de combo.\n4. Déchirure à 4–5 points, Morsure féroce à 4–5 points et au moins 70 d’énergie.\nOurs (groupes, donjons) : Lacérer à 5 cumuls, Rugissement démoralisant, puis Balayage contre plusieurs ou Mutiler contre un seul ennemi. Dès 36, Régénération frénétique soigne avec la rage.", es = "Felino:\n1. Abre desde Acechar por la espalda con Devastar (sin Acechar si encadenas).\n2. Fuego feérico, Arañazo.\n3. Zarpa o Triturar hasta 4–5 puntos de combo.\n4. Destripar con 4–5 puntos, Mordedura feroz con 4–5 puntos y al menos 70 de energía.\nOso (grupos, mazmorras): Lacerar hasta 5 acumulaciones, Clamor desmoralizador y luego Flagelo contra varios o Machaque contra uno. Desde el 36, Regeneración frenética te sana con ira.", pt = "Felino:\n1. Abra a partir de Espreitar pelas costas com Assolar (sem Espreitar ao puxar em sequência).\n2. Fogo Feérico, Estraçalhar.\n3. Garra ou Despedaçar até 4–5 pontos de combo.\n4. Rasgar com 4–5 pontos, Mordida Feroz com 4–5 pontos e pelo menos 70 de energia.\nUrso (grupos, masmorras): Lacerar até 5 acúmulos, Rugido Desmoralizante, depois Patada contra vários ou Malho contra um. A partir do 36, Regeneração Frenética cura com fúria.", ru = "Кошка:\n1. Начинайте из «Крадущийся зверь» со спины «Накинуться» (при быстрой прокачке без «Крадущийся зверь»).\n2. «Волшебный огонь», «Глубокая рана».\n3. «Когти» или «Полоснуть» до 4–5 приемов в серии.\n4. «Разорвать» при 4–5, «Свирепый укус» при 4–5 и не меньше 70 энергии.\nМедведь (группы, подземелья): «Растерзать» до 5 эффектов, «Устрашающий рев», затем «Размах» по нескольким или «Трепка» по одному. С 36-го «Неистовое восстановление» лечит за счет ярости." },
        spells = { 5215, 6785, 770, 1822, 1082, 5221, 1079, 1328618 }
      },
      {
        level = 40,
        title = { de = "Stufe 40–59 (Machtverschiebung, Urtümlicher Biss)", en = "Levels 40–59 (Shifting Power, Primal Bite)", fr = "Niveaux 40–59 (Puissance fluctuante, Morsure primordiale)", es = "Niveles 40–59 (Poder cambiante, Mordisco primigenio)", pt = "Níveis 40–59 (Poder Cambiante, Mordida Primeva)", ru = "Уровни 40–59 (переходящая сила, неудержимый укус)" },
        text = { de = "Katze:\n1. Machtverschiebung unter 50 Energie; sie kostet Mana, also nicht verschwenden, wenn du danach heilen musst.\n2. Zerfetzen mit 4–5 Combopunkten, Wilder Biss mit 4–5 Punkten und 70+ Energie.\n3. Krallenhieb.\n4. Schreddern von hinten, sonst Klaue.\nBär: Urtümlicher Biss sobald bereit (ab 41), Aufschlitzen auf 5 Stapeln halten, Demoralisierendes Gebrüll, dann Prankenhieb oder Zermalmen. Ab 40 ersetzt die Terrorbärengestalt die Bärengestalt, ab 44 schützt Baumrinde auch in Gestalt.", en = "Cat:\n1. Shifting Power below 50 Energy; it costs Mana, so do not waste it if you need to heal afterwards.\n2. Rip at 4–5 combo points, Ferocious Bite at 4–5 points and 70+ Energy.\n3. Rake.\n4. Shred from behind, otherwise Claw.\nBear: Primal Bite whenever ready (from 41), keep Lacerate at 5 stacks, Demoralizing Roar, then Swipe or Maul. From 40 Dire Bear Form replaces Bear Form, from 44 Barkskin protects you in form too.", fr = "Félin :\n1. Puissance fluctuante sous 50 d’énergie ; il coûte du mana, ne le gaspillez pas si vous devez vous soigner ensuite.\n2. Déchirure à 4–5 points de combo, Morsure féroce à 4–5 points et 70+ d’énergie.\n3. Griffure.\n4. Lambeau de dos, sinon Griffe.\nOurs : Morsure primordiale dès qu’elle est prête (dès 41), gardez Lacérer à 5 cumuls, Rugissement démoralisant, puis Balayage ou Mutiler. Dès 40, Forme d’ours redoutable remplace la forme d’ours ; dès 44, Ecorce protège aussi en forme.", es = "Felino:\n1. Poder cambiante por debajo de 50 de energía; cuesta maná, así que no lo malgastes si luego tienes que sanarte.\n2. Destripar con 4–5 puntos de combo, Mordedura feroz con 4–5 puntos y 70+ de energía.\n3. Arañazo.\n4. Triturar por la espalda; si no, Zarpa.\nOso: Mordisco primigenio en cuanto esté listo (desde el 41), mantén Lacerar con 5 acumulaciones, Clamor desmoralizador y luego Flagelo o Machaque. Desde el 40 Forma de oso nefasto sustituye a la forma de oso; desde el 44 Pielcorteza protege también en forma.", pt = "Felino:\n1. Poder Cambiante abaixo de 50 de energia; custa mana, então não desperdice se precisar se curar depois.\n2. Rasgar com 4–5 pontos de combo, Mordida Feroz com 4–5 pontos e 70+ de energia.\n3. Estraçalhar.\n4. Despedaçar pelas costas; senão Garra.\nUrso: Mordida Primeva assim que pronto (a partir do 41), mantenha Lacerar com 5 acúmulos, Rugido Desmoralizante, depois Patada ou Malho. A partir do 40 Forma de Urso Hediondo substitui a forma de urso; a partir do 44 Pele de Árvore protege também na forma.", ru = "Кошка:\n1. «Переходящая сила» при энергии ниже 50; она стоит маны, не тратьте ее, если потом нужно лечиться.\n2. «Разорвать» при 4–5 приемах в серии, «Свирепый укус» при 4–5 и 70+ энергии.\n3. «Глубокая рана».\n4. «Полоснуть» со спины, иначе «Когти».\nМедведь: «Неудержимый укус» по готовности (с 41-го), держите 5 эффектов «Растерзать», «Устрашающий рев», затем «Размах» или «Трепка». С 40-го «Облик лютого медведя» заменяет облик медведя, с 44-го «Дубовая кожа» защищает и в облике." },
        spells = { 1322605, 1079, 1328618, 1822, 5221, 1082, 407995, 1328617 }
      },
      {
        level = 60,
        title = { de = "Stufe 60: Schlachtzug (Katze)", en = "Level 60: raid (cat)", fr = "Niveau 60 : raid (félin)", es = "Nivel 60: banda (felino)", pt = "Nível 60: raide (felino)", ru = "Уровень 60: рейд (кошка)" },
        text = { de = "1. Feenfeuer auf dem Boss halten.\n2. Zerfetzen mit 5 Combopunkten.\n3. Wilder Biss mit 4–5 Punkten und 70+ Energie.\n4. Krallenhieb, solange es nicht läuft.\n5. Machtverschiebung unter 50 Energie.\n6. Schreddern; Klaue nur, wenn du nicht hinter das Ziel kommst.", en = "1. Keep Faerie Fire on the boss.\n2. Rip at 5 combo points.\n3. Ferocious Bite at 4–5 points and 70+ Energy.\n4. Rake when it is not running.\n5. Shifting Power below 50 Energy.\n6. Shred; Claw only if you cannot get behind the target.", fr = "1. Gardez Lucioles sur le boss.\n2. Déchirure à 5 points de combo.\n3. Morsure féroce à 4–5 points et 70+ d’énergie.\n4. Griffure s’il n’est pas actif.\n5. Puissance fluctuante sous 50 d’énergie.\n6. Lambeau ; Griffe seulement si vous ne pouvez pas passer derrière la cible.", es = "1. Mantén Fuego feérico sobre el jefe.\n2. Destripar con 5 puntos de combo.\n3. Mordedura feroz con 4–5 puntos y 70+ de energía.\n4. Arañazo si no está activo.\n5. Poder cambiante por debajo de 50 de energía.\n6. Triturar; Zarpa solo si no puedes ponerte detrás.", pt = "1. Mantenha Fogo Feérico no chefe.\n2. Rasgar com 5 pontos de combo.\n3. Mordida Feroz com 4–5 pontos e 70+ de energia.\n4. Estraçalhar se não estiver ativo.\n5. Poder Cambiante abaixo de 50 de energia.\n6. Despedaçar; Garra só se não der para ficar atrás do alvo.", ru = "1. Держите «Волшебный огонь» на боссе.\n2. «Разорвать» при 5 приемах в серии.\n3. «Свирепый укус» при 4–5 и 70+ энергии.\n4. «Глубокая рана», если не действует.\n5. «Переходящая сила» при энергии ниже 50.\n6. «Полоснуть»; «Когти» только если не зайти за спину." },
        spells = { 770, 1079, 1328618, 1822, 1322605, 5221, 1082 }
      },
      {
        level = 60,
        title = { de = "Stufe 60: Tanken (Bär)", en = "Level 60: tanking (bear)", fr = "Niveau 60 : tank (ours)", es = "Nivel 60: tanque (oso)", pt = "Nível 60: tanque (urso)", ru = "Уровень 60: танк (медведь)" },
        text = { de = "1. Feenfeuer und Demoralisierendes Gebrüll auf dem Ziel halten.\n2. Urtümlicher Biss, sobald bereit.\n3. Aufschlitzen auf 5 Stapeln halten.\n4. Prankenhieb gegen mehrere Gegner, sonst Zermalmen.\nKnurren holt einen Gegner zurück, Herausforderndes Gebrüll alle in der Nähe; Rasende Regeneration und Baumrinde in schweren Phasen.", en = "1. Keep Faerie Fire and Demoralizing Roar on the target.\n2. Primal Bite whenever ready.\n3. Keep Lacerate at 5 stacks.\n4. Swipe against several enemies, otherwise Maul.\nGrowl pulls one enemy back, Challenging Roar all nearby; Frenzied Regeneration and Barkskin in hard phases.", fr = "1. Gardez Lucioles et Rugissement démoralisant sur la cible.\n2. Morsure primordiale dès qu’elle est prête.\n3. Gardez Lacérer à 5 cumuls.\n4. Balayage contre plusieurs ennemis, sinon Mutiler.\nGrondement récupère un ennemi, Rugissement provocateur tous ceux à proximité ; Régénération frénétique et Ecorce dans les phases difficiles.", es = "1. Mantén Fuego feérico y Clamor desmoralizador sobre el objetivo.\n2. Mordisco primigenio en cuanto esté listo.\n3. Mantén Lacerar con 5 acumulaciones.\n4. Flagelo contra varios enemigos; si no, Machaque.\nBramido recupera a un enemigo, Clamor desafiante a todos los cercanos; Regeneración frenética y Pielcorteza en fases duras.", pt = "1. Mantenha Fogo Feérico e Rugido Desmoralizante no alvo.\n2. Mordida Primeva assim que pronto.\n3. Mantenha Lacerar com 5 acúmulos.\n4. Patada contra vários inimigos; senão Malho.\nRosnar traz um inimigo de volta, Rugido Desafiador todos por perto; Regeneração Frenética e Pele de Árvore nas fases difíceis.", ru = "1. Держите «Волшебный огонь» и «Устрашающий рев» на цели.\n2. «Неудержимый укус» по готовности.\n3. Держите 5 эффектов «Растерзать».\n4. «Размах» по нескольким врагам, иначе «Трепка».\n«Рык» возвращает одного врага, «Вызывающий рев» — всех рядом; «Неистовое восстановление» и «Дубовая кожа» в тяжелых фазах." },
        spells = { 770, 99, 407995, 1328617, 779, 6807, 6795, 5209 }
      }
    },
    stats = {
      {
        level = 1,
        order = { "SPELLDMG", "INT", "STA", "SPI", "ARMOR" },
        note = { de = "Bis 10 kämpfst du mit Zaubern; danach zählen die Werte der Gestalten.", en = "Until 10 you fight with spells; after that the form stats count.", fr = "Jusqu’à 10, vous combattez avec des sorts ; ensuite comptent les caractéristiques des formes.", es = "Hasta el 10 luchas con hechizos; después cuentan los atributos de las formas.", pt = "Até o 10 você luta com feitiços; depois contam os atributos das formas.", ru = "До 10-го вы сражаетесь заклинаниями; дальше важны характеристики обликов." },
        title = { de = "Stufe 1–9", en = "Levels 1–9", fr = "Niveaux 1–9", es = "Niveles 1–9", pt = "Níveis 1–9", ru = "Уровни 1–9" }
      },
      {
        level = 10,
        order = { "WEAPONDPS", "STR", "AGI", "AP", "STA", "INT", "SPI", "ARMOR" },
        note = { de = "In Bären- und Katzengestalt zählt die DPS deiner Waffe, darum steht sie vorn. Ein Guide setzt danach Trefferchance und kritische Treffer vor Beweglichkeit und Stärke, ein anderer Stärke vor Beweglichkeit und Ausdauer.", en = "In Bear and Cat Form your weapon’s DPS counts, so it comes first. One guide then puts hit chance and critical strikes above Agility and Strength, another puts Strength above Agility and Stamina.", fr = "En forme d’ours et de félin, le DPS de votre arme compte : il passe donc en premier. Un guide place ensuite le toucher et le critique avant l’Agilité et la Force, un autre la Force avant l’Agilité et l’Endurance.", es = "En forma de oso y felina cuenta el DPS de tu arma, por eso va primero. Una guía pone después el golpe y el crítico por delante de Agilidad y Fuerza; otra pone Fuerza por delante de Agilidad y Aguante.", pt = "Nas formas de urso e de felino conta o DPS da sua arma, por isso ele vem primeiro. Um guia põe depois acerto e crítico à frente de Agilidade e Força; outro põe Força à frente de Agilidade e Vigor.", ru = "В облике медведя и кошки учитывается DPS оружия, поэтому он на первом месте. Один гайд затем ставит меткость и крит выше ловкости и силы, другой — силу выше ловкости и выносливости." },
        title = { de = "Wilder Kampf (Leveln)", en = "Feral (levelling)", fr = "Farouche (montée de niveau)", es = "Feral (subida)", pt = "Feral (subida)", ru = "«Сила зверя» (прокачка)" }
      },
      {
        level = 60,
        order = { "HIT", "CRIT", "HASTE", "AGI", "STR", "AP", "STA" },
        note = { de = "Trefferchance bis 9 % gegen Schlachtzugbosse; Reichweite der Natur gibt 4 % davon. Waffenkunde (Expertise) steht laut Guide gleich hinter der Trefferchance, ein Zielwert wird nicht genannt.", en = "Hit chance up to 9% against raid bosses; Nature's Reach gives 4% of it. According to the guide expertise comes right after hit chance; no target value is given.", fr = "Toucher jusqu’à 9 % contre les boss de raid ; Allonge de la Nature en donne 4 %. Selon le guide, l’expertise vient juste après le toucher ; aucune valeur cible n’est donnée.", es = "Golpe hasta el 9 % contra jefes de banda; Alcance de la naturaleza da un 4 %. Según la guía, la pericia va justo después del golpe; no se da un valor objetivo.", pt = "Acerto até 9% contra chefes de raide; Alcance da Natureza dá 4%. Segundo o guia, a especialização vem logo depois do acerto; nenhum valor-alvo é dado.", ru = "Меткость до 9% против рейдовых боссов; «Предел сил Природы» дает 4% из них. По гайду мастерство идет сразу после меткости; целевое значение не указано." },
        title = { de = "Katze (Schlachtzug)", en = "Cat (raid)", fr = "Félin (raid)", es = "Felino (banda)", pt = "Felino (raide)", ru = "Кошка (рейд)" }
      },
      {
        level = 60,
        order = { "DEF", "DODGE", "ARMOR", "STA", "HIT", "STR", "AGI" },
        note = { de = "Verteidigung bis 440 gegen Schlachtzugbosse. Werte für Schaden (hier Trefferchance, Stärke, Beweglichkeit) helfen bei der Bedrohung.", en = "Defense up to 440 against raid bosses. Damage stats (here hit chance, Strength, Agility) help with threat.", fr = "Défense jusqu’à 440 contre les boss de raid. Les caractéristiques de dégâts (ici toucher, Force, Agilité) aident pour la menace.", es = "Defensa hasta 440 contra jefes de banda. Los atributos de daño (aquí golpe, Fuerza, Agilidad) ayudan con la amenaza.", pt = "Defesa até 440 contra chefes de raide. Atributos de dano (aqui acerto, Força, Agilidade) ajudam na ameaça.", ru = "Защита до 440 против рейдовых боссов. Характеристики урона (здесь меткость, сила, ловкость) помогают с угрозой." },
        title = { de = "Bär (Tank)", en = "Bear (tank)", fr = "Ours (tank)", es = "Oso (tanque)", pt = "Urso (tanque)", ru = "Медведь (танк)" }
      }
    },
    gear = {
      {
        level = 14,
        title = { de = "Leveln ab Stufe 14", en = "Levelling from level 14", fr = "Montée de niveau dès le niveau 14", es = "Subida desde el nivel 14", pt = "Subida a partir do nível 14", ru = "Прокачка с 14-го уровня" },
        items = {
          {
            slot = "CHEST",
            item = 6473,
            alt = { 10411, 10410, 10412, 10413 },
            place = { de = "Höhlen des Wehklagens", en = "Wailing Caverns", fr = "Cavernes des Lamentations", es = "Cuevas de los Lamentos", pt = "Caverna Ululante", ru = "Пещеры Стенаний" },
            how = "drop",
            note = { de = "Set aus dem Dungeon; die Alternativen sind die übrigen Teile. Mit dem ganzen Set wird deine Katzengestalt zur Schlange. Nur ein Guide nennt das (zu prüfen).", en = "Set from the dungeon; the alternatives are the other pieces. With the full set your Cat Form becomes a serpent. Only one guide names this (to verify).", fr = "Ensemble du donjon ; les alternatives sont les autres pièces. Avec l’ensemble complet, votre forme de félin devient un serpent. Un seul guide le cite (à vérifier).", es = "Conjunto de la mazmorra; las alternativas son las demás piezas. Con el conjunto completo tu forma felina se vuelve serpiente. Solo una guía lo cita (por comprobar).", pt = "Conjunto da masmorra; as alternativas são as outras peças. Com o conjunto completo sua forma de felino vira serpente. Só um guia cita isso (a verificar).", ru = "Комплект из подземелья; альтернативы — остальные части. С полным комплектом ваш облик кошки становится змеей. Это называет лишь один гайд (требует проверки)." }
          },
          {
            slot = "RELIC",
            item = 263411,
            alt = { 16608 },
            how = "quest",
            note = { de = "Belohnung der Wassergestalt-Quest (Stufe 16): senkt die Manakosten der Gestaltwandlung um 40. Die Alternative ist der Gürtel aus derselben Quest.", en = "Reward of the Aquatic Form quest (level 16): lowers the Mana cost of shapeshifting by 40. The alternative is the belt from the same quest.", fr = "Récompense de la quête de la forme aquatique (niveau 16) : réduit de 40 le coût en mana des changements de forme. L’alternative est la ceinture de la même quête.", es = "Recompensa de la misión de la forma acuática (nivel 16): reduce en 40 el coste de maná de los cambios de forma. La alternativa es el cinturón de la misma misión.", pt = "Recompensa da missão da forma aquática (nível 16): reduz em 40 o custo de mana das transformações. A alternativa é o cinto da mesma missão.", ru = "Награда за задание на водный облик (16-й уровень): снижает стоимость смены облика на 40 маны. Альтернатива — пояс из того же задания." }
          }
        }
      },
      {
        level = 18,
        title = { de = "Leveln ab Stufe 18", en = "Levelling from level 18", fr = "Montée de niveau dès le niveau 18", es = "Subida desde el nivel 18", pt = "Subida a partir do nível 18", ru = "Прокачка с 18-го уровня" },
        items = {
          {
            slot = "TWOHAND",
            item = 7230,
            place = { de = "Todesminen", en = "Deadmines", fr = "Mortemines", es = "Minas de la Muerte", pt = "Minas Mortas", ru = "Мертвые копи" },
            how = "drop",
            note = { de = "Bossbeute, ab Stufe 18.", en = "Boss loot, from level 18.", fr = "Butin de boss, dès le niveau 18.", es = "Botín de jefe, desde el nivel 18.", pt = "Saque de chefe, a partir do nível 18.", ru = "Добыча с босса, с 18-го уровня." }
          }
        }
      },
      {
        level = 24,
        title = { de = "Leveln ab Stufe 24", en = "Levelling from level 24", fr = "Montée de niveau dès le niveau 24", es = "Subida desde el nivel 24", pt = "Subida a partir do nível 24", ru = "Прокачка с 24-го уровня" },
        items = {
          {
            slot = "TWOHAND",
            item = 279841,
            place = { de = "Dalaran", en = "City of Dalaran", fr = "Cité de Dalaran", es = "Ciudad de Dalaran", pt = "Dalaran", ru = "Даларан" },
            how = "quest",
            note = { de = "Questbelohnung, ab Stufe 24, nur Allianz; die Horde wählt in ihrer Fassung derselben Quest einen Stab.", en = "Quest reward, from level 24, Alliance only; the Horde picks a staff in its version of the same quest.", fr = "Récompense de quête, dès le niveau 24, Alliance uniquement ; la Horde choisit un bâton dans sa version de la même quête.", es = "Recompensa de misión, desde el nivel 24, solo Alianza; la Horda elige un bastón en su versión de la misma misión.", pt = "Recompensa de missão, a partir do nível 24, só Aliança; a Horda escolhe um cajado na versão dela da mesma missão.", ru = "Награда за задание, с 24-го уровня, только Альянс; Орда в своей версии того же задания берет посох." }
          }
        }
      },
      {
        level = 29,
        title = { de = "Leveln ab Stufe 29", en = "Levelling from level 29", fr = "Montée de niveau dès le niveau 29", es = "Subida desde el nivel 29", pt = "Subida a partir do nível 29", ru = "Прокачка с 29-го уровня" },
        items = {
          {
            slot = "TWOHAND",
            item = 9449,
            place = { de = "Gnomeregan", en = "Gnomeregan", fr = "Gnomeregan", es = "Gnomeregan", pt = "Gnomeregan", ru = "Гномреган" },
            how = "drop",
            note = { de = "Bossbeute, ab Stufe 29.", en = "Boss loot, from level 29.", fr = "Butin de boss, dès le niveau 29.", es = "Botín de jefe, desde el nivel 29.", pt = "Saque de chefe, a partir do nível 29.", ru = "Добыча с босса, с 29-го уровня." }
          }
        }
      },
      {
        level = 40,
        title = { de = "Leveln ab Stufe 40", en = "Levelling from level 40", fr = "Montée de niveau dès le niveau 40", es = "Subida desde el nivel 40", pt = "Subida a partir do nível 40", ru = "Прокачка с 40-го уровня" },
        items = {
          {
            slot = "HEAD",
            item = 8345,
            how = "craft",
            note = { de = "Lederverarbeitung (200), ab Stufe 40. In Forever: +5 Wut bei Wutanfall und +5 Energie bei Machtverschiebung.", en = "Leatherworking (200), from level 40. In Forever: +5 Rage with Enrage and +5 Energy with Shifting Power.", fr = "Travail du cuir (200), dès le niveau 40. Dans Forever : +5 de rage avec Enrager et +5 d’énergie avec Puissance fluctuante.", es = "Peletería (200), desde el nivel 40. En Forever: +5 de ira con Enfurecer y +5 de energía con Poder cambiante.", pt = "Couraria (200), a partir do nível 40. No Forever: +5 de fúria com Enfurecer e +5 de energia com Poder Cambiante.", ru = "Кожевничество (200), с 40-го уровня. В Forever: +5 ярости при «Исступление» и +5 энергии при «Переходящая сила»." }
          }
        }
      },
      {
        level = 50,
        title = { de = "Leveln ab Stufe 50", en = "Levelling from level 50", fr = "Montée de niveau dès le niveau 50", es = "Subida desde el nivel 50", pt = "Subida a partir do nível 50", ru = "Прокачка с 50-го уровня" },
        items = {
          {
            slot = "CHEST",
            item = 22274,
            place = { de = "Versunkener Tempel", en = "Sunken Temple", fr = "Temple englouti", es = "Templo Sumergido", pt = "Templo Submerso", ru = "Затонувший храм" },
            how = "quest",
            note = { de = "Belohnung der Klassenquest mit dem Dungeon (Queststufe 52, ab 50); Stärke und Beweglichkeit.", en = "Reward of the class quest with the dungeon (quest level 52, from 50); Strength and Agility.", fr = "Récompense de la quête de classe avec le donjon (niveau de quête 52, dès 50) ; Force et Agilité.", es = "Recompensa de la misión de clase con la mazmorra (nivel de misión 52, desde el 50); Fuerza y Agilidad.", pt = "Recompensa da missão de classe com a masmorra (nível de missão 52, a partir do 50); Força e Agilidade.", ru = "Награда за классовое задание с подземельем (уровень задания 52, с 50-го); сила и ловкость." }
          }
        }
      }
    },
    sources = { "Warcraft Tavern", "Method", "Icy Veins", "Blizzard", "talentsforever.com", "ForeverChanges" }
  }
})
