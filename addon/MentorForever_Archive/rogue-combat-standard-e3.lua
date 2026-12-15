-- Mentor Forever: edition 3 of the built-in guide rogue-combat-standard, kept so players can stay on it.
-- Written by tools/guides/archive_guide.py from MentorForever_Rogue/Guide.lua; do not edit by hand.
MentorForever.RegisterArchivedGuide({
  format = "mentor-guide",
  version = 1,
  id = "rogue-combat-standard",
  class = "ROGUE",
  title = { de = "Schurke: Kampf 1–60 (Nachtelf)", en = "Rogue: Combat 1–60 (Night Elf)", fr = "Voleur : Combat 1–60 (elfe de la nuit)", es = "Pícaro: Combate 1–60 (elfo de la noche)", pt = "Ladino: Combate 1–60 (elfo noturno)", ru = "Разбойник: Бой 1–60 (ночной эльф)" },
  author = "Mentor Forever",
  updated = "2026-12-08",
  game = "1.60.1.71139", -- rule W2: game version this guide is based on
  edition = 3,
  talents = {
    {
      key = "es",
      tree = 2,
      row = 1,
      col = 2,
      max = 2,
      name = { de = "Effiziente Schläge", en = "Efficient Strikes", fr = "Attaques optimisées", es = "Golpes eficientes", pt = "Golpes Eficientes", ru = "Эффективные удары" },
      spell = 13732,
      note = { de = "-3 Energie für Finsterer Stoß auf Rang 1, 2/2: -5 (45 -> 40). Dein Hauptangriff wird von Stufe 10 an billiger.", en = "-3 Energy on Sinister Strike at rank 1, 2/2: -5 (45 -> 40). Your main attack gets cheaper from level 10.", fr = "-3 points d’énergie pour Attaque pernicieuse au rang 1, 2/2 : -5 (45 -> 40). Votre attaque principale coûte moins dès le niveau 10.", es = "-3 de energía para Golpe siniestro en el rango 1, 2/2: -5 (45 -> 40). Tu ataque principal cuesta menos desde el nivel 10.", pt = "-3 de energia em Golpe Sinistro no grau 1, 2/2: -5 (45 -> 40). Seu ataque principal fica mais barato desde o nível 10.", ru = "-3 ед. энергии на «Коварный удар» на 1-м ранге, 2/2: -5 (45 -> 40). Основной прием дешевле с 10-го уровня." }
    },
    {
      key = "cdg",
      tree = 2,
      row = 1,
      col = 1,
      max = 3,
      name = { de = "Gnadenstoß", en = "Coup de Grace", fr = "Achèvement", es = "Golpe de gracia", pt = "Golpe de Misericórdia", ru = "Удар милосердия" },
      spell = 14162,
      note = { de = "+7/14/20 % Schaden für Ausweiden (3/3: +20 %). Beim Leveln endet fast jeder Kampf mit Ausweiden.", en = "+7/14/20% damage for Eviscerate (3/3: +20%). While levelling almost every fight ends with Eviscerate.", fr = "+7/14/20 % de dégâts pour Eviscération (3/3 : +20 %). En montée de niveau, presque chaque combat se termine par Eviscération.", es = "+7/14/20 % de daño para Eviscerar (3/3: +20 %). Al subir de nivel casi todos los combates terminan con Eviscerar.", pt = "+7/14/20% de dano em Eviscerar (3/3: +20%). Ao subir de nível quase todo combate termina com Eviscerar.", ru = "+7/14/20% к урону «Потрошение» (3/3: +20%). При прокачке почти каждый бой заканчивается «Потрошение»." }
    },
    {
      key = "defl",
      tree = 2,
      row = 2,
      col = 2,
      max = 3,
      name = { de = "Abwehr", en = "Deflection", fr = "Déviation", es = "Desvío", pt = "Deflexão", ru = "Отражение" },
      spell = 13713,
      note = { de = "+2 % Parierchance pro Rang (3/3: +6 %). Weniger Schaden beim Leveln und Voraussetzung für Riposte.", en = "+2% parry chance per rank (3/3: +6%). Less damage taken while levelling and required for Riposte.", fr = "+2 % de chances de parer par rang (3/3 : +6 %). Moins de dégâts subis et requis pour Riposte.", es = "+2 % de prob. de parar por rango (3/3: +6 %). Menos daño recibido y requisito de Estocada.", pt = "+2% de chance de aparar por grau (3/3: +6%). Menos dano sofrido e pré-requisito de Ripostar.", ru = "+2% к шансу парирования за ранг (3/3: +6%). Меньше получаемого урона, нужен для «Ответный удар»." }
    },
    {
      key = "prec",
      tree = 2,
      row = 2,
      col = 3,
      max = 3,
      name = { de = "Präzision", en = "Precision", fr = "Précision", es = "Precisión", pt = "Precisão", ru = "Точность" },
      spell = 13705,
      note = { de = "+1 % Trefferchance pro Rang (3/3: +3 %). In Forever zählt Trefferchance für alle Angriffe und auch für Gifte. Voraussetzung für Waffenexperte.", en = "+1% hit chance per rank (3/3: +3%). In Forever hit chance counts for every attack and for poisons too. Required for Weapon Expertise.", fr = "+1 % de chances de toucher par rang (3/3 : +3 %). Dans Forever, le toucher compte pour toutes les attaques et pour les poisons. Requis pour Expertise en armes.", es = "+1 % de prob. de golpe por rango (3/3: +3 %). En Forever el golpe cuenta para todos los ataques y también para los venenos. Requisito de Experiencia con armas.", pt = "+1% de chance de acerto por grau (3/3: +3%). No Forever o acerto vale para todos os ataques e também para venenos. Pré-requisito de Aptidão com Arma.", ru = "+1% к меткости за ранг (3/3: +3%). В Forever меткость влияет на все атаки и на яды. Нужен для «Оружейное мастерство»." }
    },
    {
      key = "rip",
      tree = 2,
      row = 3,
      col = 2,
      max = 1,
      name = { de = "Riposte", en = "Riposte", fr = "Riposte", es = "Estocada", pt = "Ripostar", ru = "Ответный удар" },
      spell = 14251,
      note = { de = "Nach einem Parieren: Schlag mit 150 % Waffenschaden, entwaffnet das Ziel 6 Sek. Kostet nur 10 Energie; jedes Mal drücken, wenn er aufleuchtet.", en = "After a parry: a strike for 150% weapon damage that disarms the target for 6 sec. Costs only 10 Energy; press it every time it lights up.", fr = "Après une parade : frappe à 150 % des dégâts de l’arme qui désarme la cible 6 s. Ne coûte que 10 points d’énergie ; utilisez-la à chaque fois qu’elle s’allume.", es = "Tras una parada: golpe del 150 % del daño del arma que desarma al objetivo 6 s. Solo cuesta 10 de energía; úsalo cada vez que se ilumine.", pt = "Após aparar: golpe de 150% do dano da arma que desarma o alvo por 6 s. Custa só 10 de energia; use sempre que acender.", ru = "После парирования: удар на 150% урона оружия, обезоруживает цель на 6 сек. Стоит всего 10 ед. энергии; жмите каждый раз, когда подсвечивается." }
    },
    {
      key = "end",
      tree = 2,
      row = 3,
      col = 1,
      max = 2,
      name = { de = "Durchhaltevermögen", en = "Endurance", fr = "Endurcissement", es = "Robustez", pt = "Resistência", ru = "Закалка" },
      spell = 13742,
      note = { de = "-30 % Abklingzeit für Sprinten und Entrinnen pro Rang (2/2: -60 %). Entrinnen steht damit in fast jedem schweren Kampf bereit.", en = "-30% cooldown on Sprint and Evasion per rank (2/2: -60%). Evasion is then ready for almost every hard fight.", fr = "-30 % de temps de recharge pour Sprint et Evasion par rang (2/2 : -60 %). Evasion est alors prêt pour presque chaque combat difficile.", es = "-30 % de reutilización de Correr y Evasión por rango (2/2: -60 %). Evasión estará listo en casi todos los combates difíciles.", pt = "-30% de recarga em Disparada e Evasão por grau (2/2: -60%). Evasão fica pronto em quase todo combate difícil.", ru = "-30% времени восстановления «Спринт» и «Ускользание» за ранг (2/2: -60%). «Ускользание» готово почти к каждому тяжелому бою." }
    },
    {
      key = "comp",
      tree = 2,
      row = 3,
      col = 4,
      max = 2,
      name = { de = "Gelassenheit", en = "Composure", fr = "Sang-froid", es = "Compostura", pt = "Compostura", ru = "Самообладание" },
      spell = 1329265,
      note = { de = "Bereitschaft spart pro Rang 5 Energie mehr (2/2: -20 statt -10 für die erste Fähigkeit nach voller Energie außerhalb des Kampfes). Jeder Kampf beginnt günstiger.", en = "Poised saves 5 more Energy per rank (2/2: -20 instead of -10 on the first ability after full Energy out of combat). Every fight starts cheaper.", fr = "En garde économise 5 points d’énergie de plus par rang (2/2 : -20 au lieu de -10 sur la première technique, énergie pleine hors combat). Chaque combat commence moins cher.", es = "Disposición ahorra 5 de energía más por rango (2/2: -20 en vez de -10 en la primera habilidad con energía llena fuera de combate). Cada combate empieza más barato.", pt = "Presteza economiza 5 de energia a mais por grau (2/2: -20 em vez de -10 na primeira habilidade com energia cheia fora de combate). Todo combate começa mais barato.", ru = "«Собранность» экономит еще 5 ед. энергии за ранг (2/2: -20 вместо -10 на первом приеме при полной энергии вне боя). Каждый бой начинается дешевле." }
    },
    {
      key = "fe",
      tree = 2,
      row = 4,
      col = 2,
      max = 1,
      name = { de = "Perfekte Ausführung", en = "Flawless Execution", fr = "Exécution parfaite", es = "Ejecución impecable", pt = "Execução Impecável", ru = "Безупречная расправа" },
      spell = 1310711,
      note = { de = "Ausweiden kostet 15 Energie weniger (35 -> 20). Mehr Energie für Finsterer Stoß, schnellere Kämpfe.", en = "Eviscerate costs 15 less Energy (35 -> 20). More Energy for Sinister Strike, faster fights.", fr = "Eviscération coûte 15 points d’énergie de moins (35 -> 20). Plus d’énergie pour Attaque pernicieuse, des combats plus courts.", es = "Eviscerar cuesta 15 de energía menos (35 -> 20). Más energía para Golpe siniestro y combates más rápidos.", pt = "Eviscerar custa 15 de energia a menos (35 -> 20). Mais energia para Golpe Sinistro e combates mais rápidos.", ru = "«Потрошение» стоит на 15 ед. энергии меньше (35 -> 20). Больше энергии для «Коварный удар», бои короче." }
    },
    {
      key = "aggr",
      tree = 2,
      row = 4,
      col = 4,
      max = 3,
      name = { de = "Aggression", en = "Aggression", fr = "Agressivité", es = "Agresión", pt = "Agressão", ru = "Агрессивность" },
      spell = 18427,
      note = { de = "+5 % Schaden für Finsterer Stoß und Ausweiden pro Rang (3/3: +15 %). Trifft genau deine beiden Hauptfähigkeiten.", en = "+5% damage for Sinister Strike and Eviscerate per rank (3/3: +15%). Boosts exactly your two main abilities.", fr = "+5 % de dégâts pour Attaque pernicieuse et Eviscération par rang (3/3 : +15 %). Renforce exactement vos deux techniques principales.", es = "+5 % de daño para Golpe siniestro y Eviscerar por rango (3/3: +15 %). Mejora justo tus dos habilidades principales.", pt = "+5% de dano em Golpe Sinistro e Eviscerar por grau (3/3: +15%). Reforça exatamente suas duas habilidades principais.", ru = "+5% к урону «Коварный удар» и «Потрошение» за ранг (3/3: +15%). Усиливает именно два ваших главных приема." }
    },
    {
      key = "bf",
      tree = 2,
      row = 5,
      col = 2,
      max = 1,
      name = { de = "Klingenwirbel", en = "Blade Flurry", fr = "Déluge de lames", es = "Ráfaga con espada", pt = "Rajada de Lâminas", ru = "Шквал клинков" },
      spell = 13877,
      note = { de = "15 Sek. +20 % Angriffstempo, deine Nahkampfangriffe treffen einen zweiten Gegner in der Nähe. Seit dem Hotfix vom 20. Nov. trifft auch Scharfe Klinge doppelt. Voraussetzung für Adrenalinrausch.", en = "15 sec of +20% attack speed, and your melee attacks hit a second nearby enemy. Since the 20 Nov hotfix Shank hits twice as well. Required for Adrenaline Rush.", fr = "15 s de +20 % de vitesse d’attaque, vos attaques de mêlée touchent un second ennemi proche. Depuis le correctif du 20 nov., Surin touche aussi deux cibles. Requis pour Poussée d'adrénaline.", es = "15 s de +20 % de velocidad de ataque y tus ataques cuerpo a cuerpo golpean a un segundo enemigo cercano. Desde la corrección del 20 de nov. Apuñalar también golpea dos veces. Requisito de Subidón de adrenalina.", pt = "15 s de +20% de velocidade de ataque, e seus ataques corpo a corpo atingem um segundo inimigo próximo. Desde a correção de 20 de nov. Estocar também acerta dois. Pré-requisito de Adrenalina.", ru = "15 сек. +20% к скорости атаки, ваши атаки ближнего боя поражают второго врага рядом. После исправления от 20 нояб. «Подлый удар» тоже бьет двоих. Нужен для «Выброс адреналина»." }
    },
    {
      key = "dws",
      tree = 2,
      row = 5,
      col = 1,
      max = 2,
      name = { de = "Beidhändigkeitsspezialisierung", en = "Dual Wield Specialization", fr = "Spécialisation Ambidextrie", es = "Especialización en doble empuñadura", pt = "Especialização em Duas Armas", ru = "Специализация на бое двумя оружиями" },
      spell = 13715,
      note = { de = "+25 % Schaden der Schildhandwaffe pro Rang (2/2: +50 %). Automatische Angriffe sind ein großer Teil deines Schadens.", en = "+25% off-hand weapon damage per rank (2/2: +50%). Auto attacks are a large part of your damage.", fr = "+25 % de dégâts de l’arme en main gauche par rang (2/2 : +50 %). Les attaques automatiques font une grande partie de vos dégâts.", es = "+25 % de daño del arma de la mano secundaria por rango (2/2: +50 %). Los ataques automáticos son gran parte de tu daño.", pt = "+25% de dano da arma da mão secundária por grau (2/2: +50%). Os ataques automáticos são grande parte do seu dano.", ru = "+25% к урону оружия в левой руке за ранг (2/2: +50%). Автоатаки — большая часть вашего урона." }
    },
    {
      key = "hs",
      tree = 2,
      row = 5,
      col = 3,
      max = 5,
      name = { de = "Niedermetzeln", en = "Hack and Slash", fr = "Taillader et trancher", es = "Cortar y rebanar", pt = "Carnificina", ru = "Руби, кромсай!" },
      spell = 13960,
      note = { de = "Bonus je Waffenart (5/5): Schwert/Axt 5 % Chance auf einen Extraangriff, Dolch/Faustwaffe +5 % kritische Trefferchance, Streitkolben ignoriert 15 % Rüstung. Ersetzt die alten Waffenspezialisierungen, jede Waffe passt.", en = "Bonus by weapon type (5/5): sword/axe 5% chance for an extra attack, dagger/fist +5% critical strike chance, mace ignores 15% armor. Replaces the old weapon specializations, so any weapon works.", fr = "Bonus selon l’arme (5/5) : épée/hache 5 % de chances d’attaque supplémentaire, dague/arme de pugilat +5 % de chances de coup critique, masse ignore 15 % de l’armure. Remplace les anciennes spécialisations, toute arme convient.", es = "Bonificación según el arma (5/5): espada/hacha 5 % de prob. de ataque adicional, daga/arma de puño +5 % de prob. de crítico, maza ignora el 15 % de la armadura. Sustituye a las antiguas especializaciones; sirve cualquier arma.", pt = "Bônus por tipo de arma (5/5): espada/machado 5% de chance de ataque extra, adaga/arma de punho +5% de chance de crítico, maça ignora 15% da armadura. Substitui as antigas especializações; qualquer arma serve.", ru = "Бонус по типу оружия (5/5): меч/топор — 5% шанс дополнительной атаки, кинжал/кистевое — +5% к шансу крит. удара, дробящее игнорирует 15% брони. Заменяет старые специализации, подходит любое оружие." }
    },
    {
      key = "fos",
      tree = 2,
      row = 6,
      col = 3,
      max = 5,
      name = { de = "Blitzender Stahl", en = "Flash of Steel", fr = "L’éclat de l’acier", es = "Destello de acero", pt = "Clarão de Aço", ru = "Блеск стали" },
      spell = 1329284,
      note = { de = "Scharfe Klinge gibt pro Rang 3 Energie mehr zurück und ist 0,4 Sek. früher bereit (5/5: +15 Energie, -2 Sek.). Ab Stufe 44 bringt Scharfe Klinge damit 40 Energie alle 8 Sek.", en = "Shank returns 3 more Energy per rank and is ready 0.4 sec sooner (5/5: +15 Energy, -2 sec). From level 44 Shank then returns 40 Energy every 8 sec.", fr = "Surin rend 3 points d’énergie de plus par rang et revient 0,4 s plus tôt (5/5 : +15 énergie, -2 s). Dès le niveau 44, Surin rend alors 40 points d’énergie toutes les 8 s.", es = "Apuñalar devuelve 3 de energía más por rango y está listo 0,4 s antes (5/5: +15 de energía, -2 s). Desde el nivel 44 Apuñalar devuelve 40 de energía cada 8 s.", pt = "Estocar devolve 3 de energia a mais por grau e fica pronto 0,4 s antes (5/5: +15 de energia, -2 s). A partir do nível 44 Estocar devolve 40 de energia a cada 8 s.", ru = "«Подлый удар» возвращает на 3 ед. энергии больше за ранг и готов на 0,4 сек. раньше (5/5: +15 энергии, -2 сек.). С 44-го уровня «Подлый удар» дает 40 энергии каждые 8 сек." }
    },
    {
      key = "ar",
      tree = 2,
      row = 7,
      col = 2,
      max = 1,
      name = { de = "Adrenalinrausch", en = "Adrenaline Rush", fr = "Poussée d'adrénaline", es = "Subidón de adrenalina", pt = "Adrenalina", ru = "Выброс адреналина" },
      spell = 13750,
      note = { de = "15 Sek. doppelte Energieregeneration, 5 Min. Abklingzeit. Dein stärkster Knopf für schwere Gegner und viele Gegner zugleich, am besten mit Klingenwirbel.", en = "15 sec of doubled Energy regeneration, 5 min cooldown. Your strongest button for hard enemies and big pulls, best together with Blade Flurry.", fr = "15 s de régénération d’énergie doublée, 5 min de recharge. Votre meilleur bouton contre les ennemis coriaces et les groupes, idéalement avec Déluge de lames.", es = "15 s de regeneración de energía doble, 5 min de reutilización. Tu mejor botón contra enemigos duros y grupos, mejor junto a Ráfaga con espada.", pt = "15 s de regeneração de energia dobrada, 5 min de recarga. Seu melhor botão contra inimigos difíceis e grupos, melhor junto de Rajada de Lâminas.", ru = "15 сек. двойного восполнения энергии, восстановление 5 мин. Ваша сильнейшая кнопка против трудных врагов и групп, лучше вместе с «Шквал клинков»." }
    },
    {
      key = "we",
      tree = 2,
      row = 4,
      col = 3,
      max = 2,
      name = { de = "Waffenexperte", en = "Weapon Expertise", fr = "Expertise en armes", es = "Experiencia con armas", pt = "Aptidão com Arma", ru = "Оружейное мастерство" },
      spell = 30919,
      note = { de = "-1 % Chance pro Rang, dass deine Angriffe ausgewichen oder pariert werden (2/2: -2 %). Am Ende des Kampf-Baums, wichtig für Dungeons und Bosse.", en = "-1% chance per rank for your attacks to be dodged or parried (2/2: -2%). The last Combat points, important for dungeons and bosses.", fr = "-1 % de chances par rang que vos attaques soient esquivées ou parées (2/2 : -2 %). Derniers points en Combat, importants en donjon et contre les boss.", es = "-1 % de prob. por rango de que esquiven o paren tus ataques (2/2: -2 %). Últimos puntos de Combate, importantes en mazmorras y jefes.", pt = "-1% de chance por grau de seus ataques serem esquivados ou aparados (2/2: -2%). Últimos pontos de Combate, importantes em masmorras e chefes.", ru = "-1% за ранг к шансу, что от ваших атак уклонятся или парируют (2/2: -2%). Последние очки в «Бое», важны для подземелий и боссов." }
    },
    {
      key = "mal",
      tree = 1,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Tücke", en = "Malice", fr = "Malice", es = "Maldad", pt = "Malícia", ru = "Злоба" },
      spell = 14138,
      note = { de = "+1 % kritische Trefferchance für alle Angriffe und Gifte pro Rang (5/5: +5 %).", en = "+1% critical strike chance for all attacks and poisons per rank (5/5: +5%).", fr = "+1 % de chances de coup critique pour toutes les attaques et les poisons par rang (5/5 : +5 %).", es = "+1 % de prob. de crítico para todos los ataques y venenos por rango (5/5: +5 %).", pt = "+1% de chance de crítico para todos os ataques e venenos por grau (5/5: +5%).", ru = "+1% к шансу крит. удара для всех атак и ядов за ранг (5/5: +5%)." }
    },
    {
      key = "ruth",
      tree = 1,
      row = 2,
      col = 1,
      max = 3,
      name = { de = "Skrupellosigkeit", en = "Ruthlessness", fr = "Némésis", es = "Crueldad", pt = "Malevolência", ru = "Жестокость" },
      spell = 14156,
      note = { de = "20 % Chance pro Rang, dass ein Finishing Move 1 Combopunkt auf das Ziel legt (3/3: 60 %). Der nächste Gegner startet oft mit einem Punkt.", en = "20% chance per rank that a finishing move adds 1 combo point to the target (3/3: 60%). The next enemy often starts with a point.", fr = "20 % de chances par rang qu’un coup de grâce ajoute 1 point de combo à la cible (3/3 : 60 %). L’ennemi suivant commence souvent avec un point.", es = "20 % de prob. por rango de que un remate añada 1 punto de combo al objetivo (3/3: 60 %). El siguiente enemigo suele empezar con un punto.", pt = "20% de chance por grau de um finalizador adicionar 1 ponto de combo ao alvo (3/3: 60%). O próximo inimigo costuma começar com um ponto.", ru = "20% шанс за ранг, что добивающий прием добавит 1 прием в серии (3/3: 60%). Следующий враг часто начинается с очка." }
    },
    {
      key = "isnd",
      tree = 1,
      row = 2,
      col = 4,
      max = 3,
      name = { de = "Verbessertes Zerhäckseln", en = "Improved Slice and Dice", fr = "Débiter amélioré", es = "Hacer picadillo mejorado", pt = "Retalhar Aprimorado", ru = "Улучшенная мясорубка" },
      spell = 14165,
      note = { de = "+15 % Dauer für Zerhäckseln pro Rang (3/3: +45 %). Weniger Energie für das Auffrischen in langen Kämpfen.", en = "+15% duration for Slice and Dice per rank (3/3: +45%). Less Energy spent refreshing it in long fights.", fr = "+15 % de durée pour Débiter par rang (3/3 : +45 %). Moins d’énergie pour le renouveler dans les longs combats.", es = "+15 % de duración de Hacer picadillo por rango (3/3: +45 %). Menos energía para renovarlo en combates largos.", pt = "+15% de duração de Retalhar por grau (3/3: +45%). Menos energia para renová-lo em combates longos.", ru = "+15% к длительности «Мясорубка» за ранг (3/3: +45%). Меньше энергии на обновление в долгих боях." }
    },
    {
      key = "leth",
      tree = 1,
      row = 3,
      col = 3,
      max = 2,
      name = { de = "Tödlichkeit", en = "Lethality", fr = "Mortalité", es = "Letalidad", pt = "Letalidade", ru = "Смертоносность" },
      spell = 14128,
      note = { de = "+10 % Bonusschaden kritischer Treffer für Finsterer Stoß und andere Combo-Angriffe pro Rang (2/2: +20 %). Braucht Tücke 5/5.", en = "+10% critical strike damage bonus for Sinister Strike and other combo attacks per rank (2/2: +20%). Needs Malice 5/5.", fr = "+10 % de bonus aux dégâts critiques de Attaque pernicieuse et d’autres attaques de combo par rang (2/2 : +20 %). Nécessite Malice 5/5.", es = "+10 % de bonificación al daño crítico de Golpe siniestro y otros ataques de combo por rango (2/2: +20 %). Requiere Maldad 5/5.", pt = "+10% de bônus de dano crítico em Golpe Sinistro e outros ataques de combo por grau (2/2: +20%). Exige Malícia 5/5.", ru = "+10% к урону критических ударов «Коварный удар» и других приемов серии за ранг (2/2: +20%). Нужно «Злоба» 5/5." }
    },
    {
      key = "vig",
      tree = 1,
      row = 3,
      col = 1,
      max = 2,
      name = { de = "Lebenskraft", en = "Vigor", fr = "Vigueur", es = "Vigor", pt = "Viril", ru = "Неутомимость" },
      spell = 14983,
      note = { de = "+5 maximale Energie pro Rang (2/2: +10). Mehr Puffer für Adrenalinrausch und den Kampfbeginn.", en = "+5 maximum Energy per rank (2/2: +10). More room for Adrenaline Rush and the start of a fight.", fr = "+5 points d’énergie maximum par rang (2/2 : +10). Plus de marge pour Poussée d'adrénaline et le début du combat.", es = "+5 de energía máxima por rango (2/2: +10). Más margen para Subidón de adrenalina y el inicio del combate.", pt = "+5 de energia máxima por grau (2/2: +10). Mais margem para Adrenalina e o início do combate.", ru = "+5 к максимуму энергии за ранг (2/2: +10). Больше запаса для «Выброс адреналина» и начала боя." }
    }
  },
  talentOrder = { "es", "es", "cdg", "cdg", "cdg", "defl", "defl", "defl", "prec", "prec", "rip", "prec", "end", "end", "comp", "fe", "aggr", "aggr", "aggr", "comp", "bf", "dws", "dws", "hs", "hs", "hs", "hs", "hs", "fos", "fos", "ar", "fos", "fos", "fos", "we", "we", "mal", "mal", "mal", "mal", "mal", "ruth", "ruth", "ruth", "isnd", "isnd", "isnd", "leth", "leth", "vig", "vig" },
  trainer = {
    {
      level = 1,
      items = {
        {
          ["do"] = "learn",
          spells = { 2098 }
        },
        {
          ["do"] = "learn",
          spells = { 1752 }
        },
        {
          ["do"] = "learn",
          spells = { 1784 }
        },
        {
          ["do"] = "info",
          note = { de = "Der erste Schurkenlehrer in Shadowglen (Teldrassil) lehrt nur bis Stufe 6; die erste Quest am Start führt dich zu ihm. Danach findest du Schurkenlehrer in Dolanaar und in der Enklave des Cenarius in Darnassus.", en = "The first rogue trainer in Shadowglen (Teldrassil) only teaches up to level 6; the first quest at the start leads you there. After that, rogue trainers are in Dolanaar and in the Cenarion Enclave in Darnassus.", fr = "Le premier maître voleur de Sombrevallon (Teldrassil) n’enseigne que jusqu’au niveau 6 ; la première quête du départ vous y mène. Ensuite, les maîtres voleurs sont à Dolanaar et dans l’Enclave cénarienne à Darnassus.", es = "El primer instructor de pícaros de Cañada Umbría (Teldrassil) solo enseña hasta el nivel 6; la primera misión del inicio te lleva hasta allí. Después hay instructores de pícaros en Dolanaar y en el Enclave Cenarion de Darnassus.", pt = "O primeiro instrutor de ladinos em Umbravale (Teldrassil) só ensina até o nível 6; a primeira missão do início leva você até lá. Depois há instrutores de ladinos em Dolanaar e no Enclave Cenariano em Darnassus.", ru = "Первый учитель разбойников в Тенистой долине (Тельдрассил) учит только до 6-го уровня; к нему ведет первое задание. Дальше учителя разбойников есть в Доланааре и в Анклаве Кенария в Дарнасс." },
          races = { "NIGHTELF" }
        }
      }
    },
    {
      level = 4,
      items = {
        {
          ["do"] = "learn",
          spells = { 53 }
        },
        {
          ["do"] = "learn",
          spells = { 921 }
        }
      }
    },
    {
      level = 6,
      items = {
        {
          ["do"] = "learn",
          spells = { 1776 }
        },
        {
          ["do"] = "learn",
          spells = { 1757 }
        }
      }
    },
    {
      level = 8,
      items = {
        {
          ["do"] = "learn",
          spells = { 5277 }
        },
        {
          ["do"] = "learn",
          spells = { 6760 }
        }
      }
    },
    {
      level = 10,
      items = {
        {
          ["do"] = "learn",
          spells = { 6770 }
        },
        {
          ["do"] = "learn",
          spells = { 5171 }
        },
        {
          ["do"] = "learn",
          spells = { 2983 }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest für Nachtelfen: Jannok Breezesong, der Schurkenlehrer in Dolanaar, schickt dich zu Syurna nach Darnassus („The Apple Falls“). In ihrer Folgequest „Destiny Calls“ stiehlst du Sethir the Ancient (Nordwesten von Teldrassil) mit Verstohlenheit und Taschendiebstahl sein Tagebuch. Belohnung ist Klinge der Geschicklichkeit. Am leichtesten mit Stufe 11–12. Quest- und NPC-Namen englisch.", en = "Night Elf class quest: Jannok Breezesong, the rogue trainer in Dolanaar, sends you to Syurna in Darnassus (“The Apple Falls”). In her follow-up “Destiny Calls” you steal Sethir the Ancient's journal (north-west Teldrassil) with Stealth and Pick Pocket. The reward is Blade of Cunning. Easiest at level 11–12.", fr = "Quête de classe des elfes de la nuit : Jannok Breezesong, le maître voleur de Dolanaar, vous envoie voir Syurna à Darnassus (« The Apple Falls »). Dans la suite, « Destiny Calls », volez le journal de Sethir the Ancient (nord-ouest de Teldrassil) avec Camouflage et Vol à la tire. Récompense : Lame de malice. Plus facile au niveau 11–12. Noms de quête et de PNJ en anglais.", es = "Misión de clase de los elfos de la noche: Jannok Breezesong, el instructor de pícaros de Dolanaar, te envía con Syurna a Darnassus («The Apple Falls»). En la continuación, «Destiny Calls», robas el diario de Sethir the Ancient (noroeste de Teldrassil) con Sigilo y Robar. Recompensa: Hoja de Astucia. Más fácil a nivel 11–12. Nombres de misión y PNJ en inglés.", pt = "Missão de classe dos elfos noturnos: Jannok Breezesong, o instrutor de ladinos em Dolanaar, manda você até Syurna em Darnassus (“The Apple Falls”). Na continuação, “Destiny Calls”, você rouba o diário de Sethir the Ancient (noroeste de Teldrassil) com Furtividade e Bater Carteira. Recompensa: Lâmina da Astúcia. Mais fácil no nível 11–12. Nomes de missão e PNJ em inglês.", ru = "Классовое задание ночных эльфов: Jannok Breezesong, учитель разбойников в Доланааре, отправляет вас к Syurna в Дарнасс («The Apple Falls»). В продолжении, «Destiny Calls», украдите дневник у Sethir the Ancient (северо-запад Тельдрассил) с помощью «Незаметность» и «Обшаривание карманов». Награда — «Клинок хитрости». Проще всего на 11–12-м уровне. Названия заданий и имена НИП на английском." },
          races = { "NIGHTELF" }
        },
        {
          ["do"] = "info",
          note = { de = "Ab 10 kannst du zwei Waffen tragen. Weitere Waffenarten lernst du beim Waffenmeister: Faustwaffen in Darnassus, Einhand-Äxte in Ironforge, Schwerter in Sturmwind. Einhand-Äxte sind für Schurken neu.", en = "From 10 you can wield two weapons. Weapon masters teach more weapon types: fist weapons in Darnassus, one-handed axes in Ironforge, swords in Stormwind City. One-handed axes are new for rogues.", fr = "Dès 10, vous pouvez porter deux armes. Les maîtres d’armes enseignent d’autres types d’armes : armes de pugilat à Darnassus, haches à une main à Forgefer, épées à Hurlevent. Les haches à une main sont nouvelles pour les voleurs.", es = "Desde el 10 puedes llevar dos armas. Los maestros de armas enseñan más tipos: armas de puño en Darnassus, hachas de una mano en Forjaz y espadas en Ciudad de Ventormenta. Las hachas de una mano son nuevas para los pícaros.", pt = "A partir do 10 você pode usar duas armas. Os mestres de armas ensinam outros tipos: armas de punho em Darnassus, machados de uma mão em Altaforja e espadas em Ventobravo. Machados de uma mão são novidade para ladinos.", ru = "С 10-го уровня можно носить два оружия. Мастера оружия учат другим типам: кистевому оружию в Дарнасс, одноручным топорам в Стальгорн, мечам в Штормград. Одноручные топоры для разбойников в новинку." },
          races = { "NIGHTELF" }
        }
      }
    },
    {
      level = 12,
      items = {
        {
          ["do"] = "optional",
          spells = { 2589 },
          note = { de = "Braucht einen Dolch in der Waffenhand. Dieser Pfad kämpft mit Schwert oder Axt über Finsterer Stoß; lernen, wenn du auf Dolche wechselst.", en = "Needs a dagger in the main hand. This path fights with a sword or axe through Sinister Strike; learn it if you switch to daggers.", fr = "Nécessite une dague en main droite. Cette voie se joue à l’épée ou à la hache avec Attaque pernicieuse ; à apprendre si vous passez aux dagues.", es = "Requiere una daga en la mano principal. Esta ruta lucha con espada o hacha mediante Golpe siniestro; apréndelo si cambias a dagas.", pt = "Exige uma adaga na mão principal. Esta rota luta com espada ou machado usando Golpe Sinistro; aprenda se mudar para adagas.", ru = "Нужен кинжал в правой руке. Этот путь строится на мече или топоре и приеме «Коварный удар»; изучайте, если перейдете на кинжалы." }
        },
        {
          ["do"] = "learn",
          spells = { 1766 }
        }
      }
    },
    {
      level = 14,
      items = {
        {
          ["do"] = "optional",
          spells = { 8647 },
          note = { de = "Senkt die Rüstung des Ziels stark, kostet aber deine Combopunkte. Allein lohnt Ausweiden mehr; in Gruppen und Schlachtzügen nach Absprache.", en = "Lowers the target's armor a lot, but costs your combo points. Solo Eviscerate is worth more; in groups and raids use it when agreed.", fr = "Réduit fortement l’armure de la cible, mais consomme vos points de combo. En solo, Eviscération rapporte plus ; en groupe et en raid, selon accord.", es = "Reduce mucho la armadura del objetivo, pero gasta tus puntos de combo. En solitario rinde más Eviscerar; en grupo y banda, según lo acordado.", pt = "Reduz muito a armadura do alvo, mas gasta seus pontos de combo. Sozinho, Eviscerar rende mais; em grupo e raide, conforme combinado.", ru = "Сильно снижает броню цели, но тратит приемы в серии. В одиночку выгоднее «Потрошение»; в группе и рейде — по договоренности." }
        },
        {
          ["do"] = "learn",
          spells = { 703 }
        },
        {
          ["do"] = "learn",
          spells = { 1758 }
        }
      }
    },
    {
      level = 16,
      items = {
        {
          ["do"] = "learn",
          spells = { 6761 }
        },
        {
          ["do"] = "optional",
          spells = { 1966 },
          note = { de = "Senkt deine Bedrohung, in Forever deutlich stärker als in Classic. Allein unnötig; für Dungeons und Schlachtzüge lernen.", en = "Lowers your threat, much more in Forever than in Classic. Not needed solo; learn it for dungeons and raids.", fr = "Réduit votre menace, bien plus dans Forever que dans Classic. Inutile en solo ; à apprendre pour les donjons et raids.", es = "Reduce tu amenaza, mucho más en Forever que en Classic. Innecesario en solitario; apréndelo para mazmorras y bandas.", pt = "Reduz sua ameaça, bem mais no Forever do que no Classic. Desnecessário sozinho; aprenda para masmorras e raides.", ru = "Снижает угрозу, в Forever гораздо сильнее, чем в Classic. В одиночку не нужно; изучайте для подземелий и рейдов." }
        },
        {
          ["do"] = "info",
          note = { de = "Schloss knacken beim Lehrer lernen. Die Klassenquest „Redridge Rendezvous“ beginnt bei Renzik „The Shiv“ in Sturmwind und führt zu Lucius nach Seenhain (Rotkammgebirge); für „Alther's Mill“ gibt er dir Diebeswerkzeug. Nachtelfen schickt Jannok Breezesong in Dolanaar ab 16 über Erion Shadewhisper (Darnassus) zu Renzik. In der Mühle stehen Übungskisten für Schloss knacken. Für die Gift-Quest auf 20 nennt Icy Veins 75 Punkte, Warcraft Tavern 80 (zu prüfen). Quest- und NPC-Namen englisch.", en = "Learn Pick Lock at the trainer. The class quest “Redridge Rendezvous” starts with Renzik “The Shiv” in Stormwind City and leads to Lucius in Lakeshire (Redridge Mountains); for “Alther's Mill” he gives you Thieves' Tools. Night Elves are sent there from 16 by Jannok Breezesong in Dolanaar, via Erion Shadewhisper (Darnassus). The mill has practice lockboxes for Pick Lock. For the poison quest at 20 Icy Veins names 75 skill, Warcraft Tavern 80 (to be checked).", fr = "Apprenez Crochetage chez le maître. La quête de classe « Redridge Rendezvous » commence auprès de Renzik « The Shiv » à Hurlevent et mène à Lucius à Comté-du-Lac (Les Carmines) ; pour « Alther's Mill », il vous remet Outils de voleur. Les elfes de la nuit y sont envoyés dès 16 par Jannok Breezesong (Dolanaar), via Erion Shadewhisper (Darnassus). Le moulin contient des coffres d’entraînement pour Crochetage. Pour la quête des poisons au niveau 20, Icy Veins indique 75 points, Warcraft Tavern 80 (à vérifier). Noms de quête et de PNJ en anglais.", es = "Aprende Ganzúa con el instructor. La misión de clase «Redridge Rendezvous» empieza con Renzik «The Shiv» en Ciudad de Ventormenta y lleva hasta Lucius en Villa del Lago (Montañas Crestagrana); para «Alther's Mill» te da Herramientas de ladrón. A los elfos de la noche los envía desde el 16 Jannok Breezesong (Dolanaar), pasando por Erion Shadewhisper (Darnassus). En el molino hay cofres de práctica para Ganzúa. Para la misión de venenos del nivel 20, Icy Veins indica 75 puntos y Warcraft Tavern 80 (por comprobar). Nombres de misión y PNJ en inglés.", pt = "Aprenda Abrir Fechadura com o instrutor. A missão de classe “Redridge Rendezvous” começa com Renzik “The Shiv” em Ventobravo e leva até Lucius em Vila Plácida (Montanhas Cristarrubra); para “Alther's Mill” ele entrega Ferramentas de Ladrões. Elfos noturnos são enviados a partir do 16 por Jannok Breezesong (Dolanaar), passando por Erion Shadewhisper (Darnassus). No moinho há cofres de treino para Abrir Fechadura. Para a missão de venenos do nível 20, Icy Veins indica 75 pontos e Warcraft Tavern 80 (a verificar). Nomes de missão e PNJ em inglês.", ru = "Изучите «Взлом замка» у учителя. Классовое задание «Redridge Rendezvous» начинается у Renzik «The Shiv» в Штормград и ведет к Lucius в Приозерье (Красногорье); для «Alther's Mill» он выдает «Отмычки». Ночных эльфов с 16-го уровня отправляет туда Jannok Breezesong (Доланаар) через Erion Shadewhisper (Дарнасс). На мельнице стоят тренировочные сундуки для «Взлома замка». Для задания на яды на 20-м Icy Veins называет 75 очков навыка, Warcraft Tavern — 80 (требует проверки). Названия заданий и имена НИП на английском." }
        }
      }
    },
    {
      level = 18,
      items = {
        {
          ["do"] = "optional",
          spells = { 8676 },
          note = { de = "Nur aus Verstohlenheit und nur mit Dolch in der Waffenhand. Mit Schwert oder Axt eröffnest du mit Erdrosseln oder Fieser Trick.", en = "Only from Stealth and only with a dagger in the main hand. With a sword or axe you open with Garrote or Cheap Shot.", fr = "Uniquement depuis Camouflage et avec une dague en main droite. À l’épée ou à la hache, ouvrez avec Garrot ou Coup bas.", es = "Solo desde Sigilo y solo con una daga en la mano principal. Con espada o hacha abre con Garrote o Golpe bajo.", pt = "Só a partir de Furtividade e só com adaga na mão principal. Com espada ou machado, abra com Garrote ou Golpe Baixo.", ru = "Только из «Незаметность» и только с кинжалом в правой руке. С мечом или топором начинайте с «Гаррота» или «Подлый трюк»." }
        },
        {
          ["do"] = "learn",
          spells = { 1777 }
        },
        {
          ["do"] = "learn",
          spells = { 1328825 }
        }
      }
    },
    {
      level = 20,
      items = {
        {
          ["do"] = "optional",
          spells = { 2590 },
          note = { de = "Braucht einen Dolch in der Waffenhand. Dieser Pfad kämpft mit Schwert oder Axt über Finsterer Stoß; lernen, wenn du auf Dolche wechselst.", en = "Needs a dagger in the main hand. This path fights with a sword or axe through Sinister Strike; learn it if you switch to daggers.", fr = "Nécessite une dague en main droite. Cette voie se joue à l’épée ou à la hache avec Attaque pernicieuse ; à apprendre si vous passez aux dagues.", es = "Requiere una daga en la mano principal. Esta ruta lucha con espada o hacha mediante Golpe siniestro; apréndelo si cambias a dagas.", pt = "Exige uma adaga na mão principal. Esta rota luta com espada ou machado usando Golpe Sinistro; aprenda se mudar para adagas.", ru = "Нужен кинжал в правой руке. Этот путь строится на мече или топоре и приеме «Коварный удар»; изучайте, если перейдете на кинжалы." }
        },
        {
          ["do"] = "learn",
          spells = { 3420 }
        },
        {
          ["do"] = "info",
          note = { de = "Sofort wirkendes Gift lernst du über eine Klassenquest, nicht beim Lehrer. Du bekommst es mit Gifte aus der Klassenquest auf Stufe 20.", en = "Instant Poison is learned from a class quest, not from the trainer. You get it together with Poisons from the class quest at level 20.", fr = "Poison instantané s’apprend par une quête de classe, pas auprès du maître. Vous l’obtenez avec Poisons grâce à la quête de classe du niveau 20.", es = "Veneno instantáneo se aprende con una misión de clase, no con el instructor. Lo obtienes junto con Venenos en la misión de clase de nivel 20.", pt = "Veneno Instantâneo é aprendido em uma missão de classe, não com o instrutor. Você o recebe junto com Venenos na missão de classe do nível 20.", ru = "Быстродействующий яд изучается в классовом задании, а не у учителя. Вы получаете его вместе с навыком «Яды» за классовое задание на 20-м уровне." }
        },
        {
          ["do"] = "optional",
          spells = { 1943 },
          note = { de = "Blutung über Zeit. Beim Leveln sterben Gegner schneller durch Ausweiden; lohnt sich gegen Elitegegner und Bosse mit viel Gesundheit.", en = "A bleed over time. While levelling enemies die faster to Eviscerate; worth it against elites and bosses with lots of health.", fr = "Saignement dans la durée. En montée de niveau, Eviscération tue plus vite ; utile contre les élites et les boss très résistants.", es = "Sangrado con el tiempo. Al subir de nivel Eviscerar mata antes; vale la pena contra élites y jefes con mucha salud.", pt = "Sangramento ao longo do tempo. Ao subir de nível Eviscerar mata mais rápido; vale contra elites e chefes com muita vida.", ru = "Кровотечение со временем. При прокачке «Потрошение» убивает быстрее; полезно против элиты и боссов с большим запасом здоровья." }
        },
        {
          ["do"] = "learn",
          spells = { 1785 }
        },
        {
          ["do"] = "info",
          note = { de = "Gift-Quest: Mathias Shaw in Sturmwind schickt dich zu Agent Kearnen nach Westfall („Klaven's Tower“). Den Turmschlüssel holst du mit Taschendiebstahl, die Truhe im Turm öffnest du mit Schloss knacken; Kopfnuss hilft gegen Klaven Mortwake. Belohnung: Gifte, Sofort wirkendes Gift und das Rezept für Disteltee. Giftzutaten verkaufen Händler für Gifte; seit dem 25. Nov. sind Gifte vorübergehend seelengebunden. Quest- und NPC-Namen englisch.", en = "Poison quest: Mathias Shaw in Stormwind City sends you to Agent Kearnen in Westfall (“Klaven's Tower”). You get the tower key with Pick Pocket and open the chest in the tower with Pick Lock; Sap helps against Klaven Mortwake. Reward: Poisons, Instant Poison and the recipe for Thistle Tea. Poison reagents are sold by poison vendors; since 25 Nov poisons are temporarily bind on pickup.", fr = "Quête des poisons : Mathias Shaw à Hurlevent vous envoie voir Agent Kearnen en Marche de l'Ouest (Westfall) (« Klaven's Tower »). Obtenez la clé de la tour avec Vol à la tire et ouvrez le coffre de la tour avec Crochetage ; Assommer aide contre Klaven Mortwake. Récompense : Poisons, Poison instantané et la recette de Thé de chardon. Les composants sont vendus par les marchands de poisons ; depuis le 25 nov., les poisons sont temporairement liés quand ramassés. Noms de quête et de PNJ en anglais.", es = "Misión de venenos: Mathias Shaw en Ciudad de Ventormenta te envía con Agent Kearnen a Páramos de Poniente («Klaven's Tower»). La llave de la torre la consigues con Robar y el cofre de la torre lo abres con Ganzúa; Zapar ayuda contra Klaven Mortwake. Recompensa: Venenos, Veneno instantáneo y la receta de Té de cardo. Los componentes los venden los vendedores de venenos; desde el 25 de nov. los venenos se ligan al recogerlos de forma temporal. Nombres de misión y PNJ en inglés.", pt = "Missão de venenos: Mathias Shaw em Ventobravo manda você até Agent Kearnen em Cerro Oeste (“Klaven's Tower”). A chave da torre vem com Bater Carteira e o baú da torre se abre com Abrir Fechadura; Aturdir ajuda contra Klaven Mortwake. Recompensa: Venenos, Veneno Instantâneo e a receita de Chá de Cardo. Os reagentes são vendidos por vendedores de venenos; desde 25 de nov. os venenos estão temporariamente vinculados ao coletar. Nomes de missão e PNJ em inglês.", ru = "Задание на яды: Mathias Shaw в Штормград отправляет вас к Agent Kearnen в Западный Край («Klaven's Tower»). Ключ от башни добудьте с помощью «Обшаривание карманов», сундук в башне откройте «Взломом замка»; против Klaven Mortwake поможет «Ошеломление». Награда: «Яды», «Быстродействующий яд» и рецепт «Артишоковый чай». Реагенты продают торговцы ядами; с 25 нояб. яды временно становятся персональными при поднятии. Названия заданий и имена НИП на английском." }
        }
      }
    },
    {
      level = 22,
      items = {
        {
          ["do"] = "optional",
          spells = { 1725 },
          note = { de = "Lenkt Gegner ab, damit du in Verstohlenheit vorbeikommst oder hinter sie gelangst. Nützlich für Quests in vollen Lagern, sonst entbehrlich.", en = "Distracts enemies so you can slip past in Stealth or get behind them. Handy for quests in crowded camps, otherwise optional.", fr = "Détourne l’attention des ennemis pour passer en Camouflage ou se placer derrière eux. Pratique dans les camps bondés, sinon facultatif.", es = "Distrae a los enemigos para pasar en Sigilo o colocarte detrás. Útil en campamentos llenos; si no, prescindible.", pt = "Distrai inimigos para passar em Furtividade ou ficar atrás deles. Útil em acampamentos cheios; fora isso, dispensável.", ru = "Отвлекает врагов, чтобы пройти в «Незаметность» или зайти им за спину. Полезно в людных лагерях, иначе необязательно." }
        },
        {
          ["do"] = "learn",
          spells = { 8631 }
        },
        {
          ["do"] = "learn",
          spells = { 1759 }
        },
        {
          ["do"] = "learn",
          spells = { 1856 }
        }
      }
    },
    {
      level = 24,
      items = {
        {
          ["do"] = "optional",
          spells = { 2836 },
          note = { de = "Zeigt Fallen. Nur in wenigen Dungeons wichtig.", en = "Shows traps. Only matters in a few dungeons.", fr = "Révèle les pièges. Utile seulement dans quelques donjons.", es = "Muestra trampas. Solo importa en pocas mazmorras.", pt = "Mostra armadilhas. Só importa em poucas masmorras.", ru = "Показывает ловушки. Важно лишь в немногих подземельях." }
        },
        {
          ["do"] = "learn",
          spells = { 6762 }
        },
        {
          ["do"] = "optional",
          spells = { 5763 },
          note = { de = "Verlangsamt das Zaubern des Ziels. Vor allem gegen Spieler; beim Leveln bringt Sofort wirkendes Gift mehr.", en = "Slows the target's casting. Mainly against players; while levelling Instant Poison does more.", fr = "Ralentit les incantations de la cible. Surtout contre les joueurs ; en montée de niveau, Poison instantané rapporte plus.", es = "Ralentiza el lanzamiento de hechizos del objetivo. Sobre todo contra jugadores; al subir de nivel Veneno instantáneo rinde más.", pt = "Retarda a conjuração do alvo. Principalmente contra jogadores; ao subir de nível Veneno Instantâneo rende mais.", ru = "Замедляет произнесение заклинаний цели. В основном против игроков; при прокачке «Быстродействующий яд» полезнее." }
        },
        {
          ["do"] = "learn",
          spells = { 1329283 }
        },
        {
          ["do"] = "info",
          note = { de = "Ab 24 gibt dir Mathias Shaw in Sturmwind den Brief für „The Manor, Ravenholdt“: Bring das Siegel zu Fahrad im Ravenholdt-Anwesen (Alteracgebirge). Dort beginnen weitere Klassenquests, darunter neue aus Forever wie „Syndicate Sabotage“. Quest- und NPC-Namen englisch.", en = "From 24 Mathias Shaw in Stormwind City gives you the letter for “The Manor, Ravenholdt”: take the seal to Fahrad at Ravenholdt Manor (Alterac Mountains). More class quests start there, including new Forever ones such as “Syndicate Sabotage”.", fr = "Dès 24, Mathias Shaw à Hurlevent vous remet la lettre pour « The Manor, Ravenholdt » : apportez le sceau à Fahrad au Manoir de Ravenholdt (Montagnes d'Alterac). D’autres quêtes de classe y commencent, dont de nouvelles de Forever comme « Syndicate Sabotage ». Noms de quête et de PNJ en anglais.", es = "Desde el 24, Mathias Shaw en Ciudad de Ventormenta te da la carta de «The Manor, Ravenholdt»: lleva el sello a Fahrad en la Mansión Ravenholdt (Montañas de Alterac). Allí empiezan más misiones de clase, entre ellas nuevas de Forever como «Syndicate Sabotage». Nombres de misión y PNJ en inglés.", pt = "A partir do 24, Mathias Shaw em Ventobravo entrega a carta de “The Manor, Ravenholdt”: leve o selo a Fahrad na Mansão de Corvoforte (Montanhas de Alterac). Lá começam outras missões de classe, inclusive novas do Forever como “Syndicate Sabotage”. Nomes de missão e PNJ em inglês.", ru = "С 24-го уровня Mathias Shaw в Штормград дает письмо для «The Manor, Ravenholdt»: отнесите печать Fahrad в Поместье Черного Ворона (Альтеракские горы). Там начинаются новые классовые задания, в том числе новые для Forever, например «Syndicate Sabotage». Названия заданий и имена НИП на английском." }
        }
      }
    },
    {
      level = 26,
      items = {
        {
          ["do"] = "optional",
          spells = { 8724 },
          note = { de = "Nur aus Verstohlenheit und nur mit Dolch in der Waffenhand. Mit Schwert oder Axt eröffnest du mit Erdrosseln oder Fieser Trick.", en = "Only from Stealth and only with a dagger in the main hand. With a sword or axe you open with Garrote or Cheap Shot.", fr = "Uniquement depuis Camouflage et avec une dague en main droite. À l’épée ou à la hache, ouvrez avec Garrot ou Coup bas.", es = "Solo desde Sigilo y solo con una daga en la mano principal. Con espada o hacha abre con Garrote o Golpe bajo.", pt = "Só a partir de Furtividade e só com adaga na mão principal. Com espada ou machado, abra com Garrote ou Golpe Baixo.", ru = "Только из «Незаметность» и только с кинжалом в правой руке. С мечом или топором начинайте с «Гаррота» или «Подлый трюк»." }
        },
        {
          ["do"] = "learn",
          spells = { 1833 }
        },
        {
          ["do"] = "optional",
          spells = { 8649 },
          note = { de = "Senkt die Rüstung des Ziels stark, kostet aber deine Combopunkte. Allein lohnt Ausweiden mehr; in Gruppen und Schlachtzügen nach Absprache.", en = "Lowers the target's armor a lot, but costs your combo points. Solo Eviscerate is worth more; in groups and raids use it when agreed.", fr = "Réduit fortement l’armure de la cible, mais consomme vos points de combo. En solo, Eviscération rapporte plus ; en groupe et en raid, selon accord.", es = "Reduce mucho la armadura del objetivo, pero gasta tus puntos de combo. En solitario rinde más Eviscerar; en grupo y banda, según lo acordado.", pt = "Reduz muito a armadura do alvo, mas gasta seus pontos de combo. Sozinho, Eviscerar rende mais; em grupo e raide, conforme combinado.", ru = "Сильно снижает броню цели, но тратит приемы в серии. В одиночку выгоднее «Потрошение»; в группе и рейде — по договоренности." }
        },
        {
          ["do"] = "learn",
          spells = { 1767 }
        },
        {
          ["do"] = "info",
          note = { de = "Neu in Forever: Ein Brief von „C“ kommt per Post; ab welcher Stufe, ist offen (zu prüfen). Die Aufträge holst du an einer Truhe („Dead Drop“) bei Pyrewood im Silberwald und erledigst sie allein: zuerst „The Horn of Xelthos“ in Burg Shadowfang (Questlevel 23, Belohnung ein Ring), dann ab Stufe 25 „The Eye of Bhossca“ im Scharlachrotes Kloster (Belohnung Rubingeschmückte Klinge). Quest-Namen englisch.", en = "New in Forever: a letter from “C” arrives by mail; from which level is still open (to be checked). You pick up the jobs at a chest (“Dead Drop”) near Pyrewood Village in Silverpine Forest and do them alone: first “The Horn of Xelthos” in Shadowfang Keep (quest level 23, a ring as reward), then from level 25 “The Eye of Bhossca” in the Scarlet Monastery (reward Ruby-Adorned Blade).", fr = "Nouveau dans Forever : une lettre de « C » arrive par courrier ; le niveau d’arrivée reste ouvert (à vérifier). Les missions se prennent à un coffre (« Dead Drop ») près de Bois-du-Bûcher en Forêt des Pins argentés (Silverpine Forest) et se font seul : d’abord « The Horn of Xelthos » au Donjon d'Ombrecroc (quête de niveau 23, un anneau en récompense), puis dès le niveau 25 « The Eye of Bhossca » au Monastère écarlate (récompense Lame ornée de rubis). Noms de quête en anglais.", es = "Nuevo en Forever: llega por correo una carta de «C»; desde qué nivel sigue abierto (por comprobar). Los encargos se recogen en un cofre («Dead Drop») cerca de Aldea Piroleña en Bosque de Argénteos y se hacen en solitario: primero «The Horn of Xelthos» en Castillo de Colmillo Oscuro (misión de nivel 23, recompensa un anillo) y desde el nivel 25 «The Eye of Bhossca» en el Monasterio Escarlata (recompensa Hoja adornada con rubíes). Nombres de misión en inglés.", pt = "Novo no Forever: chega pelo correio uma carta de “C”; a partir de qual nível ainda está em aberto (a verificar). As tarefas ficam num baú (“Dead Drop”) perto do Vilarejo Lenhardente em Floresta de Pinhaprata e são feitas sozinho: primeiro “The Horn of Xelthos” em Bastilha da Presa Negra (missão de nível 23, recompensa um anel), depois a partir do nível 25 “The Eye of Bhossca” no Monastério Escarlate (recompensa Lâmina Adornada de Rubis). Nomes de missão em inglês.", ru = "Новое в Forever: по почте приходит письмо от «C»; с какого уровня — пока неясно (требует проверки). Задания лежат в сундуке («Dead Drop») у Деревни Погребальных Костров в Серебряный бор, выполнять их нужно в одиночку: сначала «The Horn of Xelthos» в Крепость Темного Клыка (задание 23-го уровня, награда — кольцо), затем с 25-го уровня «The Eye of Bhossca» в Монастырь Алого ордена (награда — «Клинок с рубиновой инкрустацией»). Названия заданий на английском." }
        }
      }
    },
    {
      level = 28,
      items = {
        {
          ["do"] = "optional",
          spells = { 2591 },
          note = { de = "Braucht einen Dolch in der Waffenhand. Dieser Pfad kämpft mit Schwert oder Axt über Finsterer Stoß; lernen, wenn du auf Dolche wechselst.", en = "Needs a dagger in the main hand. This path fights with a sword or axe through Sinister Strike; learn it if you switch to daggers.", fr = "Nécessite une dague en main droite. Cette voie se joue à l’épée ou à la hache avec Attaque pernicieuse ; à apprendre si vous passez aux dagues.", es = "Requiere una daga en la mano principal. Esta ruta lucha con espada o hacha mediante Golpe siniestro; apréndelo si cambias a dagas.", pt = "Exige uma adaga na mão principal. Esta rota luta com espada ou machado usando Golpe Sinistro; aprenda se mudar para adagas.", ru = "Нужен кинжал в правой руке. Этот путь строится на мече или топоре и приеме «Коварный удар»; изучайте, если перейдете на кинжалы." }
        },
        {
          ["do"] = "optional",
          spells = { 6768 },
          note = { de = "Senkt deine Bedrohung, in Forever deutlich stärker als in Classic. Allein unnötig; für Dungeons und Schlachtzüge lernen.", en = "Lowers your threat, much more in Forever than in Classic. Not needed solo; learn it for dungeons and raids.", fr = "Réduit votre menace, bien plus dans Forever que dans Classic. Inutile en solo ; à apprendre pour les donjons et raids.", es = "Reduce tu amenaza, mucho más en Forever que en Classic. Innecesario en solitario; apréndelo para mazmorras y bandas.", pt = "Reduz sua ameaça, bem mais no Forever do que no Classic. Desnecessário sozinho; aprenda para masmorras e raides.", ru = "Снижает угрозу, в Forever гораздо сильнее, чем в Classic. В одиночку не нужно; изучайте для подземелий и рейдов." }
        },
        {
          ["do"] = "learn",
          spells = { 8687 }
        },
        {
          ["do"] = "optional",
          spells = { 8639 },
          note = { de = "Blutung über Zeit. Beim Leveln sterben Gegner schneller durch Ausweiden; lohnt sich gegen Elitegegner und Bosse mit viel Gesundheit.", en = "A bleed over time. While levelling enemies die faster to Eviscerate; worth it against elites and bosses with lots of health.", fr = "Saignement dans la durée. En montée de niveau, Eviscération tue plus vite ; utile contre les élites et les boss très résistants.", es = "Sangrado con el tiempo. Al subir de nivel Eviscerar mata antes; vale la pena contra élites y jefes con mucha salud.", pt = "Sangramento ao longo do tempo. Ao subir de nível Eviscerar mata mais rápido; vale contra elites e chefes com muita vida.", ru = "Кровотечение со временем. При прокачке «Потрошение» убивает быстрее; полезно против элиты и боссов с большим запасом здоровья." }
        },
        {
          ["do"] = "learn",
          spells = { 2070 }
        }
      }
    },
    {
      level = 30,
      items = {
        {
          ["do"] = "optional",
          spells = { 2835 },
          note = { de = "Beim Leveln reicht Sofort wirkendes Gift auf beiden Waffen. Ab 60 gehört Tödliches Gift in die Schildhand; dann den höchsten Rang kaufen.", en = "While levelling Instant Poison on both weapons is enough. At 60 Deadly Poison goes on the off-hand; buy the highest rank then.", fr = "En montée de niveau, Poison instantané sur les deux armes suffit. Au niveau 60, Poison mortel va en main gauche ; achetez alors le rang le plus haut.", es = "Al subir de nivel basta Veneno instantáneo en ambas armas. A nivel 60 Veneno mortal va en la mano secundaria; compra entonces el rango más alto.", pt = "Ao subir de nível basta Veneno Instantâneo nas duas armas. No 60, Veneno Mortal vai na mão secundária; compre então o grau mais alto.", ru = "При прокачке хватает «Быстродействующий яд» на обоих оружиях. На 60-м «Смертельный яд» наносят на левую руку; тогда купите высший ранг." }
        },
        {
          ["do"] = "optional",
          spells = { 1842 },
          note = { de = "Entschärft Fallen. Nur in wenigen Dungeons wichtig.", en = "Disarms traps. Only matters in a few dungeons.", fr = "Désarme les pièges. Utile seulement dans quelques donjons.", es = "Desactiva trampas. Solo importa en pocas mazmorras.", pt = "Desarma armadilhas. Só importa em poucas masmorras.", ru = "Обезвреживает ловушки. Важно лишь в немногих подземельях." }
        },
        {
          ["do"] = "learn",
          spells = { 8632 }
        },
        {
          ["do"] = "learn",
          spells = { 408 }
        },
        {
          ["do"] = "learn",
          spells = { 1760 }
        }
      }
    },
    {
      level = 32,
      items = {
        {
          ["do"] = "learn",
          spells = { 8623 }
        },
        {
          ["do"] = "learn",
          spells = { 8629 }
        },
        {
          ["do"] = "optional",
          spells = { 13220 },
          note = { de = "Senkt Heilung am Ziel, stapelt bis zu 5-mal. Vor allem gegen Spieler und heilende Gegner.", en = "Reduces healing on the target and stacks up to 5 times. Mainly against players and healing enemies.", fr = "Réduit les soins reçus par la cible, cumulable 5 fois. Surtout contre les joueurs et les ennemis qui se soignent.", es = "Reduce la sanación del objetivo y se acumula hasta 5 veces. Sobre todo contra jugadores y enemigos que se curan.", pt = "Reduz a cura no alvo e acumula até 5 vezes. Principalmente contra jogadores e inimigos que se curam.", ru = "Снижает исцеление цели, суммируется до 5 раз. В основном против игроков и лечащихся врагов." }
        }
      }
    },
    {
      level = 34,
      items = {
        {
          ["do"] = "optional",
          spells = { 8725 },
          note = { de = "Nur aus Verstohlenheit und nur mit Dolch in der Waffenhand. Mit Schwert oder Axt eröffnest du mit Erdrosseln oder Fieser Trick.", en = "Only from Stealth and only with a dagger in the main hand. With a sword or axe you open with Garrote or Cheap Shot.", fr = "Uniquement depuis Camouflage et avec une dague en main droite. À l’épée ou à la hache, ouvrez avec Garrot ou Coup bas.", es = "Solo desde Sigilo y solo con una daga en la mano principal. Con espada o hacha abre con Garrote o Golpe bajo.", pt = "Só a partir de Furtividade e só com adaga na mão principal. Com espada ou machado, abra com Garrote ou Golpe Baixo.", ru = "Только из «Незаметность» и только с кинжалом в правой руке. С мечом или топором начинайте с «Гаррота» или «Подлый трюк»." }
        },
        {
          ["do"] = "learn",
          spells = { 2094 }
        },
        {
          ["do"] = "learn",
          spells = { 6510 }
        },
        {
          ["do"] = "learn",
          spells = { 8696 }
        }
      }
    },
    {
      level = 36,
      items = {
        {
          ["do"] = "optional",
          spells = { 8721 },
          note = { de = "Braucht einen Dolch in der Waffenhand. Dieser Pfad kämpft mit Schwert oder Axt über Finsterer Stoß; lernen, wenn du auf Dolche wechselst.", en = "Needs a dagger in the main hand. This path fights with a sword or axe through Sinister Strike; learn it if you switch to daggers.", fr = "Nécessite une dague en main droite. Cette voie se joue à l’épée ou à la hache avec Attaque pernicieuse ; à apprendre si vous passez aux dagues.", es = "Requiere una daga en la mano principal. Esta ruta lucha con espada o hacha mediante Golpe siniestro; apréndelo si cambias a dagas.", pt = "Exige uma adaga na mão principal. Esta rota luta com espada ou machado usando Golpe Sinistro; aprenda se mudar para adagas.", ru = "Нужен кинжал в правой руке. Этот путь строится на мече или топоре и приеме «Коварный удар»; изучайте, если перейдете на кинжалы." }
        },
        {
          ["do"] = "optional",
          spells = { 8650 },
          note = { de = "Senkt die Rüstung des Ziels stark, kostet aber deine Combopunkte. Allein lohnt Ausweiden mehr; in Gruppen und Schlachtzügen nach Absprache.", en = "Lowers the target's armor a lot, but costs your combo points. Solo Eviscerate is worth more; in groups and raids use it when agreed.", fr = "Réduit fortement l’armure de la cible, mais consomme vos points de combo. En solo, Eviscération rapporte plus ; en groupe et en raid, selon accord.", es = "Reduce mucho la armadura del objetivo, pero gasta tus puntos de combo. En solitario rinde más Eviscerar; en grupo y banda, según lo acordado.", pt = "Reduz muito a armadura do alvo, mas gasta seus pontos de combo. Sozinho, Eviscerar rende mais; em grupo e raide, conforme combinado.", ru = "Сильно снижает броню цели, но тратит приемы в серии. В одиночку выгоднее «Потрошение»; в группе и рейде — по договоренности." }
        },
        {
          ["do"] = "learn",
          spells = { 8691 }
        },
        {
          ["do"] = "optional",
          spells = { 8640 },
          note = { de = "Blutung über Zeit. Beim Leveln sterben Gegner schneller durch Ausweiden; lohnt sich gegen Elitegegner und Bosse mit viel Gesundheit.", en = "A bleed over time. While levelling enemies die faster to Eviscerate; worth it against elites and bosses with lots of health.", fr = "Saignement dans la durée. En montée de niveau, Eviscération tue plus vite ; utile contre les élites et les boss très résistants.", es = "Sangrado con el tiempo. Al subir de nivel Eviscerar mata antes; vale la pena contra élites y jefes con mucha salud.", pt = "Sangramento ao longo do tempo. Ao subir de nível Eviscerar mata mais rápido; vale contra elites e chefes com muita vida.", ru = "Кровотечение со временем. При прокачке «Потрошение» убивает быстрее; полезно против элиты и боссов с большим запасом здоровья." }
        }
      }
    },
    {
      level = 38,
      items = {
        {
          ["do"] = "optional",
          spells = { 2837 },
          note = { de = "Beim Leveln reicht Sofort wirkendes Gift auf beiden Waffen. Ab 60 gehört Tödliches Gift in die Schildhand; dann den höchsten Rang kaufen.", en = "While levelling Instant Poison on both weapons is enough. At 60 Deadly Poison goes on the off-hand; buy the highest rank then.", fr = "En montée de niveau, Poison instantané sur les deux armes suffit. Au niveau 60, Poison mortel va en main gauche ; achetez alors le rang le plus haut.", es = "Al subir de nivel basta Veneno instantáneo en ambas armas. A nivel 60 Veneno mortal va en la mano secundaria; compra entonces el rango más alto.", pt = "Ao subir de nível basta Veneno Instantâneo nas duas armas. No 60, Veneno Mortal vai na mão secundária; compre então o grau mais alto.", ru = "При прокачке хватает «Быстродействующий яд» на обоих оружиях. На 60-м «Смертельный яд» наносят на левую руку; тогда купите высший ранг." }
        },
        {
          ["do"] = "learn",
          spells = { 8633 }
        },
        {
          ["do"] = "optional",
          spells = { 8694 },
          note = { de = "Verlangsamt das Zaubern des Ziels. Vor allem gegen Spieler; beim Leveln bringt Sofort wirkendes Gift mehr.", en = "Slows the target's casting. Mainly against players; while levelling Instant Poison does more.", fr = "Ralentit les incantations de la cible. Surtout contre les joueurs ; en montée de niveau, Poison instantané rapporte plus.", es = "Ralentiza el lanzamiento de hechizos del objetivo. Sobre todo contra jugadores; al subir de nivel Veneno instantáneo rinde más.", pt = "Retarda a conjuração do alvo. Principalmente contra jogadores; ao subir de nível Veneno Instantâneo rende mais.", ru = "Замедляет произнесение заклинаний цели. В основном против игроков; при прокачке «Быстродействующий яд» полезнее." }
        },
        {
          ["do"] = "learn",
          spells = { 8621 }
        }
      }
    },
    {
      level = 40,
      items = {
        {
          ["do"] = "learn",
          spells = { 8624 }
        },
        {
          ["do"] = "optional",
          spells = { 8637 },
          note = { de = "Senkt deine Bedrohung, in Forever deutlich stärker als in Classic. Allein unnötig; für Dungeons und Schlachtzüge lernen.", en = "Lowers your threat, much more in Forever than in Classic. Not needed solo; learn it for dungeons and raids.", fr = "Réduit votre menace, bien plus dans Forever que dans Classic. Inutile en solo ; à apprendre pour les donjons et raids.", es = "Reduce tu amenaza, mucho más en Forever que en Classic. Innecesario en solitario; apréndelo para mazmorras y bandas.", pt = "Reduz sua ameaça, bem mais no Forever do que no Classic. Desnecessário sozinho; aprenda para masmorras e raides.", ru = "Снижает угрозу, в Forever гораздо сильнее, чем в Classic. В одиночку не нужно; изучайте для подземелий и рейдов." }
        },
        {
          ["do"] = "optional",
          spells = { 1860 },
          note = { de = "Weniger Fallschaden. Bequem, aber für das Leveln nicht nötig.", en = "Less falling damage. Convenient, but not needed for levelling.", fr = "Moins de dégâts de chute. Pratique, mais pas nécessaire pour monter de niveau.", es = "Menos daño por caída. Cómodo, pero no hace falta para subir de nivel.", pt = "Menos dano de queda. Prático, mas desnecessário para subir de nível.", ru = "Меньше урона от падения. Удобно, но для прокачки не нужно." }
        },
        {
          ["do"] = "learn",
          spells = { 1786 }
        },
        {
          ["do"] = "optional",
          spells = { 13228 },
          note = { de = "Senkt Heilung am Ziel, stapelt bis zu 5-mal. Vor allem gegen Spieler und heilende Gegner.", en = "Reduces healing on the target and stacks up to 5 times. Mainly against players and healing enemies.", fr = "Réduit les soins reçus par la cible, cumulable 5 fois. Surtout contre les joueurs et les ennemis qui se soignent.", es = "Reduce la sanación del objetivo y se acumula hasta 5 veces. Sobre todo contra jugadores y enemigos que se curan.", pt = "Reduz a cura no alvo e acumula até 5 vezes. Principalmente contra jogadores e inimigos que se curam.", ru = "Снижает исцеление цели, суммируется до 5 раз. В основном против игроков и лечащихся врагов." }
        },
        {
          ["do"] = "info",
          note = { de = "Zweite Talentverteilung ab 40 für 50 Gold, Wechsel außerhalb des Kampfes; dazu kommt das Reiten. Gold dafür früh sparen.", en = "A second talent spec from 40 for 50 gold, switched out of combat; riding comes at the same time. Save gold for both early.", fr = "Seconde spécialisation de talents dès 40 pour 50 po, à changer hors combat ; la monte arrive en même temps. Économisez tôt pour les deux.", es = "Segunda especialización de talentos desde el 40 por 50 de oro, se cambia fuera de combate; a la vez llega la equitación. Ahorra pronto para ambas.", pt = "Segunda especialização de talentos a partir do 40 por 50 de ouro, trocada fora de combate; a montaria vem ao mesmo tempo. Economize cedo para os dois.", ru = "Вторая специализация талантов с 40-го уровня за 50 золотых, смена вне боя; в это же время верховая езда. Копите золото заранее." }
        }
      }
    },
    {
      level = 42,
      items = {
        {
          ["do"] = "optional",
          spells = { 11267 },
          note = { de = "Nur aus Verstohlenheit und nur mit Dolch in der Waffenhand. Mit Schwert oder Axt eröffnest du mit Erdrosseln oder Fieser Trick.", en = "Only from Stealth and only with a dagger in the main hand. With a sword or axe you open with Garrote or Cheap Shot.", fr = "Uniquement depuis Camouflage et avec une dague en main droite. À l’épée ou à la hache, ouvrez avec Garrot ou Coup bas.", es = "Solo desde Sigilo y solo con una daga en la mano principal. Con espada o hacha abre con Garrote o Golpe bajo.", pt = "Só a partir de Furtividade e só com adaga na mão principal. Com espada ou machado, abra com Garrote ou Golpe Baixo.", ru = "Только из «Незаметность» и только с кинжалом в правой руке. С мечом или топором начинайте с «Гаррота» или «Подлый трюк»." }
        },
        {
          ["do"] = "learn",
          spells = { 1768 }
        },
        {
          ["do"] = "learn",
          spells = { 6774 }
        },
        {
          ["do"] = "learn",
          spells = { 1857 }
        }
      }
    },
    {
      level = 44,
      items = {
        {
          ["do"] = "optional",
          spells = { 11279 },
          note = { de = "Braucht einen Dolch in der Waffenhand. Dieser Pfad kämpft mit Schwert oder Axt über Finsterer Stoß; lernen, wenn du auf Dolche wechselst.", en = "Needs a dagger in the main hand. This path fights with a sword or axe through Sinister Strike; learn it if you switch to daggers.", fr = "Nécessite une dague en main droite. Cette voie se joue à l’épée ou à la hache avec Attaque pernicieuse ; à apprendre si vous passez aux dagues.", es = "Requiere una daga en la mano principal. Esta ruta lucha con espada o hacha mediante Golpe siniestro; apréndelo si cambias a dagas.", pt = "Exige uma adaga na mão principal. Esta rota luta com espada ou machado usando Golpe Sinistro; aprenda se mudar para adagas.", ru = "Нужен кинжал в правой руке. Этот путь строится на мече или топоре и приеме «Коварный удар»; изучайте, если перейдете на кинжалы." }
        },
        {
          ["do"] = "learn",
          spells = { 11341 }
        },
        {
          ["do"] = "optional",
          spells = { 11273 },
          note = { de = "Blutung über Zeit. Beim Leveln sterben Gegner schneller durch Ausweiden; lohnt sich gegen Elitegegner und Bosse mit viel Gesundheit.", en = "A bleed over time. While levelling enemies die faster to Eviscerate; worth it against elites and bosses with lots of health.", fr = "Saignement dans la durée. En montée de niveau, Eviscération tue plus vite ; utile contre les élites et les boss très résistants.", es = "Sangrado con el tiempo. Al subir de nivel Eviscerar mata antes; vale la pena contra élites y jefes con mucha salud.", pt = "Sangramento ao longo do tempo. Ao subir de nível Eviscerar mata mais rápido; vale contra elites e chefes com muita vida.", ru = "Кровотечение со временем. При прокачке «Потрошение» убивает быстрее; полезно против элиты и боссов с большим запасом здоровья." }
        },
        {
          ["do"] = "learn",
          spells = { 1329549 }
        }
      }
    },
    {
      level = 46,
      items = {
        {
          ["do"] = "optional",
          spells = { 11357 },
          note = { de = "Beim Leveln reicht Sofort wirkendes Gift auf beiden Waffen. Ab 60 gehört Tödliches Gift in die Schildhand; dann den höchsten Rang kaufen.", en = "While levelling Instant Poison on both weapons is enough. At 60 Deadly Poison goes on the off-hand; buy the highest rank then.", fr = "En montée de niveau, Poison instantané sur les deux armes suffit. Au niveau 60, Poison mortel va en main gauche ; achetez alors le rang le plus haut.", es = "Al subir de nivel basta Veneno instantáneo en ambas armas. A nivel 60 Veneno mortal va en la mano secundaria; compra entonces el rango más alto.", pt = "Ao subir de nível basta Veneno Instantâneo nas duas armas. No 60, Veneno Mortal vai na mão secundária; compre então o grau mais alto.", ru = "При прокачке хватает «Быстродействующий яд» на обоих оружиях. На 60-м «Смертельный яд» наносят на левую руку; тогда купите высший ранг." }
        },
        {
          ["do"] = "optional",
          spells = { 11197 },
          note = { de = "Senkt die Rüstung des Ziels stark, kostet aber deine Combopunkte. Allein lohnt Ausweiden mehr; in Gruppen und Schlachtzügen nach Absprache.", en = "Lowers the target's armor a lot, but costs your combo points. Solo Eviscerate is worth more; in groups and raids use it when agreed.", fr = "Réduit fortement l’armure de la cible, mais consomme vos points de combo. En solo, Eviscération rapporte plus ; en groupe et en raid, selon accord.", es = "Reduce mucho la armadura del objetivo, pero gasta tus puntos de combo. En solitario rinde más Eviscerar; en grupo y banda, según lo acordado.", pt = "Reduz muito a armadura do alvo, mas gasta seus pontos de combo. Sozinho, Eviscerar rende mais; em grupo e raide, conforme combinado.", ru = "Сильно снижает броню цели, но тратит приемы в серии. В одиночку выгоднее «Потрошение»; в группе и рейде — по договоренности." }
        },
        {
          ["do"] = "learn",
          spells = { 11289 }
        },
        {
          ["do"] = "learn",
          spells = { 11285 }
        },
        {
          ["do"] = "learn",
          spells = { 11293 }
        }
      }
    },
    {
      level = 48,
      items = {
        {
          ["do"] = "learn",
          spells = { 11299 }
        },
        {
          ["do"] = "learn",
          spells = { 11297 }
        },
        {
          ["do"] = "optional",
          spells = { 13229 },
          note = { de = "Senkt Heilung am Ziel, stapelt bis zu 5-mal. Vor allem gegen Spieler und heilende Gegner.", en = "Reduces healing on the target and stacks up to 5 times. Mainly against players and healing enemies.", fr = "Réduit les soins reçus par la cible, cumulable 5 fois. Surtout contre les joueurs et les ennemis qui se soignent.", es = "Reduce la sanación del objetivo y se acumula hasta 5 veces. Sobre todo contra jugadores y enemigos que se curan.", pt = "Reduz a cura no alvo e acumula até 5 vezes. Principalmente contra jogadores e inimigos que se curam.", ru = "Снижает исцеление цели, суммируется до 5 раз. В основном против игроков и лечащихся врагов." }
        }
      }
    },
    {
      level = 50,
      items = {
        {
          ["do"] = "optional",
          spells = { 11268 },
          note = { de = "Nur aus Verstohlenheit und nur mit Dolch in der Waffenhand. Mit Schwert oder Axt eröffnest du mit Erdrosseln oder Fieser Trick.", en = "Only from Stealth and only with a dagger in the main hand. With a sword or axe you open with Garrote or Cheap Shot.", fr = "Uniquement depuis Camouflage et avec une dague en main droite. À l’épée ou à la hache, ouvrez avec Garrot ou Coup bas.", es = "Solo desde Sigilo y solo con una daga en la mano principal. Con espada o hacha abre con Garrote o Golpe bajo.", pt = "Só a partir de Furtividade e só com adaga na mão principal. Com espada ou machado, abra com Garrote ou Golpe Baixo.", ru = "Только из «Незаметность» и только с кинжалом в правой руке. С мечом или топором начинайте с «Гаррота» или «Подлый трюк»." }
        },
        {
          ["do"] = "optional",
          spells = { 3421 },
          note = { de = "Rang 1 reicht gegen fliehende Gegner; Rang 2 lohnt vor allem gegen Spieler.", en = "Rank 1 is enough against fleeing enemies; rank 2 is mainly worth it against players.", fr = "Le rang 1 suffit contre les fuyards ; le rang 2 sert surtout contre les joueurs.", es = "El rango 1 basta contra los que huyen; el rango 2 sirve sobre todo contra jugadores.", pt = "O grau 1 basta contra quem foge; o grau 2 vale sobretudo contra jogadores.", ru = "1-го ранга хватает против беглецов; 2-й ранг нужен в основном против игроков." }
        },
        {
          ["do"] = "learn",
          spells = { 8643 }
        },
        {
          ["do"] = "info",
          note = { de = "Ab 50 schickt dich dein Schurkenlehrer zu Lord Jorach Ravenholdt (Alteracgebirge, „A Simple Request“). Seine Klassenquest-Reihe endet mit „The Azure Key“: Einen Beutel holst du von Timbermaw Shaman in Azshara, bringst ihn zu Archmage Xylem (ebenfalls Azshara) und holst den Schlüssel von Morphaz im Dungeon Versunkener Tempel. Belohnung ist ein Ausrüstungsteil nach Wahl. Quest- und NPC-Namen englisch.", en = "From 50 your rogue trainer sends you to Lord Jorach Ravenholdt (Alterac Mountains, “A Simple Request”). His class quest chain ends with “The Azure Key”: get a bag from the Timbermaw Shaman in Azshara, take it to Archmage Xylem (also in Azshara) and take the key from Morphaz in the Sunken Temple. The reward is a piece of gear of your choice.", fr = "Dès 50, votre maître voleur vous envoie voir Lord Jorach Ravenholdt (Montagnes d'Alterac, « A Simple Request »). Sa suite de quêtes de classe se termine par « The Azure Key » : récupérez un sac sur les Timbermaw Shaman en Azshara, apportez-le à Archmage Xylem (également en Azshara) et prenez la clé à Morphaz au Temple englouti. Récompense : une pièce d’équipement au choix. Noms de quête et de PNJ en anglais.", es = "Desde el 50, tu instructor de pícaros te envía con Lord Jorach Ravenholdt (Montañas de Alterac, «A Simple Request»). Su cadena de misiones de clase termina con «The Azure Key»: consigue una bolsa de los Timbermaw Shaman en Azshara, llévasela a Archmage Xylem (también en Azshara) y quítale la llave a Morphaz en el Templo Sumergido. Recompensa: una pieza de equipo a elegir. Nombres de misión y PNJ en inglés.", pt = "A partir do 50, seu instrutor de ladinos manda você até Lord Jorach Ravenholdt (Montanhas de Alterac, “A Simple Request”). A cadeia de missões de classe termina com “The Azure Key”: pegue uma bolsa dos Timbermaw Shaman em Azshara, leve-a a Archmage Xylem (também em Azshara) e tome a chave de Morphaz no Templo Submerso. Recompensa: uma peça de equipamento à escolha. Nomes de missão e PNJ em inglês.", ru = "С 50-го уровня учитель разбойников отправляет вас к Lord Jorach Ravenholdt (Альтеракские горы, «A Simple Request»). Его цепочка классовых заданий заканчивается заданием «The Azure Key»: добудьте сумку у Timbermaw Shaman в Азшара, отнесите ее Archmage Xylem (тоже Азшара) и заберите ключ у Morphaz в Затонувший храм. Награда — предмет снаряжения на выбор. Названия заданий и имена НИП на английском." }
        }
      }
    },
    {
      level = 52,
      items = {
        {
          ["do"] = "optional",
          spells = { 11280 },
          note = { de = "Braucht einen Dolch in der Waffenhand. Dieser Pfad kämpft mit Schwert oder Axt über Finsterer Stoß; lernen, wenn du auf Dolche wechselst.", en = "Needs a dagger in the main hand. This path fights with a sword or axe through Sinister Strike; learn it if you switch to daggers.", fr = "Nécessite une dague en main droite. Cette voie se joue à l’épée ou à la hache avec Attaque pernicieuse ; à apprendre si vous passez aux dagues.", es = "Requiere una daga en la mano principal. Esta ruta lucha con espada o hacha mediante Golpe siniestro; apréndelo si cambias a dagas.", pt = "Exige uma adaga na mão principal. Esta rota luta com espada ou machado usando Golpe Sinistro; aprenda se mudar para adagas.", ru = "Нужен кинжал в правой руке. Этот путь строится на мече или топоре и приеме «Коварный удар»; изучайте, если перейдете на кинжалы." }
        },
        {
          ["do"] = "optional",
          spells = { 11303 },
          note = { de = "Senkt deine Bedrohung, in Forever deutlich stärker als in Classic. Allein unnötig; für Dungeons und Schlachtzüge lernen.", en = "Lowers your threat, much more in Forever than in Classic. Not needed solo; learn it for dungeons and raids.", fr = "Réduit votre menace, bien plus dans Forever que dans Classic. Inutile en solo ; à apprendre pour les donjons et raids.", es = "Reduce tu amenaza, mucho más en Forever que en Classic. Innecesario en solitario; apréndelo para mazmorras y bandas.", pt = "Reduz sua ameaça, bem mais no Forever do que no Classic. Desnecessário sozinho; aprenda para masmorras e raides.", ru = "Снижает угрозу, в Forever гораздо сильнее, чем в Classic. В одиночку не нужно; изучайте для подземелий и рейдов." }
        },
        {
          ["do"] = "learn",
          spells = { 11342 }
        },
        {
          ["do"] = "optional",
          spells = { 11400 },
          note = { de = "Verlangsamt das Zaubern des Ziels. Vor allem gegen Spieler; beim Leveln bringt Sofort wirkendes Gift mehr.", en = "Slows the target's casting. Mainly against players; while levelling Instant Poison does more.", fr = "Ralentit les incantations de la cible. Surtout contre les joueurs ; en montée de niveau, Poison instantané rapporte plus.", es = "Ralentiza el lanzamiento de hechizos del objetivo. Sobre todo contra jugadores; al subir de nivel Veneno instantáneo rinde más.", pt = "Retarda a conjuração do alvo. Principalmente contra jogadores; ao subir de nível Veneno Instantâneo rende mais.", ru = "Замедляет произнесение заклинаний цели. В основном против игроков; при прокачке «Быстродействующий яд» полезнее." }
        },
        {
          ["do"] = "optional",
          spells = { 11274 },
          note = { de = "Blutung über Zeit. Beim Leveln sterben Gegner schneller durch Ausweiden; lohnt sich gegen Elitegegner und Bosse mit viel Gesundheit.", en = "A bleed over time. While levelling enemies die faster to Eviscerate; worth it against elites and bosses with lots of health.", fr = "Saignement dans la durée. En montée de niveau, Eviscération tue plus vite ; utile contre les élites et les boss très résistants.", es = "Sangrado con el tiempo. Al subir de nivel Eviscerar mata antes; vale la pena contra élites y jefes con mucha salud.", pt = "Sangramento ao longo do tempo. Ao subir de nível Eviscerar mata mais rápido; vale contra elites e chefes com muita vida.", ru = "Кровотечение со временем. При прокачке «Потрошение» убивает быстрее; полезно против элиты и боссов с большим запасом здоровья." }
        }
      }
    },
    {
      level = 54,
      items = {
        {
          ["do"] = "optional",
          spells = { 11358 },
          note = { de = "Beim Leveln reicht Sofort wirkendes Gift auf beiden Waffen. Ab 60 gehört Tödliches Gift in die Schildhand; dann den höchsten Rang kaufen.", en = "While levelling Instant Poison on both weapons is enough. At 60 Deadly Poison goes on the off-hand; buy the highest rank then.", fr = "En montée de niveau, Poison instantané sur les deux armes suffit. Au niveau 60, Poison mortel va en main gauche ; achetez alors le rang le plus haut.", es = "Al subir de nivel basta Veneno instantáneo en ambas armas. A nivel 60 Veneno mortal va en la mano secundaria; compra entonces el rango más alto.", pt = "Ao subir de nível basta Veneno Instantâneo nas duas armas. No 60, Veneno Mortal vai na mão secundária; compre então o grau mais alto.", ru = "При прокачке хватает «Быстродействующий яд» на обоих оружиях. На 60-м «Смертельный яд» наносят на левую руку; тогда купите высший ранг." }
        },
        {
          ["do"] = "learn",
          spells = { 11290 }
        },
        {
          ["do"] = "learn",
          spells = { 11294 }
        }
      }
    },
    {
      level = 56,
      items = {
        {
          ["do"] = "learn",
          spells = { 11300 }
        },
        {
          ["do"] = "optional",
          spells = { 11198 },
          note = { de = "Senkt die Rüstung des Ziels stark, kostet aber deine Combopunkte. Allein lohnt Ausweiden mehr; in Gruppen und Schlachtzügen nach Absprache.", en = "Lowers the target's armor a lot, but costs your combo points. Solo Eviscerate is worth more; in groups and raids use it when agreed.", fr = "Réduit fortement l’armure de la cible, mais consomme vos points de combo. En solo, Eviscération rapporte plus ; en groupe et en raid, selon accord.", es = "Reduce mucho la armadura del objetivo, pero gasta tus puntos de combo. En solitario rinde más Eviscerar; en grupo y banda, según lo acordado.", pt = "Reduz muito a armadura do alvo, mas gasta seus pontos de combo. Sozinho, Eviscerar rende mais; em grupo e raide, conforme combinado.", ru = "Сильно снижает броню цели, но тратит приемы в серии. В одиночку выгоднее «Потрошение»; в группе и рейде — по договоренности." }
        },
        {
          ["do"] = "optional",
          spells = { 13230 },
          note = { de = "Senkt Heilung am Ziel, stapelt bis zu 5-mal. Vor allem gegen Spieler und heilende Gegner.", en = "Reduces healing on the target and stacks up to 5 times. Mainly against players and healing enemies.", fr = "Réduit les soins reçus par la cible, cumulable 5 fois. Surtout contre les joueurs et les ennemis qui se soignent.", es = "Reduce la sanación del objetivo y se acumula hasta 5 veces. Sobre todo contra jugadores y enemigos que se curan.", pt = "Reduz a cura no alvo e acumula até 5 vezes. Principalmente contra jogadores e inimigos que se curam.", ru = "Снижает исцеление цели, суммируется до 5 раз. В основном против игроков и лечащихся врагов." }
        },
        {
          ["do"] = "info",
          note = { de = "Questreihe für alle Klassen am Hyjal ab 56: Belohnung eine Tasche mit 18 Plätzen und ein Schmuckstück mit +5 % Lauftempo.", en = "Quest chain for every class on Mount Hyjal from 56: rewards an 18-slot bag and a trinket with +5% run speed.", fr = "Chaîne de quêtes pour toutes les classes au Mont Hyjal dès 56 : un sac de 18 emplacements et un bijou avec +5 % de vitesse de course.", es = "Cadena de misiones para todas las clases en el Monte Hyjal desde el 56: una bolsa de 18 casillas y un abalorio con +5 % de velocidad de carrera.", pt = "Cadeia de missões para todas as classes no Monte Hyjal a partir do 56: uma bolsa de 18 espaços e um berloque com +5% de velocidade de corrida.", ru = "Цепочка заданий для всех классов на Гора Хиджал с 56-го: сумка на 18 ячеек и аксессуар с +5% к скорости бега." }
        }
      }
    },
    {
      level = 58,
      items = {
        {
          ["do"] = "optional",
          spells = { 11269 },
          note = { de = "Nur aus Verstohlenheit und nur mit Dolch in der Waffenhand. Mit Schwert oder Axt eröffnest du mit Erdrosseln oder Fieser Trick.", en = "Only from Stealth and only with a dagger in the main hand. With a sword or axe you open with Garrote or Cheap Shot.", fr = "Uniquement depuis Camouflage et avec une dague en main droite. À l’épée ou à la hache, ouvrez avec Garrot ou Coup bas.", es = "Solo desde Sigilo y solo con una daga en la mano principal. Con espada o hacha abre con Garrote o Golpe bajo.", pt = "Só a partir de Furtividade e só com adaga na mão principal. Com espada ou machado, abra com Garrote ou Golpe Baixo.", ru = "Только из «Незаметность» и только с кинжалом в правой руке. С мечом или топором начинайте с «Гаррота» или «Подлый трюк»." }
        },
        {
          ["do"] = "learn",
          spells = { 1769 }
        },
        {
          ["do"] = "learn",
          spells = { 11305 }
        }
      }
    },
    {
      level = 60,
      items = {
        {
          ["do"] = "optional",
          spells = { 11281 },
          note = { de = "Braucht einen Dolch in der Waffenhand. Dieser Pfad kämpft mit Schwert oder Axt über Finsterer Stoß; lernen, wenn du auf Dolche wechselst.", en = "Needs a dagger in the main hand. This path fights with a sword or axe through Sinister Strike; learn it if you switch to daggers.", fr = "Nécessite une dague en main droite. Cette voie se joue à l’épée ou à la hache avec Attaque pernicieuse ; à apprendre si vous passez aux dagues.", es = "Requiere una daga en la mano principal. Esta ruta lucha con espada o hacha mediante Golpe siniestro; apréndelo si cambias a dagas.", pt = "Exige uma adaga na mão principal. Esta rota luta com espada ou machado usando Golpe Sinistro; aprenda se mudar para adagas.", ru = "Нужен кинжал в правой руке. Этот путь строится на мече или топоре и приеме «Коварный удар»; изучайте, если перейдете на кинжалы." }
        },
        {
          ["do"] = "optional",
          spells = { 25300 },
          note = { de = "Braucht einen Dolch in der Waffenhand. Dieser Pfad kämpft mit Schwert oder Axt über Finsterer Stoß; lernen, wenn du auf Dolche wechselst. In Classic gab es diesen Rang nur als Buch; die Spieldaten von WoW Forever führen ihn beim Lehrer auf Stufe 60.", en = "Needs a dagger in the main hand. This path fights with a sword or axe through Sinister Strike; learn it if you switch to daggers. In Classic this rank came only from a book; WoW Forever's game data lists it at the trainer at level 60.", fr = "Nécessite une dague en main droite. Cette voie se joue à l’épée ou à la hache avec Attaque pernicieuse ; à apprendre si vous passez aux dagues. Dans Classic, ce rang s’obtenait seulement par un livre ; les données de WoW Forever le placent chez le maître au niveau 60.", es = "Requiere una daga en la mano principal. Esta ruta lucha con espada o hacha mediante Golpe siniestro; apréndelo si cambias a dagas. En Classic este rango solo se obtenía con un libro; los datos de WoW Forever lo sitúan en el instructor a nivel 60.", pt = "Exige uma adaga na mão principal. Esta rota luta com espada ou machado usando Golpe Sinistro; aprenda se mudar para adagas. No Classic este grau só vinha de um livro; os dados do WoW Forever o colocam no instrutor no nível 60.", ru = "Нужен кинжал в правой руке. Этот путь строится на мече или топоре и приеме «Коварный удар»; изучайте, если перейдете на кинжалы. В Classic этот ранг давала только книга; по данным WoW Forever он продается у учителя на 60-м уровне." }
        },
        {
          ["do"] = "learn",
          spells = { 25347 },
          note = { de = "In Classic gab es diesen Rang nur als Buch; die Spieldaten von WoW Forever führen ihn beim Lehrer auf Stufe 60.", en = "In Classic this rank came only from a book; WoW Forever's game data lists it at the trainer at level 60.", fr = "Dans Classic, ce rang s’obtenait seulement par un livre ; les données de WoW Forever le placent chez le maître au niveau 60.", es = "En Classic este rango solo se obtenía con un libro; los datos de WoW Forever lo sitúan en el instructor a nivel 60.", pt = "No Classic este grau só vinha de um livro; os dados do WoW Forever o colocam no instrutor no nível 60.", ru = "В Classic этот ранг давала только книга; по данным WoW Forever он продается у учителя на 60-м уровне." }
        },
        {
          ["do"] = "learn",
          spells = { 31016 },
          note = { de = "In Classic gab es diesen Rang nur als Buch; die Spieldaten von WoW Forever führen ihn beim Lehrer auf Stufe 60.", en = "In Classic this rank came only from a book; WoW Forever's game data lists it at the trainer at level 60.", fr = "Dans Classic, ce rang s’obtenait seulement par un livre ; les données de WoW Forever le placent chez le maître au niveau 60.", es = "En Classic este rango solo se obtenía con un libro; los datos de WoW Forever lo sitúan en el instructor a nivel 60.", pt = "No Classic este grau só vinha de um livro; os dados do WoW Forever o colocam no instrutor no nível 60.", ru = "В Classic этот ранг давала только книга; по данным WoW Forever он продается у учителя на 60-м уровне." }
        },
        {
          ["do"] = "optional",
          spells = { 25302 },
          note = { de = "Für Dungeons und Schlachtzüge. In Classic gab es diesen Rang nur als Buch; die Spieldaten von WoW Forever führen ihn beim Lehrer auf Stufe 60.", en = "For dungeons and raids. In Classic this rank came only from a book; WoW Forever's game data lists it at the trainer at level 60.", fr = "Pour les donjons et raids. Dans Classic, ce rang s’obtenait seulement par un livre ; les données de WoW Forever le placent chez le maître au niveau 60.", es = "Para mazmorras y bandas. En Classic este rango solo se obtenía con un libro; los datos de WoW Forever lo sitúan en el instructor a nivel 60.", pt = "Para masmorras e raides. No Classic este grau só vinha de um livro; os dados do WoW Forever o colocam no instrutor no nível 60.", ru = "Для подземелий и рейдов. В Classic этот ранг давала только книга; по данным WoW Forever он продается у учителя на 60-м уровне." }
        },
        {
          ["do"] = "learn",
          spells = { 11286 }
        },
        {
          ["do"] = "learn",
          spells = { 11343 }
        },
        {
          ["do"] = "optional",
          spells = { 11275 },
          note = { de = "Blutung über Zeit. Beim Leveln sterben Gegner schneller durch Ausweiden; lohnt sich gegen Elitegegner und Bosse mit viel Gesundheit.", en = "A bleed over time. While levelling enemies die faster to Eviscerate; worth it against elites and bosses with lots of health.", fr = "Saignement dans la durée. En montée de niveau, Eviscération tue plus vite ; utile contre les élites et les boss très résistants.", es = "Sangrado con el tiempo. Al subir de nivel Eviscerar mata antes; vale la pena contra élites y jefes con mucha salud.", pt = "Sangramento ao longo do tempo. Ao subir de nível Eviscerar mata mais rápido; vale contra elites e chefes com muita vida.", ru = "Кровотечение со временем. При прокачке «Потрошение» убивает быстрее; полезно против элиты и боссов с большим запасом здоровья." }
        },
        {
          ["do"] = "learn",
          spells = { 1787 }
        }
      }
    }
  },
  macros = {
    {
      key = "M01",
      level = 1,
      name = { de = "Angriff", en = "Attack", fr = "Attaque", es = "Ataque", pt = "Ataque", ru = "Атака" },
      body = "#showtooltip\n/startattack\n/cast {spell:1752}",
      icon = 136189,
      note = { de = "Startet den Nahkampfangriff und setzt Finsterer Stoß. Dein Hauptknopf zum Aufbauen von Combopunkten.", en = "Starts auto attack and uses Sinister Strike. Your main button for building combo points.", fr = "Lance l’attaque automatique et utilise Attaque pernicieuse. Votre bouton principal pour accumuler des points de combo.", es = "Inicia el ataque automático y usa Golpe siniestro. Tu botón principal para acumular puntos de combo.", pt = "Inicia o ataque automático e usa Golpe Sinistro. Seu botão principal para acumular pontos de combo.", ru = "Начинает автоатаку и применяет «Коварный удар». Главная кнопка для набора приемов в серии." }
    },
    {
      key = "M02",
      level = 10,
      name = { de = "Abschluss", en = "Finisher", fr = "Final", es = "Remate", pt = "Finalizar", ru = "Финиш" },
      body = "#showtooltip\n/cast [mod:shift] {spell:5171}; {spell:2098}",
      icon = 132306,
      note = { de = "Normal Ausweiden, mit Umschalttaste Zerhäckseln. Zwei Finishing Moves auf einem Platz.", en = "Eviscerate normally, Slice and Dice with Shift. Two finishing moves on one slot.", fr = "Eviscération normalement, Débiter avec Maj. Deux coups de grâce sur un seul emplacement.", es = "Eviscerar normalmente, Hacer picadillo con Mayús. Dos remates en una sola casilla.", pt = "Eviscerar normalmente, Retalhar com Shift. Dois finalizadores em um só espaço.", ru = "Обычно «Потрошение», с Shift — «Мясорубка». Два добивающих приема на одной кнопке." }
    },
    {
      key = "M03",
      level = 14,
      name = { de = "Eröffnung", en = "Opener", fr = "Ouverture", es = "Apertura", pt = "Abertura", ru = "Начало" },
      body = "#showtooltip\n/startattack [nostealth]\n/cast [stealth] {spell:703}; {spell:1752}",
      icon = 132297,
      note = { de = "In Verstohlenheit Erdrosseln von hinten, sonst Finsterer Stoß. So bleibt der Kampfbeginn ein Knopf.", en = "In Stealth Garrote from behind, otherwise Sinister Strike. Keeps the start of a fight on one button.", fr = "En Camouflage, Garrot par derrière, sinon Attaque pernicieuse. Le début du combat tient sur un seul bouton.", es = "En Sigilo, Garrote por la espalda; si no, Golpe siniestro. El inicio del combate en un solo botón.", pt = "Em Furtividade, Garrote pelas costas; senão Golpe Sinistro. O início do combate em um só botão.", ru = "В «Незаметность» — «Гаррота» со спины, иначе «Коварный удар». Начало боя на одной кнопке." }
    },
    {
      key = "M04",
      level = 26,
      name = { de = "Eröffnung", en = "Opener", fr = "Ouverture", es = "Apertura", pt = "Abertura", ru = "Начало" },
      body = "#showtooltip\n/startattack [nostealth]\n/cast [stealth,mod:shift] {spell:703}; [stealth] {spell:1833}; {spell:1752}",
      icon = 132297,
      replaces = "M03",
      note = { de = "Ersetzt M03. In Verstohlenheit jetzt Fieser Trick (4 Sek. betäubt, 2 Combopunkte), mit Umschalttaste weiter Erdrosseln; außerhalb Finsterer Stoß.", en = "Replaces M03. In Stealth now Cheap Shot (4 sec stun, 2 combo points), Garrote with Shift; otherwise Sinister Strike.", fr = "Remplace M03. En Camouflage, désormais Coup bas (étourdit 4 s, 2 points de combo), Garrot avec Maj ; sinon Attaque pernicieuse.", es = "Sustituye a M03. En Sigilo ahora Golpe bajo (aturde 4 s, 2 puntos de combo), Garrote con Mayús; si no, Golpe siniestro.", pt = "Substitui M03. Em Furtividade agora Golpe Baixo (atordoa 4 s, 2 pontos de combo), Garrote com Shift; senão Golpe Sinistro.", ru = "Заменяет M03. В «Незаметность» теперь «Подлый трюк» (оглушение 4 сек., 2 приема в серии), с Shift — «Гаррота»; иначе «Коварный удар»." }
    },
    {
      key = "M05",
      level = 10,
      name = { de = "Kopfnuss", en = "Sap", fr = "Assommer", es = "Zapar", pt = "Aturdir", ru = "Сап" },
      body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {spell:6770}",
      icon = 132310,
      note = { de = "Kopfnuss auf den Gegner unter dem Mauszeiger, sonst auf das Ziel. So schaltest du einen Gegner aus, ohne dein Ziel zu wechseln.", en = "Sap on the enemy under the mouse, otherwise on your target. Takes one enemy out without changing your target.", fr = "Assommer sur l’ennemi sous la souris, sinon sur la cible. Neutralise un ennemi sans changer de cible.", es = "Zapar al enemigo bajo el ratón; si no, al objetivo. Neutraliza a un enemigo sin cambiar de objetivo.", pt = "Aturdir no inimigo sob o mouse; senão no alvo. Neutraliza um inimigo sem trocar de alvo.", ru = "«Ошеломление» на врага под курсором, иначе на цель. Выводит врага из боя без смены цели." }
    },
    {
      key = "M06",
      level = 12,
      name = { de = "Tritt", en = "Kick", fr = "Coup de pied", es = "Patada", pt = "Chute", ru = "Пинок" },
      body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {spell:1766}",
      icon = 132219,
      note = { de = "Tritt auf den Gegner unter dem Mauszeiger, sonst auf das Ziel. Unterbricht Heiler und Zauberer, ohne das Ziel zu wechseln.", en = "Kick on the enemy under the mouse, otherwise on your target. Interrupts healers and casters without changing target.", fr = "Coup de pied sur l’ennemi sous la souris, sinon sur la cible. Interrompt soigneurs et lanceurs sans changer de cible.", es = "Patada al enemigo bajo el ratón; si no, al objetivo. Interrumpe a sanadores y lanzadores sin cambiar de objetivo.", pt = "Chute no inimigo sob o mouse; senão no alvo. Interrompe curandeiros e conjuradores sem trocar de alvo.", ru = "«Пинок» по врагу под курсором, иначе по цели. Прерывает лекарей и заклинателей без смены цели." }
    },
    {
      key = "M07",
      level = 22,
      name = { de = "Verschwinden", en = "Vanish", fr = "Disparition", es = "Esfumar", pt = "Sumir", ru = "Уход" },
      body = "#showtooltip\n/stopattack\n/cast {spell:1856}",
      icon = 132331,
      note = { de = "Stoppt den Angriff und setzt Verschwinden: Fluchtknopf, wenn ein Kampf kippt. Braucht Blitzstrahlpulver vom Händler.", en = "Stops your attack and uses Vanish: the escape button when a fight goes wrong. Needs Flash Powder from a vendor.", fr = "Arrête l’attaque et utilise Disparition : le bouton de fuite quand un combat tourne mal. Nécessite Poudre éclipsante (marchand).", es = "Detiene el ataque y usa Esfumar: el botón de huida cuando un combate se tuerce. Necesita Partículas cegadoras (vendedor).", pt = "Para o ataque e usa Sumir: o botão de fuga quando o combate vai mal. Requer Pó de Clarão (vendedor).", ru = "Останавливает атаку и применяет «Исчезновение»: кнопка побега, когда бой идет плохо. Нужен «Воспламеняющийся порошок» (у торговца)." }
    },
    {
      key = "M08",
      level = 34,
      name = { de = "Blenden", en = "Blind", fr = "Cécité", es = "Ceguera", pt = "Cegar", ru = "Слепота" },
      body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {spell:2094}",
      icon = 136175,
      note = { de = "Blenden auf den Gegner unter dem Mauszeiger: ein zweiter Gegner ist bis zu 10 Sek. aus dem Kampf. Braucht Blendungspulver.", en = "Blind on the enemy under the mouse: a second enemy is out of the fight for up to 10 sec. Needs Blinding Powder.", fr = "Cécité sur l’ennemi sous la souris : un second ennemi est hors combat jusqu’à 10 s. Nécessite Poudre aveuglante.", es = "Ceguera al enemigo bajo el ratón: un segundo enemigo queda fuera de combate hasta 10 s. Necesita Polvo cegador.", pt = "Cegar no inimigo sob o mouse: um segundo inimigo fica fora do combate por até 10 s. Requer Pó Cegante.", ru = "«Ослепление» на врага под курсором: второй враг выходит из боя на 10 сек. Нужен «Ослепляющий порошок»." }
    },
    {
      key = "M09",
      level = 40,
      name = { de = "Burst", en = "Burst", fr = "Rafale", es = "Ráfaga", pt = "Explosão", ru = "Рывок" },
      body = "#showtooltip {spell:13750}\n/cast {spell:1259799}\n/cast {spell:13750}",
      icon = 136206,
      note = { de = "Elunes Licht (+10 % kritische Trefferchance) und Adrenalinrausch zusammen für schwere Gegner. Löst nur eines aus, ein zweites Mal drücken.", en = "Elune's Light (+10% critical strike chance) and Adrenaline Rush together for hard enemies. If only one fires, press it again.", fr = "Lumière d’Élune (+10 % de chances de coup critique) et Poussée d'adrénaline ensemble contre les ennemis coriaces. Si un seul se déclenche, appuyez une seconde fois.", es = "Luz de Elune (+10 % de prob. de crítico) y Subidón de adrenalina juntos contra enemigos duros. Si solo se activa uno, pulsa otra vez.", pt = "Luz de Eluna (+10% de chance de crítico) e Adrenalina juntos contra inimigos difíceis. Se só um ativar, aperte de novo.", ru = "«Свет Элуны» (+10% к шансу крит. удара) и «Выброс адреналина» вместе против трудных врагов. Если сработало одно, нажмите еще раз." },
      races = { "NIGHTELF" }
    },
    {
      key = "M10",
      level = 40,
      name = { de = "Burst", en = "Burst", fr = "Rafale", es = "Ráfaga", pt = "Explosão", ru = "Рывок" },
      body = "#showtooltip {spell:13750}\n/cast {spell:20572}\n/cast {spell:13750}",
      icon = 136206,
      note = { de = "Kochendes Blut (+10 % Angriffskraft) und Adrenalinrausch zusammen. Löst nur eines aus, ein zweites Mal drücken.", en = "Blood Fury (+10% Attack Power) and Adrenaline Rush together. If only one fires, press it again.", fr = "Fureur sanguinaire (+10 % de puissance d’attaque) et Poussée d'adrénaline ensemble. Si un seul se déclenche, appuyez une seconde fois.", es = "Furia sangrienta (+10 % de poder de ataque) y Subidón de adrenalina juntos. Si solo se activa uno, pulsa otra vez.", pt = "Fúria Sangrenta (+10% de poder de ataque) e Adrenalina juntos. Se só um ativar, aperte de novo.", ru = "«Кровавое неистовство» (+10% к силе атаки) и «Выброс адреналина» вместе. Если сработало одно, нажмите еще раз." },
      races = { "ORC" }
    },
    {
      key = "M11",
      level = 40,
      name = { de = "Burst", en = "Burst", fr = "Rafale", es = "Ráfaga", pt = "Explosão", ru = "Рывок" },
      body = "#showtooltip {spell:13750}\n/cast {spell:20554}\n/cast {spell:13750}",
      icon = 136206,
      note = { de = "Berserker (+10 % Angriffstempo) und Adrenalinrausch zusammen. Löst nur eines aus, ein zweites Mal drücken.", en = "Berserking (+10% attack speed) and Adrenaline Rush together. If only one fires, press it again.", fr = "Berserker (+10 % de vitesse d’attaque) et Poussée d'adrénaline ensemble. Si un seul se déclenche, appuyez une seconde fois.", es = "Iracundia (+10 % de velocidad de ataque) y Subidón de adrenalina juntos. Si solo se activa uno, pulsa otra vez.", pt = "Berserk (+10% de velocidade de ataque) e Adrenalina juntos. Se só um ativar, aperte de novo.", ru = "«Боевое исступление» (+10% к скорости атаки) и «Выброс адреналина» вместе. Если сработало одно, нажмите еще раз." },
      races = { "TROLL" }
    },
    {
      key = "M12",
      level = 40,
      name = { de = "Burst", en = "Burst", fr = "Rafale", es = "Ráfaga", pt = "Explosão", ru = "Рывок" },
      body = "#showtooltip {spell:13750}\n/cast {spell:1259812}\n/cast {spell:13750}",
      icon = 136206,
      note = { de = "Heureka! (8 Sek. 10 % billiger und 10 % mehr Schaden) und Adrenalinrausch zusammen. Löst nur eines aus, ein zweites Mal drücken.", en = "Eureka! (8 sec of 10% lower cost and 10% more damage) and Adrenaline Rush together. If only one fires, press it again.", fr = "Eurêka ! (8 s : coût -10 %, dégâts +10 %) et Poussée d'adrénaline ensemble. Si un seul se déclenche, appuyez une seconde fois.", es = "¡Eureka! (8 s: coste -10 %, daño +10 %) y Subidón de adrenalina juntos. Si solo se activa uno, pulsa otra vez.", pt = "Eureca! (8 s: custo -10%, dano +10%) e Adrenalina juntos. Se só um ativar, aperte de novo.", ru = "«Эврика!» (8 сек.: стоимость -10%, урон +10%) и «Выброс адреналина» вместе. Если сработало одно, нажмите еще раз." },
      races = { "GNOME" }
    },
    {
      key = "M13",
      level = 40,
      name = { de = "Burst", en = "Burst", fr = "Rafale", es = "Ráfaga", pt = "Explosão", ru = "Рывок" },
      body = "#showtooltip\n/cast {spell:13750}",
      icon = 136206,
      note = { de = "Adrenalinrausch für schwere Gegner, am besten mit Klingenwirbel gegen mehrere.", en = "Adrenaline Rush for hard enemies, best with Blade Flurry against several.", fr = "Poussée d'adrénaline contre les ennemis coriaces, idéalement avec Déluge de lames contre plusieurs.", es = "Subidón de adrenalina contra enemigos duros, mejor con Ráfaga con espada contra varios.", pt = "Adrenalina contra inimigos difíceis, melhor com Rajada de Lâminas contra vários.", ru = "«Выброс адреналина» против трудных врагов, лучше с «Шквал клинков» против нескольких." },
      races = { "HUMAN", "DWARF", "UNDEAD", "SKYBORNE" }
    },
    {
      key = "M14",
      level = 1,
      name = { de = "Schatten", en = "Meld", fr = "Ombre", es = "Sombras", pt = "Sombra", ru = "Тень" },
      body = "#showtooltip\n/stopattack\n/cast {spell:20580}",
      icon = 132089,
      note = { de = "Stoppt den Angriff und setzt Schattenmimik. Im Kampf senkt es die Bedrohung (dann 2 Min. Abklingzeit); ein zweiter Fluchtknopf neben Verschwinden.", en = "Stops your attack and uses Shadowmeld. In combat it drops your threat (then a 2 min cooldown); a second escape button next to Vanish.", fr = "Arrête l’attaque et utilise Camouflage dans l'ombre. En combat, il réduit votre menace (recharge de 2 min) ; un second bouton de fuite à côté de Disparition.", es = "Detiene el ataque y usa Fusión de las Sombras. En combate reduce tu amenaza (luego 2 min de reutilización); un segundo botón de huida junto a Esfumar.", pt = "Para o ataque e usa Fusão Sombria. Em combate reduz sua ameaça (depois 2 min de recarga); um segundo botão de fuga ao lado de Sumir.", ru = "Останавливает атаку и применяет «Слиться с тенью». В бою снижает угрозу (затем восстановление 2 мин.); вторая кнопка побега рядом с «Исчезновение»." },
      races = { "NIGHTELF" }
    }
  },
  tips = {
    {
      level = 1,
      text = { de = "Du startest mit Dolch und Verstohlenheit. Schleich dich an, eröffne mit M01, ab 3 Combopunkten Ausweiden. Energie lädt ständig nach, also Kämpfe zügig hintereinander ziehen.", en = "You start with a dagger and Stealth. Sneak up, open with M01, use Eviscerate from 3 combo points. Energy refills all the time, so chain your fights.", fr = "Vous commencez avec une dague et Camouflage. Approchez furtivement, ouvrez avec M01, Eviscération dès 3 points de combo. L’énergie se recharge sans arrêt, enchaînez les combats.", es = "Empiezas con una daga y Sigilo. Acércate a escondidas, abre con M01 y usa Eviscerar desde 3 puntos de combo. La energía se recarga sin parar: encadena combates.", pt = "Você começa com uma adaga e Furtividade. Aproxime-se furtivamente, abra com M01 e use Eviscerar a partir de 3 pontos de combo. A energia recarrega sem parar: emende os combates.", ru = "Вы начинаете с кинжалом и «Незаметность». Подкрадывайтесь, начинайте с M01, с 3 приемов в серии — «Потрошение». Энергия восполняется постоянно, деритесь без пауз." }
    },
    {
      level = 4,
      text = { de = "Meucheln geht mit dem Startdolch von hinten. Taschendiebstahl vor dem Angriff bringt Kleingeld und wird für Klassenquests gebraucht.", en = "Backstab works with your starting dagger from behind. Pick Pocket before attacking gives small change and is needed for class quests.", fr = "Attaque sournoise fonctionne avec la dague de départ, par derrière. Vol à la tire avant d’attaquer rapporte un peu d’argent et sert aux quêtes de classe.", es = "Puñalada funciona con la daga inicial por la espalda. Robar antes de atacar da algo de dinero y se necesita en misiones de clase.", pt = "Punhalada pelas Costas funciona com a adaga inicial pelas costas. Bater Carteira antes de atacar rende trocados e é exigido em missões de classe.", ru = "«Удар в спину» работает с начальным кинжалом со спины. «Обшаривание карманов» перед атакой дает мелочь и нужен для классовых заданий." }
    },
    {
      level = 8,
      text = { de = "Entrinnen ist dein Notknopf, wenn zwei Gegner auf dich einschlagen. Solarplexus verschafft dir 4 Sek., um zu verbinden oder hinter den Gegner zu gehen.", en = "Evasion is your emergency button when two enemies hit you. Gouge buys 4 sec to bandage or step behind the enemy.", fr = "Evasion est votre bouton d’urgence quand deux ennemis vous frappent. Suriner vous donne 4 s pour vous bander ou passer derrière l’ennemi.", es = "Evasión es tu botón de emergencia cuando te golpean dos enemigos. Incapacitación te da 4 s para vendarte o ponerte detrás.", pt = "Evasão é seu botão de emergência quando dois inimigos batem em você. Esfaquear dá 4 s para se enfaixar ou ir para trás do inimigo.", ru = "«Ускользание» — экстренная кнопка, когда вас бьют двое. «Парализующий удар» дает 4 сек., чтобы перевязаться или зайти врагу за спину." }
    },
    {
      level = 10,
      text = { de = "Erster Talentpunkt. Ab jetzt zwei Waffen tragen, die langsamere in die Waffenhand. Zerhäckseln mit 1–2 Punkten vor längeren Kämpfen (M02 mit Umschalttaste).", en = "First talent point. From now on wield two weapons, the slower one in the main hand. Slice and Dice with 1–2 points before longer fights (M02 with Shift).", fr = "Premier point de talent. Portez désormais deux armes, la plus lente en main droite. Débiter avec 1–2 points avant les combats longs (M02 avec Maj).", es = "Primer punto de talento. Desde ahora lleva dos armas, la más lenta en la mano principal. Hacer picadillo con 1–2 puntos antes de combates largos (M02 con Mayús).", pt = "Primeiro ponto de talento. A partir de agora use duas armas, a mais lenta na mão principal. Retalhar com 1–2 pontos antes de combates longos (M02 com Shift).", ru = "Первое очко таланта. Теперь носите два оружия, более медленное в правой руке. «Мясорубка» с 1–2 очками перед долгими боями (M02 с Shift)." }
    },
    {
      level = 12,
      text = { de = "Tritt unterbricht Zauber; Heiler und Zauberer zuerst treten (M06).", en = "Kick interrupts spells; kick healers and casters first (M06).", fr = "Coup de pied interrompt les sorts ; frappez d’abord soigneurs et lanceurs (M06).", es = "Patada interrumpe hechizos; patea primero a sanadores y lanzadores (M06).", pt = "Chute interrompe feitiços; chute primeiro curandeiros e conjuradores (M06).", ru = "«Пинок» прерывает заклинания; сначала пинайте лекарей и заклинателей (M06)." }
    },
    {
      level = 14,
      text = { de = "Ab jetzt aus Verstohlenheit mit Erdrosseln eröffnen, wenn du hinter den Gegner kommst (M03).", en = "From now on open from Stealth with Garrote when you get behind the enemy (M03).", fr = "Désormais, ouvrez depuis Camouflage avec Garrot quand vous êtes derrière l’ennemi (M03).", es = "Desde ahora abre desde Sigilo con Garrote cuando estés detrás del enemigo (M03).", pt = "A partir de agora abra de Furtividade com Garrote quando estiver atrás do inimigo (M03).", ru = "Теперь начинайте из «Незаметность» с «Гаррота», если зашли врагу за спину (M03)." }
    },
    {
      level = 18,
      text = { de = "Neu: Bereitschaft. Gehe mit voller Energie in den Kampf, dann kostet die erste Fähigkeit 10 weniger. Nicht jeden Gegner aus Verstohlenheit anschleichen: das kostet oft mehr Zeit, als es spart.", en = "New: Poised. Enter fights with full Energy and your first ability costs 10 less. Don't sneak up on every enemy in Stealth: it often costs more time than it saves.", fr = "Nouveau : En garde. Entrez en combat avec l’énergie pleine, la première technique coûte 10 de moins. Inutile d’approcher chaque ennemi en Camouflage : cela coûte souvent plus de temps que cela n’en fait gagner.", es = "Nuevo: Disposición. Entra en combate con la energía llena y tu primera habilidad cuesta 10 menos. No te acerques a cada enemigo en Sigilo: suele costar más tiempo del que ahorra.", pt = "Novo: Presteza. Entre em combate com energia cheia e a primeira habilidade custa 10 a menos. Não se aproxime de todo inimigo em Furtividade: costuma custar mais tempo do que economiza.", ru = "Новое: «Собранность». Начинайте бой с полной энергией, и первый прием стоит на 10 меньше. Не подкрадывайтесь к каждому врагу в «Незаметность»: часто это отнимает больше времени, чем экономит." }
    },
    {
      level = 20,
      text = { de = "Nach der Gift-Quest Sofort wirkendes Gift auf beide Waffen, gegen Fliehende Verkrüppelndes Gift. Riposte jedes Mal nutzen, wenn sie nach einem Parieren aufleuchtet.", en = "After the poison quest put Instant Poison on both weapons, Crippling Poison against runners. Use Riposte every time it lights up after a parry.", fr = "Après la quête des poisons, Poison instantané sur les deux armes, Poison affaiblissant contre les fuyards. Utilisez Riposte à chaque fois qu’elle s’allume après une parade.", es = "Tras la misión de venenos, Veneno instantáneo en ambas armas y Veneno entorpecedor contra los que huyen. Usa Estocada cada vez que se ilumine tras una parada.", pt = "Depois da missão de venenos, Veneno Instantâneo nas duas armas e Veneno Debilitante contra quem foge. Use Ripostar sempre que acender após aparar.", ru = "После задания на яды наносите «Быстродействующий яд» на оба оружия, против беглецов — «Калечащий яд». Применяйте «Ответный удар» каждый раз после парирования." }
    },
    {
      level = 22,
      text = { de = "Verschwinden (M07) rettet dich aus verlorenen Kämpfen; Blitzstrahlpulver immer dabeihaben.", en = "Vanish (M07) saves you from lost fights; always carry Flash Powder.", fr = "Disparition (M07) vous sauve des combats perdus ; ayez toujours Poudre éclipsante sur vous.", es = "Esfumar (M07) te salva de combates perdidos; lleva siempre Partículas cegadoras.", pt = "Sumir (M07) salva você de combates perdidos; tenha sempre Pó de Clarão.", ru = "«Исчезновение» (M07) спасает из проигранных боев; всегда носите «Воспламеняющийся порошок»." }
    },
    {
      level = 24,
      text = { de = "Neu: Scharfe Klinge. Kostet 5 Energie und gibt 15 zurück, alle 10 Sek. Immer drücken, wenn die Energie knapp ist; trifft nie daneben.", en = "New: Shank. Costs 5 Energy and returns 15, every 10 sec. Press it whenever Energy runs low; it never misses.", fr = "Nouveau : Surin. Coûte 5 points d’énergie et en rend 15, toutes les 10 s. Utilisez-le dès que l’énergie manque ; il ne rate jamais.", es = "Nuevo: Apuñalar. Cuesta 5 de energía y devuelve 15, cada 10 s. Púlsalo cuando te falte energía; nunca falla.", pt = "Novo: Estocar. Custa 5 de energia e devolve 15, a cada 10 s. Use sempre que a energia faltar; nunca erra.", ru = "Новое: «Подлый удар». Стоит 5 ед. энергии и возвращает 15, раз в 10 сек. Жмите, когда энергии мало; никогда не промахивается." }
    },
    {
      level = 26,
      text = { de = "Fieser Trick ist jetzt die beste Eröffnung (M04). Danach Finsterer Stoß bis 5 Punkte und Ausweiden, bevor der Gegner wieder handeln kann.", en = "Cheap Shot is now the best opener (M04). Then Sinister Strike to 5 points and Eviscerate before the enemy can act again.", fr = "Coup bas est désormais la meilleure ouverture (M04). Ensuite Attaque pernicieuse jusqu’à 5 points et Eviscération avant que l’ennemi ne réagisse.", es = "Golpe bajo es ahora la mejor apertura (M04). Después Golpe siniestro hasta 5 puntos y Eviscerar antes de que el enemigo reaccione.", pt = "Golpe Baixo agora é a melhor abertura (M04). Depois Golpe Sinistro até 5 pontos e Eviscerar antes que o inimigo reaja.", ru = "«Подлый трюк» теперь лучшее начало (M04). Затем «Коварный удар» до 5 очков и «Потрошение», пока враг не опомнился." }
    },
    {
      level = 30,
      text = { de = "Klingenwirbel gegen zwei oder mehr Gegner zünden. Nierenhieb betäubt nach einem Kampfbeginn ein zweites Mal; Zauberer damit festhalten.", en = "Use Blade Flurry against two or more enemies. Kidney Shot stuns a second time after your opener; hold casters with it.", fr = "Activez Déluge de lames contre deux ennemis ou plus. Aiguillon perfide étourdit une seconde fois après l’ouverture ; immobilisez ainsi les lanceurs.", es = "Usa Ráfaga con espada contra dos o más enemigos. Golpe a los riñones aturde otra vez tras la apertura; sujeta así a los lanzadores.", pt = "Use Rajada de Lâminas contra dois ou mais inimigos. Golpe no Rim atordoa de novo depois da abertura; segure conjuradores com ele.", ru = "Применяйте «Шквал клинков» против двух и более врагов. «Удар по почкам» оглушает еще раз после начала боя; так удерживайте заклинателей." }
    },
    {
      level = 34,
      text = { de = "Blenden (M08) nimmt einen zweiten Gegner aus dem Kampf. Blendungspulver selbst herstellen, das Rezept gibt es jetzt beim Lehrer.", en = "Blind (M08) takes a second enemy out of the fight. Make Blinding Powder yourself; the recipe is at the trainer now.", fr = "Cécité (M08) met un second ennemi hors combat. Fabriquez vous-même Poudre aveuglante ; la recette est désormais chez le maître.", es = "Ceguera (M08) saca a un segundo enemigo del combate. Fabrica tú mismo Polvo cegador; la receta ya está en el instructor.", pt = "Cegar (M08) tira um segundo inimigo do combate. Faça Pó Cegante você mesmo; a receita agora está no instrutor.", ru = "«Ослепление» (M08) выводит из боя второго врага. Делайте «Ослепляющий порошок» сами; рецепт теперь у учителя." }
    },
    {
      level = 40,
      text = { de = "Adrenalinrausch gelernt: mit Klingenwirbel gegen Gruppen, allein gegen Elitegegner. M09–M13 legen dazu deine Volksfähigkeit auf denselben Knopf.", en = "Adrenaline Rush learned: with Blade Flurry against groups, alone against elites. M09–M13 put your racial on the same button.", fr = "Poussée d'adrénaline apprise : avec Déluge de lames contre les groupes, seule contre les élites. M09–M13 placent votre technique raciale sur le même bouton.", es = "Subidón de adrenalina aprendida: con Ráfaga con espada contra grupos, sola contra élites. M09–M13 ponen tu habilidad racial en el mismo botón.", pt = "Adrenalina aprendida: com Rajada de Lâminas contra grupos, sozinha contra elites. M09–M13 colocam sua habilidade racial no mesmo botão.", ru = "«Выброс адреналина» изучен: с «Шквал клинков» против групп, отдельно против элиты. M09–M13 добавляют вашу расовую способность на ту же кнопку." }
    },
    {
      level = 44,
      text = { de = "Scharfe Klinge Rang 2 gibt 25 Energie zurück, mit Blitzender Stahl 40 alle 8 Sek. Ab jetzt läuft die Energie selten leer.", en = "Shank rank 2 returns 25 Energy, 40 every 8 sec with Flash of Steel. From now on you rarely run out of Energy.", fr = "Surin rang 2 rend 25 points d’énergie, 40 toutes les 8 s avec L’éclat de l’acier. Vous manquerez rarement d’énergie désormais.", es = "Apuñalar rango 2 devuelve 25 de energía, 40 cada 8 s con Destello de acero. A partir de ahora rara vez te faltará energía.", pt = "Estocar grau 2 devolve 25 de energia, 40 a cada 8 s com Clarão de Aço. A partir de agora a energia raramente acaba.", ru = "«Подлый удар» 2-го ранга возвращает 25 энергии, с «Блеск стали» — 40 каждые 8 сек. Теперь энергия кончается редко." }
    },
    {
      level = 48,
      text = { de = "Ab Stufe 48 geben die meisten Quests Gold. Mit 60 gibt es in Forever kein Gold für Quest-Erfahrung mehr: Quests nicht für später aufheben.", en = "From level 48 most quests give gold. At 60 Forever gives no gold for quest experience: don't save quests for later.", fr = "Dès le niveau 48, la plupart des quêtes donnent de l’or. Au niveau 60, Forever ne convertit plus l’expérience en or : ne gardez pas de quêtes pour plus tard.", es = "Desde el nivel 48 la mayoría de misiones dan oro. A nivel 60 Forever ya no da oro por la experiencia: no guardes misiones para luego.", pt = "A partir do nível 48 a maioria das missões dá ouro. No 60 o Forever não dá ouro pela experiência: não guarde missões para depois.", ru = "С 48-го уровня большинство заданий дает золото. На 60-м Forever не платит золотом за опыт: не откладывайте задания на потом." }
    },
    {
      level = 58,
      text = { de = "Vor 60 Trefferwert sammeln: gegen Bosse brauchen Spezialangriffe 8 % und Gifte 17 %, denn Gifte treffen wie Zauber. Für automatische Angriffe mit zwei Waffen nennt Icy Veins 27 %, Method 29 % (zu prüfen). Talent Präzision zählt für Waffen und Gifte.", en = "Collect Hit before 60: against bosses special attacks need 8% and poisons 17%, since poisons hit like spells. For dual-wield auto attacks Icy Veins names 27%, Method 29% (to be checked). The Precision talent counts for weapons and poisons.", fr = "Avant 60, accumulez du toucher : contre les boss, les techniques demandent 8 % et les poisons 17 %, car les poisons touchent comme des sorts. Pour les attaques automatiques à deux armes, Icy Veins indique 27 %, Method 29 % (à vérifier). Le talent Précision compte pour les armes et les poisons.", es = "Antes del 60 acumula golpe: contra jefes las habilidades necesitan 8 % y los venenos 17 %, porque los venenos golpean como hechizos. Para los ataques automáticos con dos armas, Icy Veins indica 27 % y Method 29 % (por comprobar). El talento Precisión cuenta para armas y venenos.", pt = "Antes do 60, acumule acerto: contra chefes as habilidades precisam de 8% e os venenos de 17%, pois venenos acertam como feitiços. Para ataques automáticos com duas armas, Icy Veins indica 27% e Method 29% (a verificar). O talento Precisão conta para armas e venenos.", ru = "До 60-го собирайте меткость: против боссов приемам нужно 8%, ядам 17%, потому что яды попадают как заклинания. Для автоатак с двумя оружиями Icy Veins называет 27%, Method — 29% (требует проверки). Талант «Точность» учитывается для оружия и ядов." }
    },
    {
      level = 60,
      text = { de = "Mit 60: Gifte auf den höchsten Rang, Sofort wirkendes Gift in die Waffenhand, Tödliches Gift in die Schildhand. Für Schlachtzüge die Notizen „Endgame“ lesen.", en = "At 60: poisons to the highest rank, Instant Poison on the main hand, Deadly Poison on the off-hand. For raids read the “Endgame” notes.", fr = "Au niveau 60 : poisons au rang le plus haut, Poison instantané en main droite, Poison mortel en main gauche. Pour les raids, lisez les notes « Endgame ».", es = "A nivel 60: venenos al rango más alto, Veneno instantáneo en la mano principal y Veneno mortal en la secundaria. Para bandas, lee las notas «Endgame».", pt = "No 60: venenos no grau mais alto, Veneno Instantâneo na mão principal e Veneno Mortal na secundária. Para raides, leia as notas “Endgame”.", ru = "На 60-м: яды высшего ранга, «Быстродействующий яд» на правую руку, «Смертельный яд» на левую. Для рейдов читайте заметки «Endgame»." }
    }
  },
  notes = {
    {
      title = { de = "Energie in Forever", en = "Energy in Forever", fr = "L’énergie dans Forever", es = "La energía en Forever", pt = "Energia no Forever", ru = "Энергия в Forever" },
      text = { de = "Neu sind Bereitschaft (ab 18: mit voller Energie außerhalb des Kampfes kostet die nächste Fähigkeit 10 weniger, mit Gelassenheit 20) und Scharfe Klinge (ab 24: kostet 5 Energie, gibt 15 zurück, ab 44 25). Mit Blitzender Stahl wird Scharfe Klinge zur Energiequelle, Adrenalinrausch verdoppelt 15 Sek. die Energieregeneration, Lebenskraft hebt die maximale Energie.", en = "New are Poised (from 18: at full Energy out of combat your next ability costs 10 less, 20 with Composure) and Shank (from 24: costs 5 Energy, returns 15, 25 from 44). With Flash of Steel Shank becomes an Energy source, Adrenaline Rush doubles Energy regeneration for 15 sec, Vigor raises maximum Energy.", fr = "Nouveaux : En garde (dès 18 : énergie pleine hors combat, la technique suivante coûte 10 de moins, 20 avec Sang-froid) et Surin (dès 24 : coûte 5 points d’énergie, en rend 15, 25 dès 44). Avec L’éclat de l’acier, Surin devient une source d’énergie, Poussée d'adrénaline double la régénération d’énergie pendant 15 s, Vigueur augmente l’énergie maximum.", es = "Nuevos: Disposición (desde el 18: con la energía llena fuera de combate la siguiente habilidad cuesta 10 menos, 20 con Compostura) y Apuñalar (desde el 24: cuesta 5 de energía y devuelve 15, 25 desde el 44). Con Destello de acero, Apuñalar se vuelve una fuente de energía; Subidón de adrenalina duplica la regeneración de energía 15 s y Vigor sube la energía máxima.", pt = "Novos: Presteza (a partir do 18: com energia cheia fora de combate a próxima habilidade custa 10 a menos, 20 com Compostura) e Estocar (a partir do 24: custa 5 de energia e devolve 15, 25 a partir do 44). Com Clarão de Aço, Estocar vira fonte de energia; Adrenalina dobra a regeneração de energia por 15 s e Viril aumenta a energia máxima.", ru = "Новое: «Собранность» (с 18-го: при полной энергии вне боя следующий прием стоит на 10 меньше, с «Самообладание» на 20) и «Подлый удар» (с 24-го: стоит 5 энергии, возвращает 15, с 44-го 25). С «Блеск стали» «Подлый удар» становится источником энергии, «Выброс адреналина» на 15 сек. удваивает восполнение энергии, «Неутомимость» повышает максимум энергии." }
    },
    {
      title = { de = "Gifte", en = "Poisons", fr = "Poisons", es = "Venenos", pt = "Venenos", ru = "Яды" },
      text = { de = "Gifte gibt es ab 20 aus der Klassenquest, weitere Rezepte beim Lehrer, Zutaten bei Händlern für Gifte. In Forever haben Gifte mehr Ladungen, ihr Schaden wächst mit der Angriffskraft und sie folgen der Trefferchance für Zauber. Beim Leveln Sofort wirkendes Gift auf beide Waffen, Verkrüppelndes Gift gegen Fliehende. Seit dem 25. Nov. sind Gifte und Blendungspulver vorübergehend seelengebunden, wegen eines Fehlers.", en = "Poisons comes from the class quest at 20, more recipes from the trainer, reagents from poison vendors. In Forever poisons have more charges, their damage grows with Attack Power and they use spell hit chance. While levelling Instant Poison on both weapons, Crippling Poison against runners. Since 25 Nov poisons and Blinding Powder are temporarily bind on pickup because of a bug.", fr = "Poisons s’obtient avec la quête de classe du niveau 20, les autres recettes chez le maître, les composants chez les marchands de poisons. Dans Forever, les poisons ont plus de charges, leurs dégâts augmentent avec la puissance d’attaque et ils suivent le toucher des sorts. En montée de niveau, Poison instantané sur les deux armes, Poison affaiblissant contre les fuyards. Depuis le 25 nov., les poisons et Poudre aveuglante sont temporairement liés quand ramassés, à cause d’un bug.", es = "Venenos se obtiene con la misión de clase del 20, más recetas con el instructor y componentes con los vendedores de venenos. En Forever los venenos tienen más cargas, su daño crece con el poder de ataque y siguen la prob. de golpe de hechizos. Al subir de nivel, Veneno instantáneo en ambas armas y Veneno entorpecedor contra los que huyen. Desde el 25 de nov. los venenos y Polvo cegador se ligan al recogerlos de forma temporal por un error.", pt = "Venenos vem da missão de classe do 20, outras receitas do instrutor e reagentes dos vendedores de venenos. No Forever os venenos têm mais cargas, o dano cresce com o poder de ataque e seguem a chance de acerto de feitiços. Ao subir de nível, Veneno Instantâneo nas duas armas e Veneno Debilitante contra quem foge. Desde 25 de nov. venenos e Pó Cegante estão temporariamente vinculados ao coletar por causa de um erro.", ru = "«Яды» дает классовое задание на 20-м, остальные рецепты — учитель, реагенты — торговцы ядами. В Forever у ядов больше зарядов, урон растет с силой атаки, а попадание считается как у заклинаний. При прокачке «Быстродействующий яд» на оба оружия, «Калечащий яд» против беглецов. С 25 нояб. яды и «Ослепляющий порошок» временно становятся персональными при поднятии из-за ошибки." }
    },
    {
      title = { de = "Waffen", en = "Weapons", fr = "Armes", es = "Armas", pt = "Armas", ru = "Оружие" },
      text = { de = "Langsame Waffe in die Waffenhand für mehr Schaden pro Finsterer Stoß, schnelle in die Schildhand für mehr Gift-Treffer. Mit Niedermetzeln passt jede Waffenart; Schwert und Axt geben Extraangriffe. Einhand-Äxte sind für Schurken neu. Willst du später auf Dolche wechseln, die optionalen Ränge von Meucheln und Hinterhalt nachholen.", en = "A slow weapon in the main hand for more damage per Sinister Strike, a fast one in the off-hand for more poison hits. With Hack and Slash any weapon type works; swords and axes give extra attacks. One-handed axes are new for rogues. If you switch to daggers later, catch up on the optional ranks of Backstab and Ambush.", fr = "Arme lente en main droite pour plus de dégâts par Attaque pernicieuse, arme rapide en main gauche pour plus de poisons. Avec Taillader et trancher, tout type d’arme convient ; épées et haches donnent des attaques supplémentaires. Les haches à une main sont nouvelles pour les voleurs. Si vous passez aux dagues, rattrapez les rangs facultatifs de Attaque sournoise et Embuscade.", es = "Arma lenta en la mano principal para más daño por Golpe siniestro y rápida en la secundaria para más venenos. Con Cortar y rebanar sirve cualquier tipo; espadas y hachas dan ataques adicionales. Las hachas de una mano son nuevas para los pícaros. Si pasas a dagas, recupera los rangos opcionales de Puñalada y Emboscada.", pt = "Arma lenta na mão principal para mais dano por Golpe Sinistro e rápida na secundária para mais venenos. Com Carnificina qualquer tipo serve; espadas e machados dão ataques extras. Machados de uma mão são novidade para ladinos. Se mudar para adagas, recupere os graus opcionais de Punhalada pelas Costas e Emboscar.", ru = "Медленное оружие в правую руку — больше урона от «Коварный удар», быстрое в левую — больше ядов. С «Руби, кромсай!» подходит любое оружие; мечи и топоры дают дополнительные атаки. Одноручные топоры для разбойников в новинку. Если перейдете на кинжалы, доучите необязательные ранги «Удар в спину» и «Внезапный удар»." }
    },
    {
      title = { de = "Endgame: Schlachtzüge", en = "Endgame: raids", fr = "Endgame : raids", es = "Endgame: bandas", pt = "Endgame: raides", ru = "Endgame: рейды" },
      text = { de = "Zum Start gab es keine Schlachtzüge. Ab dem 9. Dez. 2026 öffnen Onyxias Hort (40 Spieler, mit Zugangsquest), Barrow Deeps (neu, 10 Spieler) und Hyjal Summit (neu, 20 Spieler, mit Set-Ausrüstung). Der Schlachtzug Geschmolzener Kern kommt später neu gestaltet zurück. Weltbuffs enden beim Betreten eines Schlachtzugs. Vorher Dungeon-Ausrüstung und Trefferwert sammeln. Die neuen Schlachtzüge stehen hier mit englischem Namen (zu prüfen).", en = "There were no raids at launch. From 9 Dec 2026 Onyxia's Lair (40 players, with attunement), Barrow Deeps (new, 10 players) and Hyjal Summit (new, 20 players, with tier sets) open. Molten Core returns later, reworked. World buffs end when you enter a raid. Gather dungeon gear and Hit before that. The new raids are named in English here (to be checked).", fr = "Aucun raid au lancement. À partir du 9 déc. 2026 ouvrent Repaire d'Onyxia (40 joueurs, avec harmonisation), Barrow Deeps (nouveau, 10 joueurs) et Hyjal Summit (nouveau, 20 joueurs, avec ensembles). Cœur du Magma reviendra plus tard, remanié. Les buffs mondiaux disparaissent en entrant dans un raid. D’ici là, réunissez de l’équipement de donjon et du toucher. Les nouveaux raids portent ici leur nom anglais (à vérifier).", es = "No había bandas en el lanzamiento. Desde el 9 de dic. de 2026 abren Guarida de Onyxia (40 jugadores, con requisito de acceso), Barrow Deeps (nueva, 10 jugadores) y Hyjal Summit (nueva, 20 jugadores, con conjuntos). Núcleo de Magma volverá más tarde, renovado. Los beneficios de mundo terminan al entrar en una banda. Antes reúne equipo de mazmorra y golpe. Las bandas nuevas figuran aquí con su nombre en inglés (por comprobar).", pt = "Não havia raides no lançamento. A partir de 9 de dez. de 2026 abrem Covil de Onyxia (40 jogadores, com sintonização), Barrow Deeps (nova, 10 jogadores) e Hyjal Summit (nova, 20 jogadores, com conjuntos). Núcleo Derretido volta depois, reformulado. Bônus de mundo acabam ao entrar numa raide. Antes disso, junte equipamento de masmorra e acerto. As raides novas aparecem aqui com o nome em inglês (a verificar).", ru = "На старте рейдов не было. С 9 дек. 2026 открываются Логово Ониксии (40 игроков, с допуском), Barrow Deeps (новый, 10 игроков) и Hyjal Summit (новый, 20 игроков, с комплектами). Огненные Недра вернется позже в новом виде. Мировые баффы пропадают при входе в рейд. До этого собирайте снаряжение из подземелий и меткость. Новые рейды названы здесь по-английски (требует проверки)." }
    },
    {
      title = { de = "Endgame: Talente", en = "Endgame: talents", fr = "Endgame : talents", es = "Endgame: talentos", pt = "Endgame: talentos", ru = "Endgame: таланты" },
      text = { de = "Echte Schlachtzugs-Auswertungen gibt es noch nicht. Simulationen (Stand 29. Nov.) sehen gegen ein Ziel Meucheln mit Verstümmeln (zwei Dolche) und Täuschung mit Blutsturz und Schicksal besiegeln etwa gleichauf, Kampf etwas dahinter; gegen mehrere Ziele liegt Kampf vorn. Empfehlung: Kampf (dieser Pfad) für Dungeons und Gruppen, als zweite Talentverteilung ab 40 Verstümmeln mit Dolchen. Einen fertigen Talentbaum kannst du im Import-Fenster als talentsforever-Link übernehmen. (zu prüfen)", en = "There are no real raid logs yet. Simulations (as of 29 Nov) put Assassination with Mutilate (two daggers) and Subtlety with Hemorrhage and Seal Fate about level against one target, Combat a little behind; against several targets Combat leads. Recommendation: Combat (this path) for dungeons and groups, and Mutilate with daggers as a second spec from 40. You can load a finished talent build as a talentsforever link in the import window. (to be checked)", fr = "Il n’existe pas encore de vrais relevés de raid. Les simulations (au 29 nov.) placent Assassinat avec Estropier (deux dagues) et Finesse avec Hémorragie et Scelle le destin à égalité contre une cible, Combat un peu derrière ; contre plusieurs cibles, Combat est devant. Conseil : Combat (cette voie) pour les donjons et groupes, Estropier aux dagues en seconde spécialisation dès 40. Vous pouvez charger un arbre complet par lien talentsforever dans la fenêtre d’importation. (à vérifier)", es = "Aún no hay registros reales de banda. Las simulaciones (a 29 de nov.) ponen a Asesinato con Mutilar (dos dagas) y Sutileza con Hemorragia y Sello del destino casi iguales contra un objetivo, Combate algo detrás; contra varios objetivos gana Combate. Recomendación: Combate (esta ruta) para mazmorras y grupos y Mutilar con dagas como segunda especialización desde el 40. Puedes cargar un árbol completo con un enlace de talentsforever en la ventana de importación. (por comprobar)", pt = "Ainda não há registros reais de raide. Simulações (em 29 de nov.) põem Assassinato com Mutilar (duas adagas) e Subterfúgio com Hemorragia e Selar o Destino quase empatados contra um alvo, Combate um pouco atrás; contra vários alvos Combate lidera. Recomendação: Combate (esta rota) para masmorras e grupos e Mutilar com adagas como segunda especialização a partir do 40. Você pode carregar uma árvore pronta por link do talentsforever na janela de importação. (a verificar)", ru = "Реальных рейдовых логов пока нет. Симуляции (на 29 нояб.) ставят «Ликвидацию» с «Расправа» (два кинжала) и «Скрытность» с «Кровоизлияние» и «Печать судьбы» примерно вровень против одной цели, «Бой» чуть позади; против нескольких целей «Бой» впереди. Совет: «Бой» (этот путь) для подземелий и групп, «Расправа» с кинжалами — вторая специализация с 40-го. Готовое дерево можно загрузить ссылкой talentsforever в окне импорта. (требует проверки)" }
    },
    {
      title = { de = "Endgame: Vorbereitung", en = "Endgame: preparation", fr = "Endgame : préparation", es = "Endgame: preparación", pt = "Endgame: preparação", ru = "Endgame: подготовка" },
      text = { de = "Trefferwert zuerst (8 % für Spezialangriffe gegen Bosse, Talent Präzision zählt mit), Waffenexperte senkt Ausweichen und Parieren. Gifte: Sofort wirkendes Gift in die Waffenhand, Tödliches Gift in die Schildhand; Wetzsteine stapeln in Forever mit Giften. Verbrauchsgüter: Disteltee für Energie, Elixiere für Beweglichkeit, Tränke und Essen. In der Gruppe: Tritt für Unterbrechungen, Finte gegen zu viel Bedrohung, Kopfnuss vor dem Kampf.", en = "Hit first (8% for special attacks against bosses, the Precision talent counts), Weapon Expertise lowers dodge and parry. Poisons: Instant Poison on the main hand, Deadly Poison on the off-hand; sharpening stones stack with poisons in Forever. Consumables: Thistle Tea for Energy, Agility elixirs, potions and food. In a group: Kick for interrupts, Feint against too much threat, Sap before the pull.", fr = "Le toucher d’abord (8 % pour les techniques contre les boss, le talent Précision compte), Expertise en armes réduit esquive et parade. Poisons : Poison instantané en main droite, Poison mortel en main gauche ; les pierres à aiguiser se cumulent avec les poisons dans Forever. Consommables : Thé de chardon pour l’énergie, élixirs d’agilité, potions et nourriture. En groupe : Coup de pied pour interrompre, Feinte contre trop de menace, Assommer avant l’engagement.", es = "Primero golpe (8 % para habilidades contra jefes, el talento Precisión cuenta); Experiencia con armas reduce esquivas y paradas. Venenos: Veneno instantáneo en la mano principal y Veneno mortal en la secundaria; en Forever las piedras de afilar se acumulan con los venenos. Consumibles: Té de cardo para la energía, elixires de agilidad, pociones y comida. En grupo: Patada para interrumpir, Amago contra el exceso de amenaza, Zapar antes del combate.", pt = "Primeiro acerto (8% para habilidades contra chefes, o talento Precisão conta); Aptidão com Arma reduz esquivas e aparadas. Venenos: Veneno Instantâneo na mão principal e Veneno Mortal na secundária; no Forever as pedras de amolar acumulam com venenos. Consumíveis: Chá de Cardo para energia, elixires de agilidade, poções e comida. Em grupo: Chute para interromper, Finta contra ameaça demais, Aturdir antes do combate.", ru = "Сначала меткость (8% для приемов против боссов, талант «Точность» учитывается), «Оружейное мастерство» снижает уклонение и парирование. Яды: «Быстродействующий яд» на правую руку, «Смертельный яд» на левую; в Forever точильные камни складываются с ядами. Расходники: «Артишоковый чай» для энергии, эликсиры ловкости, зелья и еда. В группе: «Пинок» для прерываний, «Ложный выпад» против лишней угрозы, «Ошеломление» до начала боя." }
    },
    {
      title = { de = "Vermächtnis und Leveln", en = "Legacy and levelling", fr = "Héritage et montée de niveau", es = "Legado y subida de nivel", pt = "Legado e evolução", ru = "Наследие и прокачка" },
      text = { de = "Das Vermächtnis-System gilt für den ganzen Account: Punkte aus 65 Herausforderungen, bis zu 16 je Figur. Für Schurken nützlich: Talentpunkte früher, mehr erholte Erfahrung, keine Händler-Reagenzien für Klassenfähigkeiten. Dungeon-Quests geben viel Erfahrung, Gegner im Dungeon weniger. Das Zelt aus der Lederverarbeitung gibt 5 % einer Stufe als erholte Erfahrung.", en = "The Legacy system is account-wide: points from 65 challenges, up to 16 per character. Useful for rogues: talent points earlier, more rested experience, no vendor reagents for class abilities. Dungeon quests give a lot of experience, dungeon enemies less. The Leatherworking tent gives 5% of a level as rested experience.", fr = "Le système d’héritage vaut pour tout le compte : des points gagnés par 65 défis, jusqu’à 16 par personnage. Utile aux voleurs : talents plus tôt, plus d’expérience reposée, pas de composants de marchand pour les techniques de classe. Les quêtes de donjon donnent beaucoup d’expérience, les ennemis de donjon moins. La tente du travail du cuir donne 5 % d’un niveau en expérience reposée.", es = "El sistema de legado es de toda la cuenta: puntos por 65 desafíos, hasta 16 por personaje. Útil para pícaros: puntos de talento antes, más experiencia de descanso, sin componentes de vendedor para habilidades de clase. Las misiones de mazmorra dan mucha experiencia, los enemigos de mazmorra menos. La tienda de peletería da un 5 % de un nivel como experiencia de descanso.", pt = "O sistema de legado vale para a conta toda: pontos por 65 desafios, até 16 por personagem. Útil para ladinos: pontos de talento mais cedo, mais experiência descansada, sem reagentes de vendedor para habilidades de classe. Missões de masmorra dão muita experiência, inimigos de masmorra menos. A barraca de couraria dá 5% de um nível como experiência descansada.", ru = "Система наследия общая для учетной записи: очки за 65 испытаний, до 16 на персонажа. Полезно разбойнику: таланты раньше, больше бонусного опыта, без реагентов от торговцев для классовых способностей. Задания подземелий дают много опыта, враги в подземельях — меньше. Палатка кожевника дает 5% уровня бонусного опыта." }
    },
    {
      title = { de = "Route für Nachtelfen", en = "Route for Night Elves", fr = "Itinéraire des elfes de la nuit", es = "Ruta de los elfos de la noche", pt = "Rota dos elfos noturnos", ru = "Маршрут ночных эльфов" },
      text = { de = "Mindeststufen: Teldrassil 1 -> Dunkelküste 10 -> Ashenvale 18 -> Tausend Nadeln 25 -> Desolace 30 -> Flusslande 35 (neu) -> Shen'dralas 40 (neu) -> Teufelswald und Azshara 45 -> Un'Goro-Krater 48 -> Winterspring 53 -> Silithus 55 -> Hyjal 60. Dazwischen passen Westfall, Rotkammgebirge, Sumpfland und Dämmerwald. Ein neues Schiff fährt vom Hafen von Stormwind nach Auberdine.", en = "Minimum levels: Teldrassil 1 -> Darkshore 10 -> Ashenvale 18 -> Thousand Needles 25 -> Desolace 30 -> Riverglades 35 (new) -> Shen'dralas 40 (new) -> Felwood and Azshara 45 -> Un'Goro Crater 48 -> Winterspring 53 -> Silithus 55 -> Mount Hyjal 60. Westfall, Redridge Mountains, Wetlands and Duskwood fit in between. A new ship sails from Stormwind Harbor to Auberdine.", fr = "Niveaux minimum : Teldrassil 1 -> Sombrivage (Darkshore) 10 -> Orneval 18 -> Mille pointes 25 -> Désolace 30 -> Rives Claires 35 (nouveau) -> Shen’dralas 40 (nouveau) -> Gangrebois (Felwood) et Azshara 45 -> Cratère d'Un'Goro 48 -> Berceau-de-l’Hiver 53 -> Silithus 55 -> Mont Hyjal 60. Marche de l'Ouest (Westfall), Les Carmines, Les Paluns et Bois de la Pénombre (Duskwood) s’intercalent. Un nouveau navire relie le Port de Hurlevent à Auberdine.", es = "Niveles mínimos: Teldrassil 1 -> Costa Oscura 10 -> Vallefresno 18 -> Las Mil Agujas 25 -> Desolace 30 -> Clarofluvial 35 (nueva) -> Shen'dralas 40 (nueva) -> Frondavil y Azshara 45 -> Cráter de Un'Goro 48 -> Cuna del Invierno 53 -> Silithus 55 -> Monte Hyjal 60. Entre medias encajan Páramos de Poniente, Montañas Crestagrana, Los Humedales y Bosque del Ocaso. Un barco nuevo va del Puerto de Ventormenta a Auberdine.", pt = "Níveis mínimos: Teldrassil 1 -> Costa Negra 10 -> Vale Gris 18 -> Mil Agulhas 25 -> Desolação 30 -> Sendas do Rio 35 (nova) -> Shen'dralas 40 (nova) -> Selva Maleva e Azshara 45 -> Cratera Un'Goro 48 -> Hibérnia 53 -> Silithus 55 -> Monte Hyjal 60. No meio cabem Cerro Oeste, Montanhas Cristarrubra, Pantanal e Floresta do Crepúsculo. Um navio novo vai do Porto de Ventobravo a Auberdine.", ru = "Минимальные уровни: Тельдрассил 1 -> Темные берега 10 -> Ясеневый лес 18 -> Тысяча Игл 25 -> Пустоши 30 -> Лесоречье 35 (новая) -> Шен'дралас 40 (новая) -> Оскверненный лес и Азшара 45 -> Кратер Ун'Горо 48 -> Зимние Ключи 53 -> Силитус 55 -> Гора Хиджал 60. Между ними подходят Западный Край, Красногорье, Болотина и Сумеречный лес. Новый корабль ходит из Порта Штормграда в Аубердин." },
      races = { "NIGHTELF" }
    },
    {
      title = { de = "Volk: Nachtelf", en = "Race: Night Elf", fr = "Race : Elfe de la nuit", es = "Raza: Elfo de la noche", pt = "Raça: Elfo Noturno", ru = "Раса: Ночной эльф" },
      text = { de = "Elunes Licht: 15 Sek. +10 % kritische Trefferchance, 3 Min. Abklingzeit, dein Burst mit Adrenalinrausch (M09). Schattenmimik geht in Forever auch im Kampf und senkt dann die Bedrohung (M14). Schnelligkeit: +1 % Ausweichen, +2 % Lauftempo, in Verstohlenheit schwerer zu entdecken. Irrwischgeist macht dich als Geist schneller. Eröffnungen wie Fieser Trick, Hinterhalt und Erdrosseln verlangen laut Spieldaten Verstohlenheit; aus Schattenmimik gehen sie nicht.", en = "Elune's Light: 15 sec of +10% critical strike chance, 3 min cooldown, your burst with Adrenaline Rush (M09). In Forever Shadowmeld also works in combat and then drops your threat (M14). Quickness: +1% dodge, +2% run speed, harder to detect in Stealth. Wisp Spirit makes you faster as a ghost. According to the game data, openers such as Cheap Shot, Ambush and Garrote require Stealth; they don't work from Shadowmeld.", fr = "Lumière d’Élune : 15 s de +10 % de chances de coup critique, 3 min de recharge, votre rafale avec Poussée d'adrénaline (M09). Dans Forever, Camouflage dans l'ombre fonctionne aussi en combat et réduit alors la menace (M14). Rapidité : +1 % d’esquive, +2 % de vitesse de course, plus difficile à repérer en Camouflage. Esprit feu follet vous rend plus rapide en fantôme. D’après les données du jeu, les ouvertures comme Coup bas, Embuscade et Garrot exigent Camouflage ; elles ne fonctionnent pas depuis Camouflage dans l'ombre.", es = "Luz de Elune: 15 s de +10 % de prob. de crítico, 3 min de reutilización, tu ráfaga con Subidón de adrenalina (M09). En Forever Fusión de las Sombras también funciona en combate y reduce tu amenaza (M14). Prontitud: +1 % de esquivar, +2 % de velocidad, más difícil de detectar en Sigilo. Espíritu de fuego fatuo te hace más rápido como espíritu. Según los datos del juego, las aperturas como Golpe bajo, Emboscada y Garrote requieren Sigilo; desde Fusión de las Sombras no funcionan.", pt = "Luz de Eluna: 15 s de +10% de chance de crítico, 3 min de recarga, sua explosão com Adrenalina (M09). No Forever Fusão Sombria também funciona em combate e reduz sua ameaça (M14). Rapidez: +1% de esquiva, +2% de velocidade, mais difícil de detectar em Furtividade. Espírito de Fogo-fátuo deixa você mais rápido como espírito. Pelos dados do jogo, aberturas como Golpe Baixo, Emboscar e Garrote exigem Furtividade; a partir de Fusão Sombria não funcionam.", ru = "«Свет Элуны»: 15 сек. +10% к шансу крит. удара, восстановление 3 мин., ваш рывок вместе с «Выброс адреналина» (M09). В Forever «Слиться с тенью» работает и в бою, снижая угрозу (M14). «Расторопность»: +1% к уклонению, +2% к скорости, вас труднее заметить в «Незаметность». «Дух огонька» ускоряет вас в виде духа. По игровым данным приемы вроде «Подлый трюк», «Внезапный удар» и «Гаррота» требуют «Незаметность»; из «Слиться с тенью» они не работают." },
      races = { "NIGHTELF" }
    },
    {
      title = { de = "Volk: Mensch", en = "Race: Human", fr = "Race : Humain", es = "Raza: Humano", pt = "Raça: Humano", ru = "Раса: Человек" },
      text = { de = "Gnadenlos: dauerhaft +1 % kritische Trefferchance. Überlebenswille löst sofort jede Betäubung, Wachsamkeit findet getarnte Gegner. Die alten Waffenboni gibt es in Forever nicht mehr.", en = "Ruthless: a permanent +1% critical strike chance. Will to Survive breaks any stun at once, Perception finds stealthed enemies. The old weapon bonuses no longer exist in Forever.", fr = "Impitoyabilité : +1 % de chances de coup critique en permanence. Volonté de survie supprime tout étourdissement, Perception révèle les ennemis camouflés. Les anciens bonus d’armes n’existent plus dans Forever.", es = "Crueldad: +1 % de prob. de crítico permanente. Voluntad de supervivencia rompe cualquier aturdimiento y Percepción detecta enemigos en sigilo. Las antiguas bonificaciones de armas ya no existen en Forever.", pt = "Impiedoso: +1% de chance de crítico permanente. Desejo de Sobreviver quebra qualquer atordoamento e Percepção encontra inimigos furtivos. Os antigos bônus de armas não existem mais no Forever.", ru = "«Беспощадность»: постоянно +1% к шансу крит. удара. «Воля к жизни» сразу снимает оглушение, «Внимательность» находит невидимых врагов. Старых бонусов к оружию в Forever больше нет." },
      races = { "HUMAN" }
    },
    {
      title = { de = "Volk: Zwerg", en = "Race: Dwarf", fr = "Race : Nain", es = "Raza: Enano", pt = "Raça: Anão", ru = "Раса: Дворф" },
      text = { de = "Präzision des Handwerkers: dauerhaft +1 % Trefferchance, gut für die Obergrenze mit 60. Steingestalt entfernt Blutungen, Gifte und Krankheiten und senkt körperlichen Schaden.", en = "Artisan's Precision: a permanent +1% hit chance, good for the cap at 60. Stoneform removes bleeds, poisons and diseases and lowers physical damage.", fr = "Précision artisanale : +1 % de chances de toucher en permanence, utile pour le plafond au niveau 60. Forme de pierre supprime saignements, poisons et maladies et réduit les dégâts physiques.", es = "Precisión de artesano: +1 % de prob. de golpe permanente, útil para el límite a nivel 60. Petraforma elimina sangrados, venenos y enfermedades y reduce el daño físico.", pt = "Precisão do Artífice: +1% de chance de acerto permanente, útil para o limite no 60. Forma de Pedra remove sangramentos, venenos e doenças e reduz dano físico.", ru = "«Точность мастера»: постоянно +1% к меткости, полезно для предела на 60-м. «Каменная форма» снимает кровотечения, яды и болезни и снижает физический урон." },
      races = { "DWARF" }
    },
    {
      title = { de = "Volk: Gnom", en = "Race: Gnome", fr = "Race : Gnome", es = "Raza: Gnomo", pt = "Raça: Gnomo", ru = "Раса: Гном" },
      text = { de = "Wacher Geist: +5 % maximale Energie. Entfesselungskünstler löst Verlangsamungen und Festhalten, Heureka! macht Angriffe 8 Sek. billiger und stärker (M12).", en = "Expansive Mind: +5% maximum Energy. Escape Artist breaks slows and roots, Eureka! makes attacks cheaper and stronger for 8 sec (M12).", fr = "Pensée expansive : +5 % d’énergie maximum. Maître de l'évasion libère des ralentissements et entraves, Eurêka ! rend les attaques moins chères et plus fortes pendant 8 s (M12).", es = "Mente expansiva: +5 % de energía máxima. Artista del escape libera de ralentizaciones y enraizamientos, ¡Eureka! abarata y refuerza los ataques 8 s (M12).", pt = "Mente Expansiva: +5% de energia máxima. Artista da Fuga livra de lentidões e enraizamentos, Eureca! deixa ataques mais baratos e fortes por 8 s (M12).", ru = "«Пытливый ум»: +5% к максимуму энергии. «Мастер побега» снимает замедления и обездвиживание, «Эврика!» на 8 сек. удешевляет и усиливает атаки (M12)." },
      races = { "GNOME" }
    },
    {
      title = { de = "Volk: Orc", en = "Race: Orc", fr = "Race : Orc", es = "Raza: Orco", pt = "Raça: Orc", ru = "Раса: Орк" },
      text = { de = "Kochendes Blut: 15 Sek. +10 % Angriffskraft, zusammen mit Adrenalinrausch (M10). Zähigkeit verkürzt Betäubungen gegen dich um 20 %.", en = "Blood Fury: 15 sec of +10% Attack Power, together with Adrenaline Rush (M10). Hardiness shortens stuns on you by 20%.", fr = "Fureur sanguinaire : 15 s de +10 % de puissance d’attaque, avec Poussée d'adrénaline (M10). Solidité réduit de 20 % les étourdissements subis.", es = "Furia sangrienta: 15 s de +10 % de poder de ataque, junto a Subidón de adrenalina (M10). Firmeza acorta un 20 % los aturdimientos que sufres.", pt = "Fúria Sangrenta: 15 s de +10% de poder de ataque, junto com Adrenalina (M10). Robustez reduz em 20% os atordoamentos em você.", ru = "«Кровавое неистовство»: 15 сек. +10% к силе атаки, вместе с «Выброс адреналина» (M10). «Твердость» сокращает оглушения на вас на 20%." },
      races = { "ORC" }
    },
    {
      title = { de = "Volk: Untoter", en = "Race: Undead", fr = "Race : Mort-vivant", es = "Raza: No-muerto", pt = "Raça: Morto-vivo", ru = "Раса: Нежить" },
      text = { de = "Wille der Verlassenen löst Furcht, Bezauberung und Schlaf. Berührung des Grabes entzieht dem Ziel ab und zu Gesundheit. Kannibalismus heilt dich an Leichen, solange dich nichts unterbricht.", en = "Will of the Forsaken breaks fear, charm and sleep. Touch of the Grave now and then drains health from the target. Cannibalize heals you on corpses as long as nothing interrupts you.", fr = "Volonté des Réprouvés libère de la peur, du charme et du sommeil. Toucher du tombeau draine parfois de la vie à la cible. Cannibalisme vous soigne sur les cadavres si rien ne vous interrompt.", es = "Voluntad de los Renegados rompe miedo, encantamiento y sueño. Toque de la tumba drena salud al objetivo de vez en cuando. Canibalizar te cura con cadáveres si nada te interrumpe.", pt = "Determinação dos Renegados quebra medo, encanto e sono. Toque do Túmulo drena vida do alvo de vez em quando. Canibalizar cura você em cadáveres se nada interromper.", ru = "«Воля Отрекшихся» снимает страх, подчинение и сон. «Могильное касание» время от времени похищает здоровье цели. «Каннибализм» лечит вас на трупах, если вас не прервут." },
      races = { "UNDEAD" }
    },
    {
      title = { de = "Volk: Troll", en = "Race: Troll", fr = "Race : Troll", es = "Raza: Trol", pt = "Raça: Troll", ru = "Раса: Тролль" },
      text = { de = "Berserker: 15 Sek. +10 % Angriffstempo, zusammen mit Adrenalinrausch (M11). Regeneration lässt Gesundheit auch im Kampf nachwachsen, Rasche Regeneration heilt 50 % über 6 Sek., solange dich nichts unterbricht.", en = "Berserking: 15 sec of +10% attack speed, together with Adrenaline Rush (M11). Regeneration lets health come back in combat too, Rapid Regeneration heals 50% over 6 sec as long as nothing interrupts you.", fr = "Berserker : 15 s de +10 % de vitesse d’attaque, avec Poussée d'adrénaline (M11). Régénération fait aussi revenir la vie en combat, Régénération rapide rend 50 % en 6 s si rien ne vous interrompt.", es = "Iracundia: 15 s de +10 % de velocidad de ataque, junto a Subidón de adrenalina (M11). Regeneración recupera salud también en combate y Regeneración rápida cura un 50 % en 6 s si nada te interrumpe.", pt = "Berserk: 15 s de +10% de velocidade de ataque, junto com Adrenalina (M11). Regeneração recupera vida também em combate e Regeneração Rápida cura 50% em 6 s se nada interromper você.", ru = "«Боевое исступление»: 15 сек. +10% к скорости атаки, вместе с «Выброс адреналина» (M11). «Регенерация» восполняет здоровье и в бою, «Быстрая регенерация» лечит 50% за 6 сек., если вас не прервут." },
      races = { "TROLL" }
    },
    {
      title = { de = "Volk: Himmelsgeborener der Windformer", en = "Race: Windshaper Skyborne", fr = "Race : Éolide sculpte-vents", es = "Raza: Cielonato Formavientos", pt = "Raça: Celonato Moldavento", ru = "Раса: Небеснорожденный из Ваятелей ветра" },
      text = { de = "Windgesegnet gibt dauerhaft +2 % Tempo. Luftwandeln fängt Stürze ab; Horde: Himmelssicht für schnelleres Laufen, Allianz: Leylinie lesen für schnellere Erholung.", en = "Wind Blessed gives a permanent +2% Haste. Walk on Air breaks falls; Horde: Skysight to run faster, Alliance: Read Leyline to recover faster.", fr = "Bénédiction du vent donne +2 % de hâte en permanence. Marche sur l’air amortit les chutes ; Horde : Vue céleste pour courir plus vite, Alliance : Lecture des lignes telluriques pour récupérer plus vite.", es = "Bendición del viento da +2 % de celeridad permanente. Caminar sobre el aire frena las caídas; Horda: Visión cielonata para correr más, Alianza: Leer línea Ley para recuperarte antes.", pt = "Benção do Vento dá +2% de Aceleração permanente. Andar no Ar amortece quedas; Horda: Visão do Céu para correr mais, Aliança: Ler Meridiano para se recuperar mais rápido.", ru = "«Благословение ветра» навсегда дает +2% к скорости. «Левитация» смягчает падения; Орда: «Небесный взор» для быстрого бега, Альянс: «Чтение силовой линии» для быстрого восстановления." },
      races = { "SKYBORNE" }
    }
  },
  playstyle = {
    about = { de = "Dieser Guide spielt Kampf mit zwei Waffen. Deine Ressource ist Energie, die ständig nachlädt. Angriffe wie Finsterer Stoß kosten Energie und legen Combopunkte auf das Ziel; Finisher wie Ausweiden oder Zerhäckseln verbrauchen bis zu 5 Punkte und wirken stärker, je mehr Punkte du hast. Neu in Forever: Bereitschaft macht die erste Fähigkeit aus voller Energie billiger, Scharfe Klinge gibt Energie zurück. Gifte bekommst du ab 20 über die Klassenquest. Ihr Schaden wächst mit der Angriffskraft, sie können kritisch treffen und stapeln mit Wetzsteinen. Mit Niedermetzeln passt jede Waffe: Schwert und Axt geben Extraangriffe, Dolch und Faustwaffe kritische Treffer. Für Schlachtzüge beschreiben die Guides alle drei Spezialisierungen gleichrangig. Hier stehen Kampf und, als Alternative, Meucheln mit Verstümmeln und zwei Dolchen; ab 40 geht das über eine zweite Talentverteilung.", en = "This guide plays Combat with two weapons. Your resource is Energy, which refills constantly. Attacks such as Sinister Strike cost Energy and put combo points on the target; finishers such as Eviscerate or Slice and Dice spend up to 5 points and grow stronger the more points you have. New in Forever: Poised makes your first ability from full Energy cheaper, and Shank gives Energy back. You get poisons at 20 from the class quest. Their damage grows with attack power, they can crit and they stack with sharpening stones. With Hack and Slash any weapon works: swords and axes grant extra attacks, daggers and fist weapons grant critical strikes. For raids, the guides treat all three specs as equals. This guide lists Combat and, as an alternative, Assassination with Mutilate and two daggers; from 40 you can use a second talent spec for that.", fr = "Ce guide joue Combat à deux armes. Votre ressource est l’énergie, qui se recharge sans cesse. Les attaques comme Attaque pernicieuse coûtent de l’énergie et placent des points de combo sur la cible ; les coups de grâce comme Eviscération ou Débiter consomment jusqu’à 5 points et sont plus forts avec plus de points. Nouveau dans Forever : En garde rend votre première technique moins chère à pleine énergie, Surin rend de l’énergie. Vous obtenez les poisons au niveau 20 par la quête de classe. Leurs dégâts augmentent avec la puissance d’attaque, ils peuvent être critiques et se cumulent avec les pierres à aiguiser. Avec Taillader et trancher, toute arme convient : épées et haches donnent des attaques supplémentaires, dagues et armes de pugilat des coups critiques. En raid, les guides placent les trois spécialisations à égalité. Ici : Combat et, en alternative, Assassinat avec Estropier et deux dagues, via une seconde spécialisation dès 40.", es = "Esta guía juega Combate con dos armas. Tu recurso es la energía, que se recarga sin parar. Ataques como Golpe siniestro cuestan energía y ponen puntos de combo en el objetivo; los remates como Eviscerar o Hacer picadillo gastan hasta 5 puntos y son más fuertes cuantos más puntos tengas. Nuevo en Forever: Disposición abarata tu primera habilidad con la energía llena y Apuñalar devuelve energía. Consigues los venenos a nivel 20 con la misión de clase. Su daño crece con el poder de ataque, pueden ser críticos y se acumulan con las piedras de afilar. Con Cortar y rebanar sirve cualquier arma: espadas y hachas dan ataques extra, dagas y armas de puño golpes críticos. Para bandas, las guías tratan las tres especializaciones por igual. Aquí figuran Combate y, como alternativa, Asesinato con Mutilar y dos dagas; desde 40 puedes usar una segunda especialización de talentos.", pt = "Este guia joga Combate com duas armas. Seu recurso é a energia, que se recarrega sem parar. Ataques como Golpe Sinistro custam energia e colocam pontos de combo no alvo; finalizadores como Eviscerar ou Retalhar gastam até 5 pontos e ficam mais fortes quanto mais pontos você tiver. Novo no Forever: Presteza deixa sua primeira habilidade mais barata com energia cheia e Estocar devolve energia. Você ganha venenos no nível 20 pela missão de classe. O dano deles cresce com o poder de ataque, eles podem ser críticos e acumulam com pedras de amolar. Com Carnificina qualquer arma serve: espadas e machados dão ataques extras, adagas e armas de punho dão acertos críticos. Para raides, os guias tratam as três especializações como iguais. Aqui estão Combate e, como alternativa, Assassinato com Mutilar e duas adagas; a partir do 40 você pode usar uma segunda especialização de talentos.", ru = "Этот гайд играет «Бой» с двумя оружиями. Ваш ресурс — энергия, она восполняется постоянно. Атаки вроде «Коварный удар» тратят энергию и дают приемы в серии на цели; завершающие удары вроде «Потрошение» или «Мясорубка» тратят до 5 приемов и тем сильнее, чем их больше. Новое в Forever: «Собранность» удешевляет первую способность при полной энергии, «Подлый удар» возвращает энергию. Яды вы получаете на 20-м уровне через классовое задание. Их урон растет с силой атаки, они могут наносить критический урон и складываются с точильными камнями. С «Руби, кромсай!» подходит любое оружие: мечи и топоры дают дополнительные атаки, кинжалы и кистевое оружие — критические удары. Для рейдов гайды описывают все три специализации как равноценные. Здесь — «Бой» и, как альтернатива, «Ликвидация» с «Расправа» и двумя кинжалами; с 40-го уровня для этого есть второй набор талантов." },
    phases = {
      {
        level = 1,
        title = { de = "Stufe 1–9", en = "Levels 1–9", fr = "Niveaux 1–9", es = "Niveles 1–9", pt = "Níveis 1–9", ru = "Уровни 1–9" },
        text = { de = "1. Aus Verstohlenheit anschleichen und angreifen.\n2. Finsterer Stoß bis 3 Combopunkte, dann Ausweiden.\n3. Ab 4: mit Dolch von hinten Meucheln.\n4. Ab 8: Entrinnen als Notknopf gegen zwei Gegner, Solarplexus verschafft dir 4 Sek.\nEnergie nicht voll stehen lassen und Kämpfe zügig hintereinander ziehen.", en = "1. Sneak up from Stealth and attack.\n2. Sinister Strike to 3 combo points, then Eviscerate.\n3. From 4: Backstab from behind with a dagger.\n4. From 8: Evasion as your panic button against two enemies; Gouge buys you 4 sec.\nDon’t let Energy sit full, and chain fights quickly.", fr = "1. Approchez en Camouflage et attaquez.\n2. Attaque pernicieuse jusqu’à 3 points de combo, puis Eviscération.\n3. Dès le niveau 4 : Attaque sournoise par derrière avec une dague.\n4. Dès le niveau 8 : Evasion en urgence contre deux ennemis ; Suriner vous donne 4 s.\nNe laissez pas l’énergie pleine et enchaînez les combats.", es = "1. Acércate con Sigilo y ataca.\n2. Golpe siniestro hasta 3 puntos de combo, luego Eviscerar.\n3. Desde nivel 4: Puñalada por la espalda con daga.\n4. Desde nivel 8: Evasión de emergencia contra dos enemigos; Incapacitación te da 4 s.\nNo dejes la energía llena y encadena los combates.", pt = "1. Aproxime-se com Furtividade e ataque.\n2. Golpe Sinistro até 3 pontos de combo, depois Eviscerar.\n3. A partir do 4: Punhalada pelas Costas pelas costas com adaga.\n4. A partir do 8: Evasão como emergência contra dois inimigos; Esfaquear dá 4 s.\nNão deixe a energia cheia e emende os combates.", ru = "1. Подкрадывайтесь в «Незаметность» и атакуйте.\n2. «Коварный удар» до 3 приемов в серии, затем «Потрошение».\n3. С 4-го: «Удар в спину» со спины с кинжалом.\n4. С 8-го: «Ускользание» на крайний случай против двух врагов; «Парализующий удар» дает 4 сек.\nНе держите энергию полной и деритесь без пауз." },
        spells = { 1784, 1752, 2098, 53, 5277, 1776 }
      },
      {
        level = 10,
        title = { de = "Stufe 10–19", en = "Levels 10–19", fr = "Niveaux 10–19", es = "Niveles 10–19", pt = "Níveis 10–19", ru = "Уровни 10–19" },
        text = { de = "Talente in Kampf, zwei Waffen, die langsamere in die Waffenhand.\n1. Ab 14 aus Verstohlenheit mit Erdrosseln eröffnen, wenn du hinter den Gegner kommst.\n2. Vor längeren Kämpfen Zerhäckseln mit 1–2 Punkten.\n3. Finsterer Stoß bis 5 Punkte, dann Ausweiden.\n4. Ab 12 Tritt gegen Zauber.\nAb 18 Bereitschaft: mit voller Energie in den Kampf gehen, die erste Fähigkeit kostet 10 weniger.", en = "Talents in Combat, two weapons, the slower one in the main hand.\n1. From 14, open from Stealth with Garrote when you get behind the enemy.\n2. Before longer fights, Slice and Dice with 1–2 points.\n3. Sinister Strike to 5 points, then Eviscerate.\n4. From 12, Kick against spells.\nFrom 18, Poised: enter combat with full Energy and your first ability costs 10 less.", fr = "Talents en Combat, deux armes, la plus lente en main droite.\n1. Dès 14, ouvrez en Camouflage avec Garrot si vous passez derrière l’ennemi.\n2. Avant les longs combats, Débiter avec 1–2 points.\n3. Attaque pernicieuse jusqu’à 5 points, puis Eviscération.\n4. Dès 12, Coup de pied contre les sorts.\nDès 18, En garde : engagez à pleine énergie, la première technique coûte 10 de moins.", es = "Talentos en Combate, dos armas, la más lenta en la mano principal.\n1. Desde 14, abre con Sigilo y Garrote si llegas a la espalda del enemigo.\n2. Antes de combates largos, Hacer picadillo con 1–2 puntos.\n3. Golpe siniestro hasta 5 puntos, luego Eviscerar.\n4. Desde 12, Patada contra hechizos.\nDesde 18, Disposición: entra en combate con la energía llena y la primera habilidad cuesta 10 menos.", pt = "Talentos em Combate, duas armas, a mais lenta na mão principal.\n1. A partir do 14, abra com Furtividade e Garrote se chegar às costas do inimigo.\n2. Antes de combates longos, Retalhar com 1–2 pontos.\n3. Golpe Sinistro até 5 pontos, depois Eviscerar.\n4. A partir do 12, Chute contra feitiços.\nA partir do 18, Presteza: entre em combate com energia cheia e a primeira habilidade custa 10 a menos.", ru = "Таланты в «Бое», два оружия, более медленное — в правую руку.\n1. С 14-го начинайте из «Незаметность» с «Гаррота», если зашли врагу за спину.\n2. Перед долгим боем «Мясорубка» на 1–2 приема.\n3. «Коварный удар» до 5 приемов, затем «Потрошение».\n4. С 12-го «Пинок» против заклинаний.\nС 18-го «Собранность»: вступайте в бой с полной энергией, первая способность стоит на 10 меньше." },
        spells = { 1784, 703, 5171, 1752, 2098, 1766, 1328825 }
      },
      {
        level = 20,
        title = { de = "Stufe 20–29", en = "Levels 20–29", fr = "Niveaux 20–29", es = "Niveles 20–29", pt = "Níveis 20–29", ru = "Уровни 20–29" },
        text = { de = "Nach der Gift-Quest Sofort wirkendes Gift auf beide Waffen, Verkrüppelndes Gift gegen Fliehende.\n1. Eröffnen mit Erdrosseln, ab 26 mit Fieser Trick.\n2. Riposte nach jedem Parieren.\n3. Ab 24 Scharfe Klinge nach Abklingzeit, wenn die Energie dabei nicht überläuft.\n4. Finsterer Stoß bis 5 Punkte.\n5. Zerhäckseln, wenn der Gegner lange lebt, sonst Ausweiden.\nAb 22 rettet Verschwinden verlorene Kämpfe.", en = "After the poison quest, Instant Poison on both weapons, Crippling Poison against runners.\n1. Open with Garrote, from 26 with Cheap Shot.\n2. Riposte after every parry.\n3. From 24, Shank on cooldown as long as Energy doesn’t overflow.\n4. Sinister Strike to 5 points.\n5. Slice and Dice if the enemy lives long, otherwise Eviscerate.\nFrom 22, Vanish saves lost fights.", fr = "Après la quête des poisons, Poison instantané sur les deux armes, Poison affaiblissant contre les fuyards.\n1. Ouvrez avec Garrot, dès 26 avec Coup bas.\n2. Riposte après chaque parade.\n3. Dès 24, Surin dès qu’il est prêt, sans faire déborder l’énergie.\n4. Attaque pernicieuse jusqu’à 5 points.\n5. Débiter si l’ennemi dure, sinon Eviscération.\nDès 22, Disparition sauve les combats perdus.", es = "Tras la misión de venenos, Veneno instantáneo en ambas armas y Veneno entorpecedor contra los que huyen.\n1. Abre con Garrote, desde 26 con Golpe bajo.\n2. Estocada tras cada parada.\n3. Desde 24, Apuñalar en cuanto esté listo, sin desbordar la energía.\n4. Golpe siniestro hasta 5 puntos.\n5. Hacer picadillo si el enemigo dura, si no Eviscerar.\nDesde 22, Esfumar te salva de combates perdidos.", pt = "Após a missão de venenos, Veneno Instantâneo nas duas armas e Veneno Debilitante contra quem foge.\n1. Abra com Garrote, a partir do 26 com Golpe Baixo.\n2. Ripostar depois de cada aparada.\n3. A partir do 24, Estocar assim que estiver pronto, sem estourar a energia.\n4. Golpe Sinistro até 5 pontos.\n5. Retalhar se o inimigo durar, senão Eviscerar.\nA partir do 22, Sumir salva combates perdidos.", ru = "После задания на яды «Быстродействующий яд» на оба оружия, «Калечащий яд» против беглецов.\n1. Начинайте с «Гаррота», с 26-го — с «Подлый трюк».\n2. «Ответный удар» после каждого парирования.\n3. С 24-го «Подлый удар» по готовности, если энергия не переполнится.\n4. «Коварный удар» до 5 приемов.\n5. «Мясорубка», если враг живет долго, иначе «Потрошение».\nС 22-го «Исчезновение» спасает из проигранных боев." },
        spells = { 8681, 3420, 703, 1833, 14251, 1329283, 1752, 5171 }
      },
      {
        level = 30,
        title = { de = "Stufe 30–39", en = "Levels 30–39", fr = "Niveaux 30–39", es = "Niveles 30–39", pt = "Níveis 30–39", ru = "Уровни 30–39" },
        text = { de = "1. Gegen zwei oder mehr Gegner Klingenwirbel; seit dem 20. Nov. trifft dabei auch Scharfe Klinge ein zweites Ziel.\n2. Nierenhieb betäubt nach Fieser Trick ein zweites Mal.\n3. Ab 34 nimmt Blenden einen zweiten Gegner aus dem Kampf.\n4. Sonst wie bisher: Scharfe Klinge, Finsterer Stoß, Zerhäckseln, Ausweiden.\nAb 30 gibt es Tödliches Gift; in der Schildhand ist es eine Alternative zu Sofort wirkendes Gift.", en = "1. Against two or more enemies, Blade Flurry; since 20 Nov it also makes Shank hit a second target.\n2. Kidney Shot stuns a second time after Cheap Shot.\n3. From 34, Blind takes a second enemy out of the fight.\n4. Otherwise as before: Shank, Sinister Strike, Slice and Dice, Eviscerate.\nFrom 30 you get Deadly Poison; on the off-hand it is an alternative to Instant Poison.", fr = "1. Contre deux ennemis ou plus, Déluge de lames ; depuis le 20 nov., Surin touche aussi une seconde cible.\n2. Aiguillon perfide étourdit une seconde fois après Coup bas.\n3. Dès 34, Cécité met un second ennemi hors combat.\n4. Sinon comme avant : Surin, Attaque pernicieuse, Débiter, Eviscération.\nDès 30, vous avez Poison mortel ; en main gauche, c’est une alternative à Poison instantané.", es = "1. Contra dos o más enemigos, Ráfaga con espada; desde el 20 de nov. también hace que Apuñalar golpee a un segundo objetivo.\n2. Golpe a los riñones aturde una segunda vez tras Golpe bajo.\n3. Desde 34, Ceguera saca del combate a un segundo enemigo.\n4. Si no, igual que antes: Apuñalar, Golpe siniestro, Hacer picadillo, Eviscerar.\nDesde 30 tienes Veneno mortal; en la mano secundaria es una alternativa a Veneno instantáneo.", pt = "1. Contra dois ou mais inimigos, Rajada de Lâminas; desde 20 de nov. ele também faz Estocar atingir um segundo alvo.\n2. Golpe no Rim atordoa uma segunda vez após Golpe Baixo.\n3. A partir do 34, Cegar tira um segundo inimigo do combate.\n4. Fora isso, como antes: Estocar, Golpe Sinistro, Retalhar, Eviscerar.\nA partir do 30 você tem Veneno Mortal; na mão secundária é uma alternativa a Veneno Instantâneo.", ru = "1. Против двух и более врагов «Шквал клинков»; с 20 нояб. с ним и «Подлый удар» бьет вторую цель.\n2. «Удар по почкам» оглушает второй раз после «Подлый трюк».\n3. С 34-го «Ослепление» выводит второго врага из боя.\n4. В остальном как раньше: «Подлый удар», «Коварный удар», «Мясорубка», «Потрошение».\nС 30-го есть «Смертельный яд»; на левой руке это альтернатива «Быстродействующий яд»." },
        spells = { 13877, 1329283, 408, 1833, 2094, 1752, 5171, 2098 }
      },
      {
        level = 40,
        title = { de = "Stufe 40–59", en = "Levels 40–59", fr = "Niveaux 40–59", es = "Niveles 40–59", pt = "Níveis 40–59", ru = "Уровни 40–59" },
        text = { de = "1. Adrenalinrausch gegen Elitegegner, gegen Gruppen zusammen mit Klingenwirbel.\n2. Ab 44 gibt Scharfe Klinge 25 Energie zurück; mit Blitzender Stahl mehr und öfter.\n3. Sonst Rotation wie bisher.\nAb 40 gibt es die zweite Talentverteilung (50 Gold): Platz für Meucheln mit Verstümmeln und zwei Dolchen. Vor 60 Trefferchance sammeln, gegen Bosse brauchen Spezialangriffe 8 %.", en = "1. Adrenaline Rush against elites, against groups together with Blade Flurry.\n2. From 44, Shank returns 25 Energy; with Flash of Steel more and more often.\n3. Otherwise the rotation stays the same.\nFrom 40 you get a second talent spec (50 gold): room for Assassination with Mutilate and two daggers. Collect hit chance before 60; special attacks need 8% against bosses.", fr = "1. Poussée d'adrénaline contre les élites, contre les groupes avec Déluge de lames.\n2. Dès 44, Surin rend 25 points d’énergie ; avec L’éclat de l’acier, davantage et plus souvent.\n3. Sinon, rotation inchangée.\nDès 40, seconde spécialisation de talents (50 po) : de la place pour Assassinat avec Estropier et deux dagues. Avant 60, réunissez des chances de toucher : 8 % pour les techniques contre les boss.", es = "1. Subidón de adrenalina contra élites; contra grupos, junto con Ráfaga con espada.\n2. Desde 44, Apuñalar devuelve 25 de energía; con Destello de acero, más y más a menudo.\n3. Por lo demás, la rotación no cambia.\nDesde 40 hay segunda especialización de talentos (50 de oro): sitio para Asesinato con Mutilar y dos dagas. Antes de 60 reúne probabilidad de golpe: las habilidades necesitan 8 % contra jefes.", pt = "1. Adrenalina contra elites; contra grupos, junto com Rajada de Lâminas.\n2. A partir do 44, Estocar devolve 25 de energia; com Clarão de Aço, mais e com mais frequência.\n3. Fora isso, a rotação não muda.\nA partir do 40 há a segunda especialização de talentos (50 de ouro): espaço para Assassinato com Mutilar e duas adagas. Antes do 60 junte chance de acerto: as habilidades precisam de 8% contra chefes.", ru = "1. «Выброс адреналина» против элиты, против групп вместе с «Шквал клинков».\n2. С 44-го «Подлый удар» возвращает 25 ед. энергии; с «Блеск стали» больше и чаще.\n3. В остальном ротация прежняя.\nС 40-го доступен второй набор талантов (50 золотых): место для «Ликвидации» с «Расправа» и двумя кинжалами. До 60-го копите меткость: приемам против боссов нужно 8 %." },
        spells = { 13750, 13877, 1329283, 1329284, 399956 }
      },
      {
        level = 60,
        title = { de = "Stufe 60: Schlachtzug (Kampf)", en = "Level 60: raid (Combat)", fr = "Niveau 60 : raid (Combat)", es = "Nivel 60: banda (Combate)", pt = "Nível 60: raide (Combate)", ru = "60 уровень: рейд («Бой»)" },
        text = { de = "1. Gifte und Zerhäckseln immer aktiv; Blutung, wenn das Ziel lange genug lebt; Rüstung schwächen nur, wenn niemand stärker Rüstung senkt.\n2. Aus Verstohlenheit mit Erdrosseln eröffnen.\n3. Scharfe Klinge nach Abklingzeit, wenn keine Energie verfällt.\n4. Finsterer Stoß bis 5 Punkte (mit Dolch Meucheln).\n5. Mit 5 Punkten Ausweiden, wenn alles läuft und Scharfe Klinge abklingt.\nKlingenwirbel bei zweitem Ziel, sonst früh fürs Angriffstempo. Adrenalinrausch nach der Startenergie, Kaltblütigkeit vor Ausweiden.", en = "1. Poisons and Slice and Dice always up; Rupture if the target lives long enough; Expose Armor only if nobody reduces armor more.\n2. Open from Stealth with Garrote.\n3. Shank on cooldown when no Energy is wasted.\n4. Sinister Strike to 5 points (Backstab with a dagger).\n5. At 5 points, Eviscerate if everything is up and Shank is on cooldown.\nBlade Flurry with a second target, otherwise early for the attack speed. Adrenaline Rush after your opening Energy, Cold Blood before Eviscerate.", fr = "1. Poisons et Débiter toujours actifs ; Rupture si la cible vit assez longtemps ; Exposer l'armure seulement si personne ne réduit davantage l’armure.\n2. Ouvrez en Camouflage avec Garrot.\n3. Surin dès qu’il est prêt, sans gaspiller d’énergie.\n4. Attaque pernicieuse jusqu’à 5 points (Attaque sournoise avec une dague).\n5. À 5 points, Eviscération si tout est actif et Surin en recharge.\nDéluge de lames avec une seconde cible, sinon tôt pour la vitesse d’attaque. Poussée d'adrénaline après l’énergie de départ, Sang froid avant Eviscération.", es = "1. Venenos y Hacer picadillo siempre activos; Ruptura si el objetivo vive lo suficiente; Exponer armadura solo si nadie reduce más la armadura.\n2. Abre con Sigilo y Garrote.\n3. Apuñalar en cuanto esté listo, sin desperdiciar energía.\n4. Golpe siniestro hasta 5 puntos (Puñalada con daga).\n5. Con 5 puntos, Eviscerar si todo está activo y Apuñalar se recarga.\nRáfaga con espada con un segundo objetivo; si no, pronto por la velocidad de ataque. Subidón de adrenalina tras la energía inicial, Sangre fría antes de Eviscerar.", pt = "1. Venenos e Retalhar sempre ativos; Ruptura se o alvo viver o bastante; Expor Armadura só se ninguém reduzir mais a armadura.\n2. Abra com Furtividade e Garrote.\n3. Estocar assim que estiver pronto, sem desperdiçar energia.\n4. Golpe Sinistro até 5 pontos (Punhalada pelas Costas com adaga).\n5. Com 5 pontos, Eviscerar se tudo estiver ativo e Estocar recarregando.\nRajada de Lâminas com um segundo alvo; senão, cedo pela velocidade de ataque. Adrenalina após a energia inicial, Sangue Frio antes de Eviscerar.", ru = "1. Яды и «Мясорубка» всегда активны; «Рваная рана», если цель проживет достаточно; «Ослабление доспеха», только если никто не снижает броню сильнее.\n2. Начинайте из «Незаметность» с «Гаррота».\n3. «Подлый удар» по готовности, не теряя энергию.\n4. «Коварный удар» до 5 приемов (с кинжалом «Удар в спину»).\n5. На 5 приемах «Потрошение», если все активно и «Подлый удар» на перезарядке.\n«Шквал клинков» при второй цели, иначе рано ради скорости атаки. «Выброс адреналина» после стартовой энергии, «Хладнокровие» перед «Потрошение»." },
        spells = { 5171, 1943, 8647, 1784, 703, 1329283, 1752, 53 }
      },
      {
        level = 60,
        title = { de = "Stufe 60: Schlachtzug (Meucheln)", en = "Level 60: raid (Assassination)", fr = "Niveau 60 : raid (Assassinat)", es = "Nivel 60: banda (Asesinato)", pt = "Nível 60: raide (Assassinato)", ru = "60 уровень: рейд («Ликвидация»)" },
        text = { de = "Zwei Dolche, Talente mit Verstümmeln (zweite Talentverteilung).\n1. Gifte und Zerhäckseln immer aktiv; Blutung bei langlebigen Zielen; Rüstung schwächen nur, wenn niemand stärker Rüstung senkt.\n2. Aus Verstohlenheit mit Erdrosseln eröffnen.\n3. Scharfe Klinge nach Abklingzeit, damit Toxin läuft; bei fast voller Energie warten.\n4. Verstümmeln baut Punkte auf.\n5. Mit 5 Punkten Ausweiden, wenn alles läuft und Scharfe Klinge abklingt.\nKaltblütigkeit vor Ausweiden.", en = "Two daggers, talents with Mutilate (second talent spec).\n1. Poisons and Slice and Dice always up; Rupture on long-lived targets; Expose Armor only if nobody reduces armor more.\n2. Open from Stealth with Garrote.\n3. Shank on cooldown to keep Venom running; hold it when Energy is nearly full.\n4. Mutilate builds points.\n5. At 5 points, Eviscerate if everything is up and Shank is on cooldown.\nCold Blood before Eviscerate.", fr = "Deux dagues, talents avec Estropier (seconde spécialisation).\n1. Poisons et Débiter toujours actifs ; Rupture sur les cibles qui durent ; Exposer l'armure seulement si personne ne réduit davantage l’armure.\n2. Ouvrez en Camouflage avec Garrot.\n3. Surin dès qu’il est prêt pour garder Toxine ; attendez si l’énergie est presque pleine.\n4. Estropier génère les points.\n5. À 5 points, Eviscération si tout est actif et Surin en recharge.\nSang froid avant Eviscération.", es = "Dos dagas, talentos con Mutilar (segunda especialización).\n1. Venenos y Hacer picadillo siempre activos; Ruptura en objetivos duraderos; Exponer armadura solo si nadie reduce más la armadura.\n2. Abre con Sigilo y Garrote.\n3. Apuñalar en cuanto esté listo para mantener Veneno; espera si la energía está casi llena.\n4. Mutilar genera los puntos.\n5. Con 5 puntos, Eviscerar si todo está activo y Apuñalar se recarga.\nSangre fría antes de Eviscerar.", pt = "Duas adagas, talentos com Mutilar (segunda especialização).\n1. Venenos e Retalhar sempre ativos; Ruptura em alvos duradouros; Expor Armadura só se ninguém reduzir mais a armadura.\n2. Abra com Furtividade e Garrote.\n3. Estocar assim que estiver pronto para manter Peçonha; espere se a energia estiver quase cheia.\n4. Mutilar gera os pontos.\n5. Com 5 pontos, Eviscerar se tudo estiver ativo e Estocar recarregando.\nSangue Frio antes de Eviscerar.", ru = "Два кинжала, таланты с «Расправа» (второй набор талантов).\n1. Яды и «Мясорубка» всегда активны; «Рваная рана» на долгоживущих целях; «Ослабление доспеха», только если никто не снижает броню сильнее.\n2. Начинайте из «Незаметность» с «Гаррота».\n3. «Подлый удар» по готовности, чтобы держать «Яд»; при почти полной энергии подождите.\n4. «Расправа» набирает приемы.\n5. На 5 приемах «Потрошение», если все активно и «Подлый удар» на перезарядке.\n«Хладнокровие» перед «Потрошение»." },
        spells = { 399956, 5171, 1943, 8647, 1784, 703, 1329283, 1329328 }
      }
    },
    stats = {
      {
        level = 1,
        order = { "WEAPONDPS", "HIT", "AGI", "CRIT", "STR", "STA" },
        note = { de = "Langsame Waffe mit hohem Höchstschaden in die Waffenhand, das stärkt Finsterer Stoß und Riposte. Trefferchance und Waffenkunde mitnehmen, wo es sie gibt.", en = "A slow weapon with high top-end damage in the main hand; it strengthens Sinister Strike and Riposte. Take hit chance and expertise wherever you find them.", fr = "Une arme lente à gros dégâts maximum en main droite ; elle renforce Attaque pernicieuse et Riposte. Prenez chances de toucher et expertise dès que possible.", es = "Un arma lenta con mucho daño máximo en la mano principal; refuerza Golpe siniestro y Estocada. Coge probabilidad de golpe y pericia siempre que puedas.", pt = "Uma arma lenta com dano máximo alto na mão principal; ela fortalece Golpe Sinistro e Ripostar. Pegue chance de acerto e especialização sempre que puder.", ru = "Медленное оружие с высоким максимальным уроном — в правую руку, это усиливает «Коварный удар» и «Ответный удар». Берите меткость и мастерство, где они есть." },
        title = { de = "Leveln (Kampf)", en = "Levelling (Combat)", fr = "Montée de niveau (Combat)", es = "Subida de nivel (Combate)", pt = "Evolução (Combate)", ru = "Прокачка («Бой»)" }
      },
      {
        level = 60,
        order = { "HIT", "AGI", "WEAPONDPS", "CRIT", "HASTE" },
        note = { de = "Trefferchance bis 8 % für Spezialangriffe gegen Bosse (bei Waffenfertigkeit 300, Präzision zählt mit); darüber hilft sie den automatischen Angriffen mit zwei Waffen bis 27 %. Angriffskraft statt Beweglichkeit nur, wenn sie mehr bringt als die Angriffskraft aus der verlorenen Beweglichkeit. Gilt für Kampf und Meucheln, Meucheln nur mit Dolchen.", en = "Hit chance up to 8% for special attacks against bosses (at 300 weapon skill, Precision counts); beyond that it helps dual-wield auto attacks up to 27%. Take attack power over Agility only if it gives more than the attack power from the Agility you lose. Applies to Combat and Assassination, Assassination with daggers only.", fr = "Chances de toucher jusqu’à 8 % pour les techniques contre les boss (compétence d’arme 300, Précision compte) ; au-delà, elles aident les attaques automatiques à deux armes jusqu’à 27 %. Puissance d’attaque plutôt qu’Agilité seulement si elle dépasse la puissance d’attaque de l’Agilité perdue. Vaut pour Combat et Assassinat, Assassinat uniquement avec des dagues.", es = "Probabilidad de golpe hasta 8 % para habilidades contra jefes (con habilidad de arma 300, Precisión cuenta); por encima ayuda a los ataques automáticos con dos armas hasta 27 %. Poder de ataque en vez de Agilidad solo si da más que el poder de ataque de la Agilidad perdida. Vale para Combate y Asesinato, Asesinato solo con dagas.", pt = "Chance de acerto até 8% para habilidades contra chefes (com perícia de arma 300, Precisão conta); acima disso ajuda os ataques automáticos com duas armas até 27%. Poder de ataque em vez de Agilidade só se render mais que o poder de ataque da Agilidade perdida. Vale para Combate e Assassinato, Assassinato só com adagas.", ru = "Меткость до 8 % для приемов против боссов (при навыке оружия 300, «Точность» учитывается); сверх этого она помогает автоатакам с двумя оружиями до 27 %. Сила атаки вместо ловкости — только если ее больше, чем силы атаки от потерянной ловкости. Для «Боя» и «Ликвидации», «Ликвидация» только с кинжалами." },
        title = { de = "Schlachtzug (Kampf und Meucheln)", en = "Raid (Combat and Assassination)", fr = "Raid (Combat et Assassinat)", es = "Banda (Combate y Asesinato)", pt = "Raide (Combate e Assassinato)", ru = "Рейд («Бой» и «Ликвидация»)" }
      }
    },
    gear = {
      {
        level = 10,
        title = { de = "Leveln: erste Waffen (ab Stufe 10)", en = "Levelling: first weapons (from level 10)", fr = "Montée de niveau : premières armes (dès le niveau 10)", es = "Subida de nivel: primeras armas (desde nivel 10)", pt = "Evolução: primeiras armas (a partir do nível 10)", ru = "Прокачка: первое оружие (с 10 уровня)" },
        items = {
          {
            slot = "MAINHAND",
            item = 7298,
            alt = { 3572 },
            place = { de = "Teldrassil", en = "Teldrassil", fr = "Teldrassil", es = "Teldrassil", pt = "Teldrassil", ru = "Тельдрассил" },
            how = "quest",
            note = { de = "Klassenquest auf Stufe 10. Alternative: Schwert aus einer Allianz-Quest um Stufe 15.", en = "Class quest at level 10. Alternative: sword from an Alliance quest around level 15.", fr = "Quête de classe au niveau 10. Alternative : épée d’une quête de l’Alliance vers le niveau 15.", es = "Misión de clase a nivel 10. Alternativa: espada de una misión de la Alianza hacia nivel 15.", pt = "Missão de classe no nível 10. Alternativa: espada de uma missão da Aliança por volta do nível 15.", ru = "Классовое задание на 10-м уровне. Альтернатива: меч из задания Альянса около 15-го уровня." }
          },
          {
            slot = "OFFHAND",
            item = 7166,
            how = "craft",
            note = { de = "Schmiedekunst, ab Stufe 6.", en = "Blacksmithing, from level 6.", fr = "Forge, dès le niveau 6.", es = "Herrería, desde nivel 6.", pt = "Ferraria, a partir do nível 6.", ru = "Кузнечное дело, с 6-го уровня." }
          }
        }
      },
      {
        level = 26,
        title = { de = "Leveln: Stufe 26–35", en = "Levelling: levels 26–35", fr = "Montée de niveau : niveaux 26–35", es = "Subida de nivel: niveles 26–35", pt = "Evolução: níveis 26–35", ru = "Прокачка: уровни 26–35" },
        items = {
          {
            slot = "MAINHAND",
            item = 277246,
            how = "quest",
            note = { de = "Klassen-Questreihe, ab Stufe 30 die beste Waffe.", en = "Class quest chain, the best weapon from level 30.", fr = "Suite de quêtes de classe, la meilleure arme dès le niveau 30.", es = "Cadena de misiones de clase, la mejor arma desde nivel 30.", pt = "Cadeia de missões de classe, a melhor arma a partir do nível 30.", ru = "Цепочка классовых заданий, лучшее оружие с 30-го уровня." }
          },
          {
            slot = "OFFHAND",
            item = 281314,
            place = { de = "Ausgrabungsstätte: Sumpfland", en = "Excavation Site: Wetlands", fr = "Excavations : les Paluns", es = "Excavación: Los Humedales", pt = "Sítio de Escavação: Pantanal", ru = "Раскопки: Болотина" },
            how = "quest",
            note = { de = "Allianz, Stufe 26–30.", en = "Alliance, levels 26–30.", fr = "Alliance, niveaux 26–30.", es = "Alianza, niveles 26–30.", pt = "Aliança, níveis 26–30.", ru = "Альянс, уровни 26–30." }
          }
        }
      },
      {
        level = 60,
        title = { de = "Vor dem Schlachtzug (Stufe 60)", en = "Pre-raid (level 60)", fr = "Avant les raids (niveau 60)", es = "Antes de las bandas (nivel 60)", pt = "Pré-raide (nível 60)", ru = "До рейдов (60 уровень)" },
        items = {
          {
            slot = "HEAD",
            item = 226829,
            place = { de = "Ironforge", en = "Ironforge", fr = "Forgefer", es = "Forjaz", pt = "Altaforja", ru = "Стальгорн" },
            how = "quest",
            note = { de = "Tier-0.5-Questreihe, Teil 4.", en = "Tier 0.5 quest chain, part 4.", fr = "Suite de quêtes du palier 0.5, partie 4.", es = "Cadena de misiones del tier 0.5, parte 4.", pt = "Cadeia de missões do tier 0.5, parte 4.", ru = "Цепочка заданий T0.5, часть 4." }
          },
          {
            slot = "NECK",
            item = 15411,
            alt = { 22150 },
            place = { de = "Westliche Pestländer", en = "Western Plaguelands", fr = "Maleterres de l’ouest", es = "Tierras de la Peste del Oeste", pt = "Terras Pestilentas Ocidentais", ru = "Западные Чумные земли" },
            how = "quest"
          },
          {
            slot = "SHOULDER",
            item = 226826,
            alt = { 15058 },
            place = { de = "Ironforge", en = "Ironforge", fr = "Forgefer", es = "Forjaz", pt = "Altaforja", ru = "Стальгорн" },
            how = "quest",
            note = { de = "Tier-0.5-Questreihe, Teil 3.", en = "Tier 0.5 quest chain, part 3.", fr = "Suite de quêtes du palier 0.5, partie 3.", es = "Cadena de misiones del tier 0.5, parte 3.", pt = "Cadeia de missões do tier 0.5, parte 3.", ru = "Цепочка заданий T0.5, часть 3." }
          },
          {
            slot = "BACK",
            item = 272414,
            alt = { 13340, 20073 },
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "Händler in Booty Bay gegen Angelaufener Real aus Undermine.", en = "Vendor in Booty Bay for Tarnished Undermine Real.", fr = "Marchand à Booty Bay contre des Réal de Terremine terni.", es = "Vendedor en Booty Bay a cambio de Real deslustrado de Minahonda.", pt = "Vendedor em Booty Bay em troca de Real da Inframina Desgastado.", ru = "Торговец в Booty Bay за «Потускневший реал Нижней шахты»." }
          },
          {
            slot = "CHEST",
            item = 252483,
            alt = { 226825, 15056 },
            how = "craft",
            note = { de = "Lederverarbeitung.", en = "Leatherworking.", fr = "Travail du cuir.", es = "Peletería.", pt = "Couraria.", ru = "Кожевничество." }
          },
          {
            slot = "WRIST",
            item = 226830,
            alt = { 18375 },
            place = { de = "Ironforge", en = "Ironforge", fr = "Forgefer", es = "Forjaz", pt = "Altaforja", ru = "Стальгорн" },
            how = "quest",
            note = { de = "Tier-0.5-Questreihe, Teil 1.", en = "Tier 0.5 quest chain, part 1.", fr = "Suite de quêtes du palier 0.5, partie 1.", es = "Cadena de misiones del tier 0.5, parte 1.", pt = "Cadeia de missões do tier 0.5, parte 1.", ru = "Цепочка заданий T0.5, часть 1." }
          },
          {
            slot = "HANDS",
            item = 15063,
            alt = { 21278, 226828 },
            how = "craft"
          },
          {
            slot = "WAIST",
            item = 272395,
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "Gleicher Händler, 100 Angelaufener Real aus Undermine; 2 % Trefferchance.", en = "Same vendor, 100 Tarnished Undermine Real; 2% hit chance.", fr = "Même marchand, 100 Réal de Terremine terni ; 2 % de chances de toucher.", es = "Mismo vendedor, 100 Real deslustrado de Minahonda; 2 % de probabilidad de golpe.", pt = "Mesmo vendedor, 100 Real da Inframina Desgastado; 2% de chance de acerto.", ru = "Тот же торговец, 100 «Потускневший реал Нижней шахты»; 2 % меткости." }
          },
          {
            slot = "LEGS",
            item = 15062,
            alt = { 226827 },
            how = "craft"
          },
          {
            slot = "FEET",
            item = 226831,
            alt = { 18506 },
            place = { de = "Ironforge", en = "Ironforge", fr = "Forgefer", es = "Forjaz", pt = "Altaforja", ru = "Стальгорн" },
            how = "quest",
            note = { de = "Tier-0.5-Questreihe, Teil 3.", en = "Tier 0.5 quest chain, part 3.", fr = "Suite de quêtes du palier 0.5, partie 3.", es = "Cadena de misiones del tier 0.5, parte 3.", pt = "Cadeia de missões do tier 0.5, parte 3.", ru = "Цепочка заданий T0.5, часть 3." }
          },
          {
            slot = "FINGER",
            item = 272408,
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "Gleicher Händler, 75 Angelaufener Real aus Undermine; 1 % Trefferchance.", en = "Same vendor, 75 Tarnished Undermine Real; 1% hit chance.", fr = "Même marchand, 75 Réal de Terremine terni ; 1 % de chances de toucher.", es = "Mismo vendedor, 75 Real deslustrado de Minahonda; 1 % de probabilidad de golpe.", pt = "Mesmo vendedor, 75 Real da Inframina Desgastado; 1% de chance de acerto.", ru = "Тот же торговец, 75 «Потускневший реал Нижней шахты»; 1 % меткости." }
          },
          {
            slot = "FINGER",
            item = 19325,
            how = "reputation",
            note = { de = "Ruf im Schlachtfeld „Alterac Valley“, ehrfürchtig.", en = "Reputation in the “Alterac Valley” battleground, Exalted.", fr = "Réputation du champ de bataille « Alterac Valley », exalté.", es = "Reputación del campo de batalla «Alterac Valley», exaltado.", pt = "Reputação do campo de batalha “Alterac Valley”, exaltado.", ru = "Репутация поля боя «Alterac Valley», превознесение." }
          },
          {
            slot = "TRINKET",
            item = 22321,
            place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
            how = "drop"
          },
          {
            slot = "TRINKET",
            item = 11815,
            alt = { 260205 },
            place = { de = "Blackrocktiefen", en = "Blackrock Depths", fr = "Profondeurs de Rochenoire", es = "Profundidades de Roca Negra", pt = "Abismo Rocha Negra", ru = "Глубины Черной горы" },
            how = "drop"
          },
          {
            slot = "MAINHAND",
            item = 22384,
            alt = { 1728, 11684 },
            how = "craft",
            note = { de = "Schmiedekunst. Die Alternativen liegen laut Quellen fast gleichauf.", en = "Blacksmithing. According to the sources, the alternatives are almost equal.", fr = "Forge. Selon les sources, les alternatives sont presque équivalentes.", es = "Herrería. Según las fuentes, las alternativas están casi igualadas.", pt = "Ferraria. Segundo as fontes, as alternativas são quase iguais.", ru = "Кузнечное дело. По источникам, альтернативы почти равны." }
          },
          {
            slot = "OFFHAND",
            item = 871,
            how = "world",
            note = { de = "Weltdrop, im Auktionshaus suchen.", en = "World drop; check the auction house.", fr = "Butin mondial ; cherchez à l’hôtel des ventes.", es = "Botín del mundo; búscalo en la casa de subastas.", pt = "Saque do mundo; procure na casa de leilões.", ru = "Случайная добыча; ищите на аукционе." }
          },
          {
            slot = "RANGED",
            item = 18323,
            alt = { 19107 },
            place = { de = "Düsterbruch", en = "Dire Maul", fr = "Hache-tripes", es = "La Masacre", pt = "Gládio Cruel", ru = "Забытый Город" },
            how = "drop"
          }
        }
      },
      {
        level = 60,
        title = { de = "Vor dem Schlachtzug: Dolche (Meucheln, Meucheln)", en = "Pre-raid: daggers (Assassination, Backstab)", fr = "Avant les raids : dagues (Assassinat, Attaque sournoise)", es = "Antes de las bandas: dagas (Asesinato, Puñalada)", pt = "Pré-raide: adagas (Assassinato, Punhalada pelas Costas)", ru = "До рейдов: кинжалы («Ликвидация», «Удар в спину»)" },
        items = {
          {
            slot = "MAINHAND",
            item = 12590,
            alt = { 14555 },
            place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
            how = "drop",
            note = { de = "Mit Abstand der beste Dolch; übrige Ausrüstung wie oben.", en = "By far the best dagger; other gear as above.", fr = "De loin la meilleure dague ; le reste comme ci-dessus.", es = "De lejos la mejor daga; el resto del equipo como arriba.", pt = "De longe a melhor adaga; o resto do equipamento como acima.", ru = "Безусловно лучший кинжал; остальное снаряжение как выше." }
          },
          {
            slot = "OFFHAND",
            item = 18392,
            alt = { 286613, 13368 },
            place = { de = "Düsterbruch", en = "Dire Maul", fr = "Hache-tripes", es = "La Masacre", pt = "Gládio Cruel", ru = "Забытый Город" },
            how = "drop"
          }
        }
      }
    },
    sources = { "Icy Veins", "Method", "Wowhead", "Warcraft Tavern", "Blizzard" }
  }
})
