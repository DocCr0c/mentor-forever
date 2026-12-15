-- Mentor Forever: edition 2 of the built-in guide warlock-affliction-standard, kept so players can stay on it.
-- Written by tools/guides/archive_guide.py from MentorForever_Warlock/Guide.lua; do not edit by hand.
MentorForever.RegisterArchivedGuide({
  format = "mentor-guide",
  version = 1,
  id = "warlock-affliction-standard",
  class = "WARLOCK",
  title = { de = "Hexenmeister: Gebrechen 1–60", en = "Warlock: Affliction 1–60", fr = "Démoniste : Affliction 1–60", es = "Brujo: Aflicción 1–60", pt = "Bruxo: Suplício 1–60", ru = "Чернокнижник: Колдовство 1–60" },
  author = "Mentor Forever",
  updated = "2026-12-08",
  game = "1.60.1.71139", -- rule W2: game version this guide is based on
  edition = 2,
  talents = {
    {
      key = "ic",
      tree = 1,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Verbesserte Verderbnis", en = "Improved Corruption", fr = "Corruption améliorée", es = "Corrupción mejorado", pt = "Corrupção Aprimorada", ru = "Улучшенная порча" },
      spell = 17810,
      note = { de = "-0,4 Sek. Zauberzeit und +2 % Schaden für Verderbnis pro Rang (5/5: sofort, +10 %). Der erste Punkt bringt am meisten; danach wirkst du Schaden über Zeit auch im Laufen.", en = "-0.4 sec cast time and +2% damage for Corruption per rank (5/5: instant, +10%). The first point gives the most; after that you apply damage over time on the move.", fr = "-0,4 s d’incantation et +2 % de dégâts pour Corruption par rang (5/5 : instantané, +10 %). Le premier point rapporte le plus ; ensuite vous posez vos dégâts sur la durée en courant.", es = "-0,4 s de lanzamiento y +2 % de daño para Corrupción por rango (5/5: instantáneo, +10 %). El primer punto es el que más aporta; después aplicas el daño en el tiempo en movimiento.", pt = "-0,4 s de conjuração e +2% de dano para Corrupção por grau (5/5: instantâneo, +10%). O primeiro ponto rende mais; depois você aplica dano ao longo do tempo em movimento.", ru = "-0,4 сек. времени применения и +2% к урону «Порча» за ранг (5/5: мгновенно, +10%). Первое очко дает больше всего; дальше периодический урон накладывается на бегу." }
    },
    {
      key = "sup",
      tree = 1,
      row = 1,
      col = 2,
      max = 5,
      name = { de = "Unterdrückung", en = "Suppression", fr = "Suppression", es = "Supresión", pt = "Supressão", ru = "Подавление" },
      spell = 18174,
      note = { de = "+1 % Trefferchance und -4 % Bedrohung pro Rang (5/5: +5 %, -20 %). Kaum noch Fehlschläge mit Schaden über Zeit und Furcht gegen gleichstufige Gegner.", en = "+1% hit chance and -4% threat per rank (5/5: +5%, -20%). Hardly any misses with damage over time and Fear against same-level enemies.", fr = "+1 % de toucher et -4 % de menace par rang (5/5 : +5 %, -20 %). Presque plus d’échecs avec les dégâts sur la durée et Peur contre des ennemis de même niveau.", es = "+1 % de golpe y -4 % de amenaza por rango (5/5: +5 %, -20 %). Casi sin fallos con el daño en el tiempo y Miedo contra enemigos de tu nivel.", pt = "+1% de acerto e -4% de ameaça por grau (5/5: +5%, -20%). Quase sem erros com dano ao longo do tempo e Medo contra inimigos do mesmo nível.", ru = "+1% к меткости и -4% к угрозе за ранг (5/5: +5%, -20%). Почти никаких промахов периодическим уроном и «Страх» по противникам своего уровня." }
    },
    {
      key = "up",
      tree = 2,
      row = 1,
      col = 4,
      max = 5,
      name = { de = "Unheilige Macht", en = "Unholy Power", fr = "Puissance impie", es = "Poder profano", pt = "Poder Profano", ru = "Нечестивая сила" },
      spell = 18769,
      note = { de = "+2 % Schaden aller Dämonen pro Rang (5/5: +10 %). Dein Dämon trifft härter, gerade wenn ab 20 der Sayaad mitkämpft.", en = "+2% damage for all demons per rank (5/5: +10%). Your demon hits harder, especially once the Sayaad fights with you from 20.", fr = "+2 % de dégâts pour tous les démons par rang (5/5 : +10 %). Votre démon frappe plus fort, surtout quand le Sayaad combat avec vous dès 20.", es = "+2 % de daño de todos los demonios por rango (5/5: +10 %). Tu demonio golpea más fuerte, sobre todo cuando lucha el sayaad desde el 20.", pt = "+2% de dano de todos os demônios por grau (5/5: +10%). Seu demônio bate mais forte, principalmente quando o sayaad luta com você a partir do 20.", ru = "+2% к урону всех демонов за ранг (5/5: +10%). Демон бьет сильнее, особенно когда с 20-го с вами сражается сайаад." }
    },
    {
      key = "dem",
      tree = 2,
      row = 2,
      col = 4,
      max = 2,
      name = { de = "Dämonische Energien", en = "Demonic Energies", fr = "Énergie démoniaque", es = "Energías demoníacas", pt = "Energias Demoníacas", ru = "Демоническая энергия" },
      spell = 1225214,
      note = { de = "Dein Dämon heilt sich um 8 / 15 % deines Zauberschadens und erhält 50 / 100 % des Manas aus Aderlass (2/2: 15 %, 100 %). Er tankt länger.", en = "Your demon heals for 8 / 15% of your spell damage and gains 50 / 100% of the Mana from Life Tap (2/2: 15%, 100%). It tanks longer.", fr = "Votre démon se soigne de 8 / 15 % de vos dégâts des sorts et reçoit 50 / 100 % du mana de Connexion (2/2 : 15 %, 100 %). Il tanke plus longtemps.", es = "Tu demonio se sana un 8 / 15 % de tu daño con hechizos y recibe el 50 / 100 % del maná de Transfusión de vida (2/2: 15 %, 100 %). Tanquea más tiempo.", pt = "Seu demônio se cura em 8 / 15% do seu dano mágico e recebe 50 / 100% da mana de Conversão de Vida (2/2: 15%, 100%). Ele tanqueia por mais tempo.", ru = "Демон исцеляется на 8 / 15% урона от ваших заклинаний и получает 50 / 100% маны от «Жизнеотвод» (2/2: 15%, 100%). Он дольше держит удар." }
    },
    {
      key = "idr",
      tree = 1,
      row = 2,
      col = 3,
      max = 3,
      name = { de = "Verbessertes Entziehen", en = "Improved Drains", fr = "Drains améliorés", es = "Drenajes mejorados", pt = "Drenagens Aprimoradas", ru = "Улучшенное похищение" },
      spell = 403511,
      note = { de = "+7 / 13 / 20 % Schaden von Blutsauger, Seelendieb und Mana entziehen (3/3: +20 %). Kurz bevor du ab 30 über Blutsauger spielst; wirkt nicht auf den Zauberstab.", en = "+7 / 13 / 20% damage for Drain Life, Drain Soul and Drain Mana (3/3: +20%). Just before you start playing through drains at 30; does not affect the wand.", fr = "+7 / 13 / 20 % de dégâts pour Drain de vie, Siphon d'âme et Drain de mana (3/3 : +20 %). Juste avant de jouer avec les drains dès 30 ; sans effet sur la baguette.", es = "+7 / 13 / 20 % de daño para Drenar vida, Drenar alma y Drenar maná (3/3: +20 %). Justo antes de jugar con drenajes desde el 30; no afecta a la varita.", pt = "+7 / 13 / 20% de dano para Drenar Vida, Drenar Alma e Drenar Mana (3/3: +20%). Logo antes de jogar com drenos a partir do 30; não afeta a varinha.", ru = "+7 / 13 / 20% к урону «Похищение жизни», «Похищение души» и «Похищение маны» (3/3: +20%). Как раз перед игрой через вытягивание с 30-го; на жезл не действует." }
    },
    {
      key = "ac",
      tree = 1,
      row = 3,
      col = 3,
      max = 1,
      name = { de = "Fluch verstärken", en = "Amplify Curse", fr = "Malédiction amplifiée", es = "Amplificar maldición", pt = "Amplificar Maldição", ru = "Усиление проклятия" },
      spell = 18288,
      note = { de = "Der nächste Fluch der Schwäche oder Omen der Pein wirkt 50 % stärker, Fluch der Erschöpfung 20 %; hält 30 Sek., 3 Min. Abklingzeit.", en = "Your next Curse of Weakness or Bane of Agony is 50% stronger, Curse of Exhaustion 20%; lasts 30 sec, 3 min cooldown.", fr = "Votre prochaine Malédiction de faiblesse ou Plaie d'agonie est 50 % plus forte, Malédiction de fatigue 20 % ; dure 30 s, recharge de 3 min.", es = "Tu siguiente Maldición de debilidad o Terror de agonía es un 50 % más fuerte, Maldición de agotamiento un 20 %; dura 30 s, 3 min de reutilización.", pt = "Sua próxima Maldição da Fraqueza ou Ruína da Agonia fica 50% mais forte, Maldição da Exaustão 20%; dura 30 s, recarga de 3 min.", ru = "Следующие «Проклятие слабости» или «Бич агонии» на 50% сильнее, «Проклятие изнеможения» на 20%; действует 30 сек., восстановление 3 мин." }
    },
    {
      key = "iba",
      tree = 1,
      row = 3,
      col = 1,
      max = 2,
      name = { de = "Verbessertes Omen der Pein", en = "Improved Bane of Agony", fr = "Plaie d’agonie améliorée", es = "Terror de agonía mejorado", pt = "Ruína da Agonia Aprimorada", ru = "Улучшенный бич агонии" },
      spell = 18827,
      note = { de = "+5 % Schaden von Omen der Pein pro Rang (2/2: +10 %).", en = "+5% damage for Bane of Agony per rank (2/2: +10%).", fr = "+5 % de dégâts pour Plaie d'agonie par rang (2/2 : +10 %).", es = "+5 % de daño para Terror de agonía por rango (2/2: +10 %).", pt = "+5% de dano para Ruína da Agonia por grau (2/2: +10%).", ru = "+5% к урону «Бич агонии» за ранг (2/2: +10%)." }
    },
    {
      key = "pan",
      tree = 1,
      row = 3,
      col = 4,
      max = 3,
      name = { de = "Pandemie", en = "Pandemic", fr = "Pandémie", es = "Pandemia", pt = "Pandemia", ru = "Пандемия" },
      spell = 427712,
      note = { de = "+33 / 67 / 100 % kritischer Schadensbonus für Verderbnis, Omen der Pein, Omen der Verdammnis, Seelendieb, Blutsauger, Lebensentzug und Zermürben (3/3: +100 %). In Forever kann Schaden über Zeit kritisch treffen.", en = "+33 / 67 / 100% critical damage bonus for Corruption, Bane of Agony, Bane of Doom, Drain Soul, Drain Life, Siphon Life and Wrack (3/3: +100%). In Forever damage over time can crit.", fr = "+33 / 67 / 100 % de bonus aux dégâts critiques pour Corruption, Plaie d'agonie, Plaie funeste, Siphon d'âme, Drain de vie, Siphon de vie et Calvaire (3/3 : +100 %). Dans Forever, les dégâts sur la durée peuvent être critiques.", es = "+33 / 67 / 100 % de bonificación al daño crítico de Corrupción, Terror de agonía, Terror de fatalidad, Drenar alma, Drenar vida, Succionar vida y Arruinar (3/3: +100 %). En Forever el daño en el tiempo puede ser crítico.", pt = "+33 / 67 / 100% de bônus de dano crítico para Corrupção, Ruína da Agonia, Ruína do Destino, Drenar Alma, Drenar Vida, Sifão de Vida e Destruição (3/3: +100%). No Forever o dano ao longo do tempo pode ser crítico.", ru = "+33 / 67 / 100% к бонусу крит. урона «Порча», «Бич агонии», «Бич судьбы», «Похищение души», «Похищение жизни», «Вытягивание жизни» и «Судороги» (3/3: +100%). В Forever периодический урон может быть критическим." }
    },
    {
      key = "ilt",
      tree = 1,
      row = 1,
      col = 1,
      max = 2,
      name = { de = "Verbesserter Aderlass", en = "Improved Life Tap", fr = "Connexion améliorée", es = "Transfusión de  vida mejorada", pt = "Conversão de Vida Aprimorada", ru = "Улучшенный жизнеотвод" },
      spell = 18182,
      note = { de = "+10 % Mana aus Aderlass pro Rang (2/2: +20 %).", en = "+10% Mana from Life Tap per rank (2/2: +20%).", fr = "+10 % de mana grâce à Connexion par rang (2/2 : +20 %).", es = "+10 % de maná de Transfusión de vida por rango (2/2: +20 %).", pt = "+10% de mana de Conversão de Vida por grau (2/2: +20%).", ru = "+10% маны от «Жизнеотвод» за ранг (2/2: +20%)." }
    },
    {
      key = "sl",
      tree = 1,
      row = 5,
      col = 2,
      max = 1,
      name = { de = "Lebensentzug", en = "Siphon Life", fr = "Siphon de vie", es = "Succionar vida", pt = "Sifão de Vida", ru = "Вытягивание жизни" },
      spell = 18265,
      note = { de = "Entzieht dem Ziel 30 Sek. lang Leben und heilt dich damit (Rang 1: 11 alle 3 Sek.). Erst auf 37, weil Rang 1 schwach ist, bis andere Talente ihn verstärken; höhere Ränge kaufst du beim Lehrer.", en = "Drains Health from the target for 30 sec and heals you with it (rank 1: 11 every 3 sec). Only at 37 because rank 1 is weak until other talents boost it; you buy higher ranks from the trainer.", fr = "Draine la vie de la cible pendant 30 s et vous soigne d’autant (rang 1 : 11 toutes les 3 s). Seulement à 37, car le rang 1 est faible tant que d’autres talents ne le renforcent pas ; les rangs suivants s’achètent au maître.", es = "Drena salud del objetivo durante 30 s y te sana con ella (rango 1: 11 cada 3 s). Solo en el 37, porque el rango 1 es débil hasta que otros talentos lo refuerzan; los rangos altos se compran al instructor.", pt = "Drena vida do alvo por 30 s e cura você com ela (grau 1: 11 a cada 3 s). Só no 37, porque o grau 1 é fraco até outros talentos o reforçarem; graus maiores se compram com o instrutor.", ru = "30 сек. вытягивает здоровье цели и лечит вас (1-й ранг: 11 ед. раз в 3 сек.). Только на 37-м: 1-й ранг слаб, пока его не усилят другие таланты; высшие ранги покупаются у учителя." }
    },
    {
      key = "ss",
      tree = 1,
      row = 5,
      col = 3,
      max = 3,
      name = { de = "Seelenentzug", en = "Soul Siphon", fr = "Siphon d’âme", es = "Succión de alma", pt = "Sifão da Alma", ru = "Вытягивание души" },
      spell = 17804,
      note = { de = "+4 % Schaden von Blutsauger, Seelendieb und Zermürben je eigenem Verderbnis, Lebensentzug oder Omen der Pein auf dem Ziel, pro Rang (3/3: +12 % je Effekt, höchstens +36 %).", en = "+4% damage for Drain Life, Drain Soul and Wrack per own Corruption, Siphon Life or Bane of Agony on the target, per rank (3/3: +12% each, at most +36%).", fr = "+4 % de dégâts pour Drain de vie, Siphon d'âme et Calvaire par Corruption, Siphon de vie ou Plaie d'agonie à vous sur la cible, par rang (3/3 : +12 % chacun, au plus +36 %).", es = "+4 % de daño para Drenar vida, Drenar alma y Arruinar por cada Corrupción, Succionar vida o Terror de agonía tuyo en el objetivo, por rango (3/3: +12 % cada uno, como máximo +36 %).", pt = "+4% de dano para Drenar Vida, Drenar Alma e Destruição por cada Corrupção, Sifão de Vida ou Ruína da Agonia seu no alvo, por grau (3/3: +12% cada, no máximo +36%).", ru = "+4% к урону «Похищение жизни», «Похищение души» и «Судороги» за каждый ваш эффект «Порча», «Вытягивание жизни» или «Бич агонии» на цели, за ранг (3/3: +12% за эффект, не более +36%)." }
    },
    {
      key = "sm",
      tree = 1,
      row = 6,
      col = 3,
      max = 5,
      name = { de = "Schattenbeherrschung", en = "Shadow Mastery", fr = "Maîtrise de l'ombre", es = "Maestría de las Sombras", pt = "Maestria em Sombras", ru = "Власть над Тенями" },
      spell = 18271,
      note = { de = "+2 % Schattenschaden pro Rang (5/5: +10 %).", en = "+2% Shadow damage per rank (5/5: +10%).", fr = "+2 % de dégâts d’Ombre par rang (5/5 : +10 %).", es = "+2 % de daño de Sombras por rango (5/5: +10 %).", pt = "+2% de dano de Sombra por grau (5/5: +10%).", ru = "+2% к урону от тьмы за ранг (5/5: +10%)." }
    },
    {
      key = "wr",
      tree = 1,
      row = 7,
      col = 2,
      max = 1,
      name = { de = "Zermürben", en = "Wrack", fr = "Calvaire", es = "Arruinar", pt = "Destruição", ru = "Судороги" },
      spell = 1316697,
      note = { de = "Kanalisiert 6 Sek. lang Schattenschaden (Tooltip auf Stufe 60: 60 pro Sek.); währenddessen ticken Verderbnis, Lebensentzug und Omen der Pein doppelt so schnell. Braucht 30 Punkte und Lebensentzug. Heilt dich nicht.", en = "Channels Shadow damage for 6 sec (tooltip at level 60: 60 per sec); meanwhile Corruption, Siphon Life and Bane of Agony tick twice as fast. Needs 30 points and Siphon Life. Does not heal you.", fr = "Canalise des dégâts d’Ombre pendant 6 s (infobulle au niveau 60 : 60 par seconde) ; pendant ce temps Corruption, Siphon de vie et Plaie d'agonie battent deux fois plus vite. Demande 30 points et Siphon de vie. Ne vous soigne pas.", es = "Canaliza daño de Sombras durante 6 s (descripción en el nivel 60: 60 por segundo); mientras tanto Corrupción, Succionar vida y Terror de agonía pulsan el doble de rápido. Necesita 30 puntos y Succionar vida. No te sana.", pt = "Canaliza dano de Sombra por 6 s (descrição no nível 60: 60 por segundo); enquanto isso Corrupção, Sifão de Vida e Ruína da Agonia pulsam duas vezes mais rápido. Exige 30 pontos e Sifão de Vida. Não cura você.", ru = "6 сек. поддерживаемого урона от тьмы (подсказка на 60-м: 60 ед. в секунду); в это время «Порча», «Вытягивание жизни» и «Бич агонии» тикают вдвое быстрее. Нужны 30 очков и «Вытягивание жизни». Не лечит." }
    },
    {
      key = "mal",
      tree = 1,
      row = 4,
      col = 1,
      max = 5,
      name = { de = "Böswilligkeit", en = "Malevolence", fr = "Malveillance", es = "Malevolencia", pt = "Malevolência", ru = "Злоба" },
      spell = 1310949,
      note = { de = "+1 % kritische Trefferchance für Schattenzauber pro Rang (5/5: +5 %).", en = "+1% critical strike chance for Shadow spells per rank (5/5: +5%).", fr = "+1 % de chances de critique des sorts d’Ombre par rang (5/5 : +5 %).", es = "+1 % de prob. de golpe crítico con hechizos de Sombras por rango (5/5: +5 %).", pt = "+1% de chance de acerto crítico com feitiços de Sombra por grau (5/5: +5%).", ru = "+1% к шансу критического удара заклинаниями тьмы за ранг (5/5: +5%)." }
    },
    {
      key = "fc",
      tree = 1,
      row = 3,
      col = 2,
      max = 3,
      name = { de = "Teufelskonzentration", en = "Fel Concentration", fr = "Concentration corrompue", es = "Concentración vil", pt = "Concentração Vil", ru = "Сосредоточение Скверны" },
      spell = 17783,
      note = { de = "23 / 47 / 70 % Chance, bei erlittenem Schaden keine Zeit beim Kanalisieren zu verlieren, etwa bei Blutsauger und Zermürben (3/3: 70 %). Laut Guide auch früher oder statt Seelenernte möglich.", en = "23 / 47 / 70% chance not to lose channel time when you take damage, e.g. with Drain Life and Wrack (3/3: 70%). According to the guide you can also take it earlier or swap it for Soul Harvest.", fr = "23 / 47 / 70 % de chances de ne pas perdre de temps de canalisation quand vous subissez des dégâts, par ex. avec Drain de vie et Calvaire (3/3 : 70 %). Selon le guide, à prendre aussi plus tôt ou à remplacer par Récolte d’âmes.", es = "23 / 47 / 70 % de prob. de no perder tiempo de canalización al recibir daño, p. ej. con Drenar vida y Arruinar (3/3: 70 %). Según la guía, también puede ir antes o cambiarse por Cosecha de almas.", pt = "23 / 47 / 70% de chance de não perder tempo de canalização ao sofrer dano, p. ex. com Drenar Vida e Destruição (3/3: 70%). Segundo o guia, também pode vir antes ou ser trocado por Colheita de Almas.", ru = "23 / 47 / 70% шанса не терять время поддержания при получении урона, например у «Похищение жизни» и «Судороги» (3/3: 70%). По гайду можно взять раньше или заменить на «Жатва душ»." }
    },
    {
      key = "nf",
      tree = 1,
      row = 4,
      col = 2,
      max = 2,
      name = { de = "Einbruch der Nacht", en = "Nightfall", fr = "Crépuscule", es = "Ocaso", pt = "Martelo do Ocaso", ru = "Сумерки" },
      spell = 18094,
      note = { de = "2 / 4 % Chance, dass Verderbnis, Seelendieb, Blutsauger oder Zermürben deinen nächsten Schattenblitz ohne Zauberzeit wirkbar macht (2/2: 4 %).", en = "2 / 4% chance that Corruption, Drain Soul, Drain Life or Wrack makes your next Shadow Bolt instant (2/2: 4%).", fr = "2 / 4 % de chances que Corruption, Siphon d'âme, Drain de vie ou Calvaire rende votre prochain Trait de l'ombre instantané (2/2 : 4 %).", es = "2 / 4 % de prob. de que Corrupción, Drenar alma, Drenar vida o Arruinar haga instantánea tu siguiente Descarga de las Sombras (2/2: 4 %).", pt = "2 / 4% de chance de Corrupção, Drenar Alma, Drenar Vida ou Destruição deixar instantânea sua próxima Seta Sombria (2/2: 4%).", ru = "2 / 4% шанса, что «Порча», «Похищение души», «Похищение жизни» или «Судороги» сделают следующую «Стрела Тьмы» мгновенной (2/2: 4%)." }
    },
    {
      key = "isb",
      tree = 3,
      row = 1,
      col = 2,
      max = 5,
      name = { de = "Verbesserter Schattenblitz", en = "Improved Shadow Bolt", fr = "Trait de l'ombre amélioré", es = "Descarga de Sombras mejorada", pt = "Seta Sombria Aprimorada", ru = "Улучшенная стрела Тьмы" },
      spell = 17793,
      note = { de = "Kritische Treffer von Schattenblitz erhöhen den Schattenschaden, den das Ziel von dir erleidet, 12 Sek. lang um 4 % pro Rang (hier 3/5: 12 %). Laut Guide gegen Verbesserte Sayaad oder Dämonische Umarmung tauschbar.", en = "Critical hits with Shadow Bolt raise the Shadow damage the target takes from you by 4% per rank for 12 sec (3/5 here: 12%). According to the guide you can swap it for Improved Sayaad or Demonic Embrace.", fr = "Les critiques de Trait de l'ombre augmentent de 4 % par rang les dégâts d’Ombre que la cible subit de votre part pendant 12 s (ici 3/5 : 12 %). Selon le guide, remplaçable par Sayaad amélioré ou Baiser démoniaque.", es = "Los críticos de Descarga de las Sombras aumentan un 4 % por rango el daño de Sombras que el objetivo recibe de ti durante 12 s (aquí 3/5: 12 %). Según la guía, se puede cambiar por Sayaad mejorado o Abrazo demoníaco.", pt = "Críticos de Seta Sombria aumentam em 4% por grau o dano de Sombra que o alvo sofre de você por 12 s (aqui 3/5: 12%). Segundo o guia, dá para trocar por Sayaad Aprimorado ou Abraço Demoníaco.", ru = "Критические удары «Стрела Тьмы» на 12 сек. увеличивают получаемый целью от вас урон от тьмы на 4% за ранг (здесь 3/5: 12%). По гайду можно заменить на «Улучшенный сайаад» или «Демоническое облачение»." }
    }
  },
  talentOrder = { "ic", "ic", "ic", "ic", "ic", "sup", "sup", "sup", "up", "up", "up", "up", "up", "dem", "dem", "idr", "idr", "idr", "ac", "iba", "iba", "sup", "sup", "pan", "pan", "pan", "ilt", "sl", "ss", "ss", "ss", "ilt", "sm", "sm", "sm", "sm", "sm", "wr", "mal", "mal", "mal", "mal", "mal", "fc", "fc", "fc", "nf", "nf", "isb", "isb", "isb" },
  trainer = {
    {
      level = 1,
      items = {
        {
          ["do"] = "learn",
          spells = { 687 }
        },
        {
          ["do"] = "info",
          note = { de = "Feuerblitz bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer. Den ersten Rang kann der Dämon laut Spieldaten schon beim Beschwören; ein Grimoire brauchst du erst für die höheren Ränge.", en = "Firebolt is taught to your demon with a grimoire from the demon trainer, not by the class trainer. According to the game data the demon already knows the first rank when summoned; you only need grimoires for the higher ranks.", fr = "Eclair de feu s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe. D’après les données du jeu, le démon connaît déjà le premier rang à l’invocation ; il ne faut un grimoire que pour les rangs supérieurs.", es = "Descarga de Fuego se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase. Según los datos del juego, el demonio ya sabe el primer rango al invocarlo; solo necesitas grimorios para los rangos superiores.", pt = "Seta de Fogo é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe. Segundo os dados do jogo, o demônio já sabe o primeiro grau ao ser invocado; você só precisa de grimórios para os graus maiores.", ru = "Огненная стрела — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса. По данным игры демон знает первый ранг уже при призыве; гримуары нужны только для более высоких рангов." }
        },
        {
          ["do"] = "learn",
          spells = { 348 }
        },
        {
          ["do"] = "learn",
          spells = { 686 }
        },
        {
          ["do"] = "info",
          note = { de = "Wichtel beschwören lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 1. Deine erste Klassenquest bekommst du gleich im Startgebiet als Schriftstück; sie führt zum Hexenmeisterlehrer, der dir nach einer kurzen Sammelaufgabe den Wichtel beibringt. Mach sie so früh wie möglich.", en = "Summon Imp is learned from a class quest, not from the trainer. From level 1. Your first class quest comes as a written note right in your starting area; it leads to the warlock trainer, who teaches you the Imp after a short collecting task. Do it as early as you can.", fr = "Invocation d'un diablotin s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 1. Votre première quête de classe arrive sous forme d’écrit dès votre zone de départ ; elle mène au maître démoniste, qui vous apprend le diablotin après une courte tâche de collecte. Faites-la au plus tôt.", es = "Invocar a diablillo se aprende con una misión de clase, no con el instructor. Desde el nivel 1. Tu primera misión de clase llega como un escrito en tu zona inicial; te lleva al instructor de brujos, que te enseña el diablillo tras una breve tarea de recolección. Hazla cuanto antes.", pt = "Evocar Diabrete é aprendido em uma missão de classe, não com o instrutor. A partir do nível 1. Sua primeira missão de classe vem como um escrito logo na zona inicial; ela leva ao instrutor de bruxo, que ensina o diabrete depois de uma pequena tarefa de coleta. Faça-a o quanto antes.", ru = "Призыв беса изучается в классовом задании, а не у учителя. С 1-го уровня. Первое классовое задание вы получаете прямо в стартовой зоне в виде записки; оно ведет к учителю чернокнижников, который после небольшого сбора учит вас призывать беса. Выполните его как можно раньше." }
        }
      }
    },
    {
      level = 4,
      items = {
        {
          ["do"] = "info",
          note = { de = "Blutpakt bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Blood Pact is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Pacte de sang s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Pacto de sangre se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Pacto de Sangue é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Кровавый союз — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 172 }
        },
        {
          ["do"] = "learn",
          spells = { 702 }
        }
      }
    },
    {
      level = 6,
      items = {
        {
          ["do"] = "learn",
          spells = { 1454 }
        },
        {
          ["do"] = "learn",
          spells = { 695 }
        }
      }
    },
    {
      level = 8,
      items = {
        {
          ["do"] = "learn",
          spells = { 980 }
        },
        {
          ["do"] = "learn",
          spells = { 5782 }
        },
        {
          ["do"] = "info",
          note = { de = "Feuerblitz bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Firebolt is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Eclair de feu s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Descarga de Fuego se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Seta de Fogo é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Огненная стрела — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        }
      }
    },
    {
      level = 10,
      items = {
        {
          ["do"] = "learn",
          spells = { 6201 }
        },
        {
          ["do"] = "learn",
          spells = { 696 }
        },
        {
          ["do"] = "learn",
          spells = { 1120 }
        },
        {
          ["do"] = "learn",
          spells = { 707 }
        },
        {
          ["do"] = "info",
          note = { de = "Leerwandler beschwören lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 10. Ein Bote schickt dich zu einem Hexenmeister in der Hauptstadt (Allianz: Kellergewölbe einer Taverne in Sturmwind; Orcs und Trolle: Orgrimmar; Untote: Undercity). Du holst einen Gegenstand und besiegst einen beschworenen Leerwandler. Orcs und Trolle können auch die Kette aus Undercity machen; sie ist viel leichter als die Höhle in Durotar.", en = "Summon Voidwalker is learned from a class quest, not from the trainer. From level 10. A messenger sends you to a warlock in the capital (Alliance: a tavern cellar in Stormwind City; orcs and trolls: Orgrimmar; undead: Undercity). You fetch an item and defeat a summoned Voidwalker. Orcs and trolls can also do the Undercity chain; it is much easier than the cave in Durotar.", fr = "Invocation d'un marcheur du Vide s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 10. Un messager vous envoie voir un démoniste dans la capitale (Alliance : la cave d’une taverne à Hurlevent ; orcs et trolls : Orgrimmar ; morts-vivants : Fossoyeuse). Vous rapportez un objet et vainquez un Marcheur du Vide invoqué. Les orcs et les trolls peuvent aussi faire la chaîne de Fossoyeuse ; elle est bien plus simple que la grotte de Durotar.", es = "Invocar a abisario se aprende con una misión de clase, no con el instructor. Desde el nivel 10. Un mensajero te envía a un brujo de la capital (Alianza: el sótano de una taberna en Ciudad de Ventormenta; orcos y trols: Orgrimmar; no-muertos: Entrañas). Consigues un objeto y derrotas a un abisario invocado. Los orcos y los trols también pueden hacer la cadena de Entrañas; es mucho más fácil que la cueva de Durotar.", pt = "Evocar Emissário do Caos é aprendido em uma missão de classe, não com o instrutor. A partir do nível 10. Um mensageiro manda você a um bruxo na capital (Aliança: o porão de uma taverna em Ventobravo; orcs e trolls: Orgrimmar; mortos-vivos: Cidade Baixa). Você busca um item e derrota um Emissário do Caos invocado. Orcs e trolls também podem fazer a cadeia de Cidade Baixa; ela é bem mais fácil que a caverna em Durotar.", ru = "Призыв демона Бездны изучается в классовом задании, а не у учителя. С 10-го уровня. Гонец отправляет вас к чернокнижнику в столице (Альянс: подвал таверны в «Штормград»; орки и тролли: «Оргриммар»; нежить: «Подгород»). Вы добываете предмет и побеждаете призванного демона Бездны. Орки и тролли тоже могут пройти цепочку из «Подгород»; она намного легче пещеры в «Дуротар»." }
        },
        {
          ["do"] = "info",
          note = { de = "Qual bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer. Den ersten Rang kann der Dämon laut Spieldaten schon beim Beschwören; ein Grimoire brauchst du erst für die höheren Ränge.", en = "Torment is taught to your demon with a grimoire from the demon trainer, not by the class trainer. According to the game data the demon already knows the first rank when summoned; you only need grimoires for the higher ranks.", fr = "Tourment s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe. D’après les données du jeu, le démon connaît déjà le premier rang à l’invocation ; il ne faut un grimoire que pour les rangs supérieurs.", es = "Tormento se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase. Según los datos del juego, el demonio ya sabe el primer rango al invocarlo; solo necesitas grimorios para los rangos superiores.", pt = "Tormento é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe. Segundo os dados do jogo, o demônio já sabe o primeiro grau ao ser invocado; você só precisa de grimórios para os graus maiores.", ru = "Мучение — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса. По данным игры демон знает первый ранг уже при призыве; гримуары нужны только для более высоких рангов." }
        }
      }
    },
    {
      level = 12,
      items = {
        {
          ["do"] = "learn",
          spells = { 1108 }
        },
        {
          ["do"] = "learn",
          spells = { 755 }
        },
        {
          ["do"] = "info",
          note = { de = "Phasenverschiebung bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Phase Shift is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Changement de phase s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Cambio de fase se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Mudança de Fase é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Бегство в астрал — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 705 }
        }
      }
    },
    {
      level = 14,
      items = {
        {
          ["do"] = "info",
          note = { de = "Blutpakt bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Blood Pact is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Pacte de sang s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Pacto de sangre se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Pacto de Sangue é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Кровавый союз — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 6222 }
        },
        {
          ["do"] = "learn",
          spells = { 704 }
        },
        {
          ["do"] = "learn",
          spells = { 689 }
        },
        {
          ["do"] = "info",
          note = { de = "Feuerschild bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Fire Shield is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Bouclier de feu s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Escudo de Fuego se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Escudo de Fogo é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Огненный щит — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        }
      }
    },
    {
      level = 16,
      items = {
        {
          ["do"] = "learn",
          spells = { 1455 }
        },
        {
          ["do"] = "info",
          note = { de = "Opferung bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Sacrifice is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Sacrifice s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Sacrificio se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Sacrificar é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Жертвоприношение — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "optional",
          spells = { 5697 },
          note = { de = "Atmen unter Wasser; praktisch, aber selten nötig.", en = "Breathing under water; handy but rarely needed.", fr = "Respirer sous l’eau ; pratique, mais rarement nécessaire.", es = "Respirar bajo el agua; práctico, pero rara vez necesario.", pt = "Respirar debaixo d’água; prático, mas raramente necessário.", ru = "Дыхание под водой; удобно, но редко нужно." }
        }
      }
    },
    {
      level = 18,
      items = {
        {
          ["do"] = "learn",
          spells = { 1014 }
        },
        {
          ["do"] = "info",
          note = { de = "Schatten verzehren bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Consume Shadows is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Consumer les ombres s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Consumir sombras se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Consumir Sombras é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Поглощение теней — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 693 }
        },
        {
          ["do"] = "info",
          note = { de = "Feuerblitz bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Firebolt is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Eclair de feu s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Descarga de Fuego se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Seta de Fogo é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Огненная стрела — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "optional",
          spells = { 5676 },
          note = { de = "Nur für Dämonologie und Zerstörung: Vor Dämonisches Brandmal zieht es die Bedrohung vom Dämon weg. Gebrechen braucht es nicht.", en = "Only for Demonology and Destruction: before Demonic Brand it pulls threat off your demon. Affliction does not need it.", fr = "Seulement pour Démonologie et Destruction : avant Marque démoniaque, il arrache la menace à votre démon. Affliction n’en a pas besoin.", es = "Solo para Demonología y Destrucción: antes de Marca demoníaca le quita la amenaza a tu demonio. Aflicción no lo necesita.", pt = "Só para Demonologia e Destruição: antes de Marca Demoníaca ele tira a ameaça do seu demônio. Suplício não precisa dele.", ru = "Только для демонологии и разрушения: до «Демоническое клеймо» отнимает угрозу у демона. Колдовству не нужно." }
        }
      }
    },
    {
      level = 20,
      items = {
        {
          ["do"] = "learn",
          spells = { 440892 }
        },
        {
          ["do"] = "learn",
          spells = { 706 }
        },
        {
          ["do"] = "learn",
          spells = { 3698 }
        },
        {
          ["do"] = "learn",
          spells = { 1094 }
        },
        {
          ["do"] = "info",
          note = { de = "Schmerzenspeitsche bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer. Den ersten Rang kann der Dämon laut Spieldaten schon beim Beschwören; ein Grimoire brauchst du erst für die höheren Ränge.", en = "Lash of Pain is taught to your demon with a grimoire from the demon trainer, not by the class trainer. According to the game data the demon already knows the first rank when summoned; you only need grimoires for the higher ranks.", fr = "Fouet de la douleur s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe. D’après les données du jeu, le démon connaît déjà le premier rang à l’invocation ; il ne faut un grimoire que pour les rangs supérieurs.", es = "Látigo doloroso se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase. Según los datos del juego, el demonio ya sabe el primer rango al invocarlo; solo necesitas grimorios para los rangos superiores.", pt = "Açoite da Dor é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe. Segundo os dados do jogo, o demônio já sabe o primeiro grau ao ser invocado; você só precisa de grimórios para os graus maiores.", ru = "Всплеск боли — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса. По данным игры демон знает первый ранг уже при призыве; гримуары нужны только для более высоких рангов." }
        },
        {
          ["do"] = "optional",
          spells = { 5740 },
          note = { de = "Flächenschaden nur für Gruppen gegen viele Gegner; allein levelst du mit Schaden über Zeit.", en = "Area damage only for groups against many enemies; solo you level with damage over time.", fr = "Dégâts de zone seulement en groupe contre beaucoup d’ennemis ; en solo, vous montez avec les dégâts sur la durée.", es = "Daño de área solo en grupo contra muchos enemigos; en solitario subes con daño en el tiempo.", pt = "Dano em área só em grupo contra muitos inimigos; sozinho você sobe com dano ao longo do tempo.", ru = "Урон по площади только в группе против многих врагов; в одиночку вы качаетесь периодическим уроном." }
        },
        {
          ["do"] = "learn",
          spells = { 698 }
        },
        {
          ["do"] = "learn",
          spells = { 1088 }
        },
        {
          ["do"] = "info",
          note = { de = "Inkubus beschwören lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 20. Eigene Kette statt des Sukkubus: Allianz und Orcs/Trolle holen einen Gegenstand in Ashenvale, Untote zwei Herzen im Silberwald und im Brachland. Ob du Sukkubus und Inkubus beide bekommen kannst oder dich entscheiden musst, ist noch zu prüfen.", en = "Summon Incubus is learned from a class quest, not from the trainer. From level 20. A chain of its own instead of the Succubus: Alliance and orcs/trolls fetch an item in Ashenvale, undead two hearts in Silverpine Forest and The Barrens. Whether you can get both Succubus and Incubus or must choose is still to verify.", fr = "Invocation d’incube s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 20. Une chaîne à part à la place de la Succube : l’Alliance et les orcs/trolls rapportent un objet de Orneval, les morts-vivants deux cœurs de Forêt des Pins argentés (Silverpine Forest) et de Les Tarides. Reste à vérifier si l’on peut avoir la Succube et l’Incube ou s’il faut choisir.", es = "Invocar íncubo se aprende con una misión de clase, no con el instructor. Desde el nivel 20. Una cadena propia en lugar del súcubo: la Alianza y los orcos/trols buscan un objeto en Vallefresno, los no-muertos dos corazones en Bosque de Argénteos y Los Baldíos. Está por comprobar si puedes tener súcubo e íncubo o debes elegir.", pt = "Evocar Íncubo é aprendido em uma missão de classe, não com o instrutor. A partir do nível 20. Uma cadeia própria no lugar do súcubo: Aliança e orcs/trolls buscam um item em Vale Gris, mortos-vivos dois corações em Floresta de Pinhaprata e Sertões. Ainda falta verificar se dá para ter súcubo e íncubo ou se é preciso escolher.", ru = "Призыв инкуба изучается в классовом задании, а не у учителя. С 20-го уровня. Отдельная цепочка вместо суккуба: Альянс, орки и тролли добывают предмет в «Ясеневый лес», нежить — два сердца в «Серебряный бор» и «Степи». Можно ли получить и суккуба, и инкуба, или нужно выбрать, требует проверки." }
        },
        {
          ["do"] = "info",
          note = { de = "Sukkubus beschwören lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 20. Die Kette beginnt beim selben Hexenmeister. Allianz: über das Brachland nach Ashenvale; Orcs und Trolle: acht Quests über das Brachland und das Steinkrallengebirge, Flugpunkte vorher holen; Untote: Herzen aus dem Silberwald und dem Sumpfland. Dazu gibt es eine kleine Seelentasche.", en = "Summon Succubus is learned from a class quest, not from the trainer. From level 20. The chain starts with the same warlock. Alliance: via The Barrens to Ashenvale; orcs and trolls: eight quests across The Barrens and Stonetalon Mountains, get the flight points first; undead: hearts from Silverpine Forest and Wetlands. You also get a small soul pouch.", fr = "Invocation d'une succube s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 20. La chaîne commence chez le même démoniste. Alliance : par Les Tarides jusqu’à Orneval ; orcs et trolls : huit quêtes entre Les Tarides et Les Serres-Rocheuses, prenez d’abord les points de vol ; morts-vivants : des cœurs de Forêt des Pins argentés (Silverpine Forest) et Les Paluns. Vous recevez aussi une petite bourse d’âmes.", es = "Invocar a súcubo se aprende con una misión de clase, no con el instructor. Desde el nivel 20. La cadena empieza con el mismo brujo. Alianza: por Los Baldíos hasta Vallefresno; orcos y trols: ocho misiones por Los Baldíos y Sierra Espolón, consigue antes los puntos de vuelo; no-muertos: corazones de Bosque de Argénteos y Los Humedales. También recibes una pequeña bolsa de almas.", pt = "Evocar Súcubo é aprendido em uma missão de classe, não com o instrutor. A partir do nível 20. A cadeia começa com o mesmo bruxo. Aliança: por Sertões até Vale Gris; orcs e trolls: oito missões por Sertões e Cordilheira das Torres de Pedra, pegue antes os pontos de voo; mortos-vivos: corações de Floresta de Pinhaprata e Pantanal. Você também ganha uma pequena bolsa de almas.", ru = "Призыв суккуба изучается в классовом задании, а не у учителя. С 20-го уровня. Цепочка начинается у того же чернокнижника. Альянс: через «Степи» в «Ясеневый лес»; орки и тролли: восемь заданий в «Степи» и «Когтистые горы», заранее откройте точки полета; нежить: сердца из «Серебряный бор» и «Болотина». В награду также маленькая сумка душ." }
        },
        {
          ["do"] = "info",
          note = { de = "Qual bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer. Jeden neuen Rang sofort kaufen: Die Bedrohung, die der Leerwandler damit erzeugt, wächst nur bis 5 Stufen nach dem Rang.", en = "Torment is taught to your demon with a grimoire from the demon trainer, not by the class trainer. Buy every new rank right away: the threat your Voidwalker builds with it only grows for 5 levels after each rank.", fr = "Tourment s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe. Achetez chaque nouveau rang tout de suite : la menace qu’il génère pour le Marcheur du Vide ne grandit que pendant 5 niveaux après chaque rang.", es = "Tormento se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase. Compra cada rango nuevo enseguida: la amenaza que genera el abisario solo crece durante 5 niveles después de cada rango.", pt = "Tormento é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe. Compre cada grau novo na hora: a ameaça que o Emissário do Caos gera com ele só cresce por 5 níveis depois de cada grau.", ru = "Мучение — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса. Покупайте каждый новый ранг сразу: угроза, которую создает демон Бездны, растет лишь 5 уровней после каждого ранга." }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest ab 20 (Questlevel 25) für beide Fraktionen: Ein Auftraggeber im Brachland will Bruchstücke aus Blackfathom-Tiefe und Burg Shadowfang; der Gegner dort ist immun gegen Schatten, nimm Feuerbrand. Zur Wahl ein Stab oder eine Kugel für die Nebenhand.", en = "Class quest from 20 (quest level 25) for both factions: a quest giver in The Barrens wants fragments from Blackfathom Deeps and Shadowfang Keep; the enemy there is immune to Shadow, use Immolate. You choose a staff or an off-hand orb.", fr = "Quête de classe dès 20 (niveau de quête 25) pour les deux factions : un donneur de quête de Les Tarides veut des fragments de Profondeurs de Brassenoire et de Donjon d'Ombrecroc ; l’ennemi là-bas est insensible à l’Ombre, prenez Immolation. Au choix un bâton ou un orbe de main gauche.", es = "Misión de clase desde el 20 (nivel de misión 25) para ambas facciones: alguien en Los Baldíos quiere fragmentos de Cavernas de Brazanegra y Castillo de Colmillo Oscuro; el enemigo de allí es inmune a las Sombras, usa Inmolar. Eliges un bastón o un orbe para la mano izquierda.", pt = "Missão de classe a partir do 20 (nível de missão 25) para as duas facções: alguém em Sertões quer fragmentos de Profundezas Negras e Bastilha da Presa Negra; o inimigo de lá é imune a Sombra, use Imolação. Você escolhe um cajado ou um orbe de mão secundária.", ru = "Классовое задание с 20-го (уровень задания 25) для обеих фракций: заказчик в «Степи» просит осколки из «Непроглядная Пучина» и «Крепость Темного Клыка»; тамошний противник невосприимчив к тьме, используйте «Жертвенный огонь». На выбор посох или сфера для левой руки." }
        }
      }
    },
    {
      level = 22,
      items = {
        {
          ["do"] = "learn",
          spells = { 6202 }
        },
        {
          ["do"] = "learn",
          spells = { 6205 }
        },
        {
          ["do"] = "learn",
          spells = { 699 }
        },
        {
          ["do"] = "optional",
          spells = { 126 },
          note = { de = "Nur zum Auskundschaften.", en = "Only for scouting.", fr = "Sert uniquement à espionner.", es = "Solo sirve para explorar.", pt = "Só serve para espiar.", ru = "Только для разведки." }
        },
        {
          ["do"] = "info",
          note = { de = "Besänftigender Kuss bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Soothing Kiss is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Baiser apaisant s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Beso calmante se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Beijo Reconfortante é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Утешительный поцелуй — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        }
      }
    },
    {
      level = 24,
      items = {
        {
          ["do"] = "learn",
          spells = { 6223 }
        },
        {
          ["do"] = "optional",
          spells = { 5138 },
          note = { de = "Nur gegen Zauberer, denen du das Mana nehmen willst; kommt in keiner Leveling-Rotation vor.", en = "Only against casters you want to drain of Mana; not part of any levelling rotation.", fr = "Seulement contre les lanceurs de sorts à priver de mana ; absent de toute rotation de montée.", es = "Solo contra lanzadores a los que quieras quitar el maná; no aparece en ninguna rotación de subida.", pt = "Só contra lançadores que você quer deixar sem mana; não aparece em nenhuma rotação de subida.", ru = "Только против заклинателей, которых нужно лишить маны; ни в одной ротации прокачки не встречается." }
        },
        {
          ["do"] = "optional",
          spells = { 8288 },
          note = { de = "Seelensplitter sammelst du mit Rang 1, der ist billiger; höhere Ränge machen nur mehr Schaden.", en = "You collect Soul Shards with rank 1, which is cheaper; higher ranks only add damage.", fr = "Les fragments d’âme se récoltent avec le rang 1, moins cher ; les rangs supérieurs n’ajoutent que des dégâts.", es = "Los fragmentos de alma se recogen con el rango 1, que es más barato; los rangos altos solo añaden daño.", pt = "Fragmentos de alma se coletam com o grau 1, mais barato; graus maiores só adicionam dano.", ru = "Осколки души собирайте 1-м рангом, он дешевле; высшие ранги лишь добавляют урона." }
        },
        {
          ["do"] = "info",
          note = { de = "Feuerschild bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Fire Shield is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Bouclier de feu s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Escudo de Fuego se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Escudo de Fogo é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Огненный щит — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "info",
          note = { de = "Opferung bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Sacrifice is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Sacrifice s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Sacrificio se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Sacrificar é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Жертвоприношение — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "optional",
          spells = { 5500 },
          note = { de = "Zeigt Dämonen in der Nähe; nur für Quests mit Dämonen nützlich.", en = "Shows nearby demons; only useful for quests involving demons.", fr = "Montre les démons proches ; utile seulement pour les quêtes avec des démons.", es = "Muestra demonios cercanos; solo útil en misiones con demonios.", pt = "Mostra demônios próximos; só é útil em missões com demônios.", ru = "Показывает демонов поблизости; полезно только в заданиях с демонами." }
        },
        {
          ["do"] = "info",
          note = { de = "Leiden bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Suffering is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Souffrance s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Sufrimiento se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Sofrimento é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Муки — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        }
      }
    },
    {
      level = 26,
      items = {
        {
          ["do"] = "info",
          note = { de = "Blutpakt bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Blood Pact is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Pacte de sang s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Pacto de sangre se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Pacto de Sangue é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Кровавый союз — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "info",
          note = { de = "Schatten verzehren bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Consume Shadows is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Consumer les ombres s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Consumir sombras se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Consumir Sombras é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Поглощение теней — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "optional",
          spells = { 1714 },
          note = { de = "In keiner Leveling-Rotation; nur gegen Zauberer, wenn der Fluchplatz frei ist.", en = "Not in any levelling rotation; only against casters when your curse slot is free.", fr = "Absent des rotations de montée ; seulement contre des lanceurs de sorts si votre place de malédiction est libre.", es = "En ninguna rotación de subida; solo contra lanzadores si tu hueco de maldición está libre.", pt = "Em nenhuma rotação de subida; só contra lançadores se o espaço de maldição estiver livre.", ru = "Ни в одной ротации прокачки; только против заклинателей, если место для проклятия свободно." }
        },
        {
          ["do"] = "optional",
          spells = { 132 },
          note = { de = "Nur gegen unsichtbare Gegner, etwa in Dungeons.", en = "Only against invisible enemies, e.g. in dungeons.", fr = "Seulement contre les ennemis invisibles, par ex. en donjon.", es = "Solo contra enemigos invisibles, p. ej. en mazmorras.", pt = "Só contra inimigos invisíveis, p. ex. em masmorras.", ru = "Только против невидимых врагов, например в подземельях." }
        },
        {
          ["do"] = "learn",
          spells = { 1456 }
        },
        {
          ["do"] = "optional",
          spells = { 17919 },
          note = { de = "Nur für Dämonologie und Zerstörung: Vor Dämonisches Brandmal zieht es die Bedrohung vom Dämon weg. Gebrechen braucht es nicht.", en = "Only for Demonology and Destruction: before Demonic Brand it pulls threat off your demon. Affliction does not need it.", fr = "Seulement pour Démonologie et Destruction : avant Marque démoniaque, il arrache la menace à votre démon. Affliction n’en a pas besoin.", es = "Solo para Demonología y Destrucción: antes de Marca demoníaca le quita la amenaza a tu demonio. Aflicción no lo necesita.", pt = "Só para Demonologia e Destruição: antes de Marca Demoníaca ele tira a ameaça do seu demônio. Suplício não precisa dele.", ru = "Только для демонологии и разрушения: до «Демоническое клеймо» отнимает угрозу у демона. Колдовству не нужно." }
        },
        {
          ["do"] = "info",
          note = { de = "Verführung bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Seduction is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Séduction s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Seducción se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Sedução é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Соблазнение — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        }
      }
    },
    {
      level = 28,
      items = {
        {
          ["do"] = "learn",
          spells = { 6217 }
        },
        {
          ["do"] = "learn",
          spells = { 710 }
        },
        {
          ["do"] = "optional",
          spells = { 6366 },
          note = { de = "Der Feuerstein gibt der Waffe Feuerschaden und kritische Treffer, das passt zu Dämonologie und Zerstörung. Gebrechen nimmt ab 36 Zauberstein herstellen.", en = "The firestone adds Fire damage and critical strikes to your weapon, which suits Demonology and Destruction. Affliction takes Create Spellstone from 36.", fr = "La pierre de feu ajoute dégâts de Feu et coups critiques à l’arme, ce qui convient à Démonologie et Destruction. Affliction prend Création de Pierre de sort dès 36.", es = "La piedra de fuego da daño de Fuego y golpes críticos al arma, algo propio de Demonología y Destrucción. Aflicción usa Crear piedra de hechizos desde el 36.", pt = "A pedra de fogo dá dano de Fogo e acertos críticos à arma, o que serve a Demonologia e Destruição. Suplício usa Criar Pedra Mágica a partir do 36.", ru = "Камень огня добавляет оружию урон от огня и критические удары — это для демонологии и разрушения. Колдовство с 36-го берет «Создание камня чар»." }
        },
        {
          ["do"] = "learn",
          spells = { 7658 }
        },
        {
          ["do"] = "info",
          note = { de = "Feuerblitz bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Firebolt is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Eclair de feu s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Descarga de Fuego se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Seta de Fogo é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Огненная стрела — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 3699 }
        },
        {
          ["do"] = "info",
          note = { de = "Schmerzenspeitsche bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Lash of Pain is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Fouet de la douleur s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Látigo doloroso se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Açoite da Dor é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Всплеск боли — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 1106 }
        }
      }
    },
    {
      level = 30,
      items = {
        {
          ["do"] = "learn",
          spells = { 20752 }
        },
        {
          ["do"] = "learn",
          spells = { 1311676 }
        },
        {
          ["do"] = "learn",
          spells = { 1086 }
        },
        {
          ["do"] = "info",
          note = { de = "Magie verschlingen bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer. Den ersten Rang kann der Dämon laut Spieldaten schon beim Beschwören; ein Grimoire brauchst du erst für die höheren Ränge.", en = "Devour Magic is taught to your demon with a grimoire from the demon trainer, not by the class trainer. According to the game data the demon already knows the first rank when summoned; you only need grimoires for the higher ranks.", fr = "Dévorer la magie s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe. D’après les données du jeu, le démon connaît déjà le premier rang à l’invocation ; il ne faut un grimoire que pour les rangs supérieurs.", es = "Devorar magia se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase. Según los datos del juego, el demonio ya sabe el primer rango al invocarlo; solo necesitas grimorios para los rangos superiores.", pt = "Devorar Magia é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe. Segundo os dados do jogo, o demônio já sabe o primeiro grau ao ser invocado; você só precisa de grimórios para os graus maiores.", ru = "Пожирание магии — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса. По данным игры демон знает первый ранг уже при призыве; гримуары нужны только для более высоких рангов." }
        },
        {
          ["do"] = "learn",
          spells = { 709 }
        },
        {
          ["do"] = "optional",
          spells = { 1949 },
          note = { de = "Flächenschaden nur für Gruppen gegen viele Gegner; allein levelst du mit Schaden über Zeit.", en = "Area damage only for groups against many enemies; solo you level with damage over time.", fr = "Dégâts de zone seulement en groupe contre beaucoup d’ennemis ; en solo, vous montez avec les dégâts sur la durée.", es = "Daño de área solo en grupo contra muchos enemigos; en solitario subes con daño en el tiempo.", pt = "Dano em área só em grupo contra muitos inimigos; sozinho você sobe com dano ao longo do tempo.", ru = "Урон по площади только в группе против многих врагов; в одиночку вы качаетесь периодическим уроном." }
        },
        {
          ["do"] = "learn",
          spells = { 2941 }
        },
        {
          ["do"] = "optional",
          spells = { 1098 },
          note = { de = "Übernimmt einen Dämon; fürs Leveln nicht nötig.", en = "Takes control of a demon; not needed for levelling.", fr = "Asservit un démon ; inutile en montée de niveau.", es = "Somete a un demonio; no hace falta para subir.", pt = "Subjuga um demônio; não é preciso para subir.", ru = "Подчиняет демона; для прокачки не нужно." }
        },
        {
          ["do"] = "info",
          note = { de = "Teufelsjäger beschwören lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 30. Die Kette führt in die Hafenstadt im Brachland; Buchteile holst du im Vorgebirge von Hillsbrad und in Tausend Nadeln, Stäbe von Gegnern im Sumpfland, am Ende besiegst du einen beschworenen Teufelsjäger. Dazu gibt es eine Seelenkiste. Alle Völker können die Kette machen, auch Trolle.", en = "Summon Felhunter is learned from a class quest, not from the trainer. From level 30. The chain leads to the port town in The Barrens; you collect book pages in Hillsbrad Foothills and Thousand Needles, rods from enemies in Wetlands, and finally defeat a summoned Felhunter. You also get a soul box. Every race can do the chain, trolls included.", fr = "Invocation d'un chasseur corrompu s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 30. La chaîne mène au port de Les Tarides ; vous récupérez des pages de livre dans Contreforts de Hautebrande et Mille pointes, des bâtons sur des ennemis de Les Paluns, puis vainquez un chasseur corrompu invoqué. Vous recevez aussi une boîte d’âmes. Toutes les races peuvent faire la chaîne, trolls compris.", es = "Invocar a manáfago se aprende con una misión de clase, no con el instructor. Desde el nivel 30. La cadena lleva al puerto de Los Baldíos; recoges páginas de libro en Laderas de Trabalomas y Las Mil Agujas, varas de enemigos en Los Humedales y al final derrotas a un manáfago invocado. También recibes una caja de almas. Todas las razas pueden hacer la cadena, también los trols.", pt = "Evocar Caçador Vil é aprendido em uma missão de classe, não com o instrutor. A partir do nível 30. A cadeia leva à cidade portuária de Sertões; você junta páginas de livro em Contraforte de Eira dos Montes e Mil Agulhas, bastões de inimigos em Pantanal e no fim derrota um caçador vil invocado. Você também ganha uma caixa de almas. Todas as raças podem fazer a cadeia, inclusive trolls.", ru = "Призыв охотника Скверны изучается в классовом задании, а не у учителя. С 30-го уровня. Цепочка ведет в портовый город в «Степи»; страницы книги вы собираете в «Предгорья Хилсбрада» и «Тысяча Игл», жезлы — с врагов в «Болотина», а в конце побеждаете призванного охотника Скверны. В награду также ящик душ. Цепочку могут пройти все расы, в том числе тролли." }
        },
        {
          ["do"] = "info",
          note = { de = "Qual bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer. Jeden neuen Rang sofort kaufen: Die Bedrohung, die der Leerwandler damit erzeugt, wächst nur bis 5 Stufen nach dem Rang.", en = "Torment is taught to your demon with a grimoire from the demon trainer, not by the class trainer. Buy every new rank right away: the threat your Voidwalker builds with it only grows for 5 levels after each rank.", fr = "Tourment s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe. Achetez chaque nouveau rang tout de suite : la menace qu’il génère pour le Marcheur du Vide ne grandit que pendant 5 niveaux après chaque rang.", es = "Tormento se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase. Compra cada rango nuevo enseguida: la amenaza que genera el abisario solo crece durante 5 niveles después de cada rango.", pt = "Tormento é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe. Compre cada grau novo na hora: a ameaça que o Emissário do Caos gera com ele só cresce por 5 níveis depois de cada grau.", ru = "Мучение — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса. Покупайте каждый новый ранг сразу: угроза, которую создает демон Бездны, растет лишь 5 уровней после каждого ранга." }
        }
      }
    },
    {
      level = 31,
      items = {
        {
          ["do"] = "info",
          note = { de = "Laut Quest-Datenbank beginnt ab 31 bei den Hexenmeisterlehrern der Hauptstädte eine lange Kette für eine Robe, über das Brachland und den Schlingendorntal. Kein Guide erwähnt sie (zu prüfen).", en = "According to the quest database a long chain for a robe starts at the warlock trainers in the capitals from 31, via The Barrens and Stranglethorn Vale. No guide mentions it (to verify).", fr = "Selon la base de quêtes, une longue chaîne pour une robe commence dès 31 chez les maîtres démonistes des capitales, par Les Tarides et Vallée de Strangleronce. Aucun guide ne la mentionne (à vérifier).", es = "Según la base de misiones, desde el 31 empieza con los instructores de brujos de las capitales una larga cadena por una túnica, por Los Baldíos y Vega de Tuercespina. Ninguna guía la menciona (por comprobar).", pt = "Segundo o banco de missões, a partir do 31 começa com os instrutores de bruxo das capitais uma longa cadeia por um manto, por Sertões e Selva do Espinhaço. Nenhum guia a menciona (a verificar).", ru = "По базе заданий с 31-го у учителей чернокнижников в столицах начинается длинная цепочка за одеяние, через «Степи» и «Тернистая долина». Ни один гайд о ней не пишет (требует проверки)." }
        }
      }
    },
    {
      level = 32,
      items = {
        {
          ["do"] = "learn",
          spells = { 7646 }
        },
        {
          ["do"] = "learn",
          spells = { 6213 },
          note = { de = "Rang 1 trotzdem auf der Leiste lassen: Er ist billiger und kürzer, gut zum kurzen Fernhalten.", en = "Keep rank 1 on your bar too: it is cheaper and shorter, good for brief control.", fr = "Gardez aussi le rang 1 sur la barre : moins cher et plus court, idéal pour un contrôle bref.", es = "Deja también el rango 1 en la barra: es más barato y corto, bueno para controlar un momento.", pt = "Mantenha também o grau 1 na barra: é mais barato e curto, bom para controlar por pouco tempo.", ru = "Оставьте на панели и 1-й ранг: он дешевле и короче, удобен для краткого контроля." }
        },
        {
          ["do"] = "info",
          note = { de = "Geringe Unsichtbarkeit bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Lesser Invisibility is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Invisibilité inférieure s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Invisibilidad inferior se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Invisibilidade Inferior é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Малая невидимость — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "info",
          note = { de = "Opferung bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Sacrifice is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Sacrifice s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Sacrificio se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Sacrificar é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Жертвоприношение — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "optional",
          spells = { 6229 },
          note = { de = "Fängt eine Weile Schattenschaden ab; nur gegen Gegner, die viel mit Schatten zaubern.", en = "Absorbs Shadow damage for a while; only against enemies that cast a lot of Shadow.", fr = "Absorbe un temps les dégâts d’Ombre ; seulement contre des ennemis qui lancent beaucoup d’Ombre.", es = "Absorbe daño de Sombras un rato; solo contra enemigos que lanzan mucha Sombra.", pt = "Absorve dano de Sombra por um tempo; só contra inimigos que lançam muita Sombra.", ru = "Какое-то время поглощает урон от тьмы; только против врагов, которые много колдуют тьмой." }
        },
        {
          ["do"] = "info",
          note = { de = "Besudeltes Blut bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Tainted Blood is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Corruption sanguine s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Sangre mácula se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Sangue Maculado é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Порченая кровь — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        }
      }
    },
    {
      level = 34,
      items = {
        {
          ["do"] = "info",
          note = { de = "Schatten verzehren bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Consume Shadows is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Consumer les ombres s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Consumir sombras se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Consumir Sombras é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Поглощение теней — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 7648 }
        },
        {
          ["do"] = "learn",
          spells = { 5699 }
        },
        {
          ["do"] = "optional",
          spells = { 6226 },
          note = { de = "Nur gegen Zauberer, denen du das Mana nehmen willst; kommt in keiner Leveling-Rotation vor.", en = "Only against casters you want to drain of Mana; not part of any levelling rotation.", fr = "Seulement contre les lanceurs de sorts à priver de mana ; absent de toute rotation de montée.", es = "Solo contra lanzadores a los que quieras quitar el maná; no aparece en ninguna rotación de subida.", pt = "Só contra lançadores que você quer deixar sem mana; não aparece em nenhuma rotação de subida.", ru = "Только против заклинателей, которых нужно лишить маны; ни в одной ротации прокачки не встречается." }
        },
        {
          ["do"] = "info",
          note = { de = "Feuerschild bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Fire Shield is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Bouclier de feu s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Escudo de Fuego se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Escudo de Fogo é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Огненный щит — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "optional",
          spells = { 6219 },
          note = { de = "Flächenschaden nur für Gruppen gegen viele Gegner; allein levelst du mit Schaden über Zeit.", en = "Area damage only for groups against many enemies; solo you level with damage over time.", fr = "Dégâts de zone seulement en groupe contre beaucoup d’ennemis ; en solo, vous montez avec les dégâts sur la durée.", es = "Daño de área solo en grupo contra muchos enemigos; en solitario subes con daño en el tiempo.", pt = "Dano em área só em grupo contra muitos inimigos; sozinho você sobe com dano ao longo do tempo.", ru = "Урон по площади только в группе против многих врагов; в одиночку вы качаетесь периодическим уроном." }
        },
        {
          ["do"] = "optional",
          spells = { 17920 },
          note = { de = "Nur für Dämonologie und Zerstörung: Vor Dämonisches Brandmal zieht es die Bedrohung vom Dämon weg. Gebrechen braucht es nicht.", en = "Only for Demonology and Destruction: before Demonic Brand it pulls threat off your demon. Affliction does not need it.", fr = "Seulement pour Démonologie et Destruction : avant Marque démoniaque, il arrache la menace à votre démon. Affliction n’en a pas besoin.", es = "Solo para Demonología y Destrucción: antes de Marca demoníaca le quita la amenaza a tu demonio. Aflicción no lo necesita.", pt = "Só para Demonologia e Destruição: antes de Marca Demoníaca ele tira a ameaça do seu demônio. Suplício não precisa dele.", ru = "Только для демонологии и разрушения: до «Демоническое клеймо» отнимает угрозу у демона. Колдовству не нужно." }
        },
        {
          ["do"] = "info",
          note = { de = "Besänftigender Kuss bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Soothing Kiss is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Baiser apaisant s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Beso calmante se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Beijo Reconfortante é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Утешительный поцелуй — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        }
      }
    },
    {
      level = 35,
      items = {
        {
          ["do"] = "info",
          note = { de = "Laut Quest-Datenbank gibt es ab 35 eine Kette um eine Kugel aus den Marschen von Dustwallow und Desolace, mit einer Elite-Prüfung unter Zeitdruck; zur Wahl eine Kugel oder ein Stab. Nur aus der Quest-Datenbank belegt (zu prüfen).", en = "According to the quest database a chain about an orb starts from 35, via Dustwallow Marsh and Desolace, with a timed elite trial; you choose an orb or a staff. Only backed by the quest database (to verify).", fr = "Selon la base de quêtes, une chaîne autour d’un orbe commence dès 35, par Marécage d'Âprefange et Désolace, avec une épreuve élite chronométrée ; au choix un orbe ou un bâton. Seule la base de quêtes l’atteste (à vérifier).", es = "Según la base de misiones, desde el 35 hay una cadena en torno a un orbe, por Marjal Revolcafango y Desolace, con una prueba élite contrarreloj; eliges un orbe o un bastón. Solo la respalda la base de misiones (por comprobar).", pt = "Segundo o banco de missões, a partir do 35 há uma cadeia sobre um orbe, por Pântano Vadeoso e Desolação, com uma prova de elite cronometrada; você escolhe um orbe ou um cajado. Só o banco de missões a confirma (a verificar).", ru = "По базе заданий с 35-го есть цепочка вокруг сферы через «Пылевые топи» и «Пустоши» с элитным испытанием на время; на выбор сфера или посох. Подтверждено только базой заданий (требует проверки)." }
        }
      }
    },
    {
      level = 36,
      items = {
        {
          ["do"] = "optional",
          spells = { 17951 },
          note = { de = "Der Feuerstein gibt der Waffe Feuerschaden und kritische Treffer, das passt zu Dämonologie und Zerstörung. Gebrechen nimmt ab 36 Zauberstein herstellen.", en = "The firestone adds Fire damage and critical strikes to your weapon, which suits Demonology and Destruction. Affliction takes Create Spellstone from 36.", fr = "La pierre de feu ajoute dégâts de Feu et coups critiques à l’arme, ce qui convient à Démonologie et Destruction. Affliction prend Création de Pierre de sort dès 36.", es = "La piedra de fuego da daño de Fuego y golpes críticos al arma, algo propio de Demonología y Destrucción. Aflicción usa Crear piedra de hechizos desde el 36.", pt = "A pedra de fogo dá dano de Fogo e acertos críticos à arma, o que serve a Demonologia e Destruição. Suplício usa Criar Pedra Mágica a partir do 36.", ru = "Камень огня добавляет оружию урон от огня и критические удары — это для демонологии и разрушения. Колдовство с 36-го берет «Создание камня чар»." }
        },
        {
          ["do"] = "learn",
          spells = { 2362 }
        },
        {
          ["do"] = "learn",
          spells = { 3700 }
        },
        {
          ["do"] = "info",
          note = { de = "Schmerzenspeitsche bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Lash of Pain is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Fouet de la douleur s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Látigo doloroso se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Açoite da Dor é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Всплеск боли — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 11687 }
        },
        {
          ["do"] = "learn",
          spells = { 7641 }
        },
        {
          ["do"] = "info",
          note = { de = "Zaubersperre bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Spell Lock is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Verrou magique s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Bloqueo de hechizo se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Bloquear Feitiço é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Запрет чар — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "info",
          note = { de = "Leiden bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Suffering is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Souffrance s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Sufrimiento se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Sofrimento é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Муки — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        }
      }
    },
    {
      level = 38,
      items = {
        {
          ["do"] = "learn",
          spells = { 11711 }
        },
        {
          ["do"] = "info",
          note = { de = "Blutpakt bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Blood Pact is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Pacte de sang s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Pacto de sangre se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Pacto de Sangue é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Кровавый союз — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "optional",
          spells = { 2970 },
          note = { de = "Nur gegen unsichtbare Gegner, etwa in Dungeons.", en = "Only against invisible enemies, e.g. in dungeons.", fr = "Seulement contre les ennemis invisibles, par ex. en donjon.", es = "Solo contra enemigos invisibles, p. ej. en mazmorras.", pt = "Só contra inimigos invisíveis, p. ex. em masmorras.", ru = "Только против невидимых врагов, например в подземельях." }
        },
        {
          ["do"] = "info",
          note = { de = "Magie verschlingen bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Devour Magic is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Dévorer la magie s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Devorar magia se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Devorar Magia é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Пожирание магии — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 7651 }
        },
        {
          ["do"] = "optional",
          spells = { 8289 },
          note = { de = "Seelensplitter sammelst du mit Rang 1, der ist billiger; höhere Ränge machen nur mehr Schaden.", en = "You collect Soul Shards with rank 1, which is cheaper; higher ranks only add damage.", fr = "Les fragments d’âme se récoltent avec le rang 1, moins cher ; les rangs supérieurs n’ajoutent que des dégâts.", es = "Los fragmentos de alma se recogen con el rango 1, que es más barato; los rangos altos solo añaden daño.", pt = "Fragmentos de alma se coletam com o grau 1, mais barato; graus maiores só adicionam dano.", ru = "Осколки души собирайте 1-м рангом, он дешевле; высшие ранги лишь добавляют урона." }
        },
        {
          ["do"] = "info",
          note = { de = "Feuerblitz bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Firebolt is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Eclair de feu s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Descarga de Fuego se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Seta de Fogo é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Огненная стрела — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 18879 }
        }
      }
    },
    {
      level = 40,
      items = {
        {
          ["do"] = "learn",
          spells = { 20755 }
        },
        {
          ["do"] = "learn",
          spells = { 1311677 }
        },
        {
          ["do"] = "learn",
          spells = { 11733 }
        },
        {
          ["do"] = "learn",
          spells = { 5484 }
        },
        {
          ["do"] = "learn",
          spells = { 11665 }
        },
        {
          ["do"] = "info",
          note = { de = "Opferung bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Sacrifice is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Sacrifice s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Sacrificio se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Sacrificar é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Жертвоприношение — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "info",
          note = { de = "Besudeltes Blut bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Tainted Blood is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Corruption sanguine s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Sangre mácula se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Sangue Maculado é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Порченая кровь — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "info",
          note = { de = "Qual bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer. Jeden neuen Rang sofort kaufen: Die Bedrohung, die der Leerwandler damit erzeugt, wächst nur bis 5 Stufen nach dem Rang.", en = "Torment is taught to your demon with a grimoire from the demon trainer, not by the class trainer. Buy every new rank right away: the threat your Voidwalker builds with it only grows for 5 levels after each rank.", fr = "Tourment s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe. Achetez chaque nouveau rang tout de suite : la menace qu’il génère pour le Marcheur du Vide ne grandit que pendant 5 niveaux après chaque rang.", es = "Tormento se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase. Compra cada rango nuevo enseguida: la amenaza que genera el abisario solo crece durante 5 niveles después de cada rango.", pt = "Tormento é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe. Compre cada grau novo na hora: a ameaça que o Emissário do Caos gera com ele só cresce por 5 níveis depois de cada grau.", ru = "Мучение — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса. Покупайте каждый новый ранг сразу: угроза, которую создает демон Бездны, растет лишь 5 уровней после каждого ранга." }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest ab 40: Der Hexenmeisterlehrer der Hauptstadt schickt dich in die Hafenstadt im Brachland; dort lernst du kostenlos, dein eigenes Reittier zu beschwören, seit dem 9. November samt Reitfertigkeit. Ab 40 gibt es außerdem eine zweite Talentverteilung beim Klassenlehrer.", en = "Class quest from 40: the warlock trainer in the capital sends you to the port town in The Barrens; there you learn for free to summon your own mount, including the riding skill since 9 November. From 40 the class trainer also offers a second talent spec.", fr = "Quête de classe dès 40 : le maître démoniste de la capitale vous envoie au port de Les Tarides ; vous y apprenez gratuitement à invoquer votre propre monture, compétence de monte comprise depuis le 9 novembre. Dès 40, le maître de classe propose aussi une seconde spécialisation de talents.", es = "Misión de clase desde el 40: el instructor de brujos de la capital te envía al puerto de Los Baldíos; allí aprendes gratis a invocar tu propia montura, con la habilidad de equitación incluida desde el 9 de noviembre. Desde el 40 el instructor de clase ofrece además una segunda especialización de talentos.", pt = "Missão de classe a partir do 40: o instrutor de bruxo da capital manda você à cidade portuária de Sertões; lá você aprende de graça a invocar sua própria montaria, com a habilidade de montaria incluída desde 9 de novembro. A partir do 40 o instrutor de classe também oferece uma segunda especialização de talentos.", ru = "Классовое задание с 40-го: учитель чернокнижников в столице отправляет вас в портовый город в «Степи»; там вы бесплатно учитесь призывать собственного скакуна, с 9 ноября вместе с навыком верховой езды. С 40-го учитель класса также предлагает вторую специализацию талантов." }
        }
      }
    },
    {
      level = 42,
      items = {
        {
          ["do"] = "info",
          note = { de = "Schatten verzehren bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Consume Shadows is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Consumer les ombres s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Consumir sombras se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Consumir Sombras é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Поглощение теней — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 7659 }
        },
        {
          ["do"] = "learn",
          spells = { 11707 }
        },
        {
          ["do"] = "learn",
          spells = { 6789 }
        },
        {
          ["do"] = "optional",
          spells = { 11683 },
          note = { de = "Flächenschaden nur für Gruppen gegen viele Gegner; allein levelst du mit Schaden über Zeit.", en = "Area damage only for groups against many enemies; solo you level with damage over time.", fr = "Dégâts de zone seulement en groupe contre beaucoup d’ennemis ; en solo, vous montez avec les dégâts sur la durée.", es = "Daño de área solo en grupo contra muchos enemigos; en solitario subes con daño en el tiempo.", pt = "Dano em área só em grupo contra muitos inimigos; sozinho você sobe com dano ao longo do tempo.", ru = "Урон по площади только в группе против многих врагов; в одиночку вы качаетесь периодическим уроном." }
        },
        {
          ["do"] = "info",
          note = { de = "Paranoia bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Paranoia is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Paranoïa s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Paranoia se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Paranoia é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Паранойя — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "optional",
          spells = { 17921 },
          note = { de = "Nur für Dämonologie und Zerstörung: Vor Dämonisches Brandmal zieht es die Bedrohung vom Dämon weg. Gebrechen braucht es nicht.", en = "Only for Demonology and Destruction: before Demonic Brand it pulls threat off your demon. Affliction does not need it.", fr = "Seulement pour Démonologie et Destruction : avant Marque démoniaque, il arrache la menace à votre démon. Affliction n’en a pas besoin.", es = "Solo para Demonología y Destrucción: antes de Marca demoníaca le quita la amenaza a tu demonio. Aflicción no lo necesita.", pt = "Só para Demonologia e Destruição: antes de Marca Demoníaca ele tira a ameaça do seu demônio. Suplício não precisa dele.", ru = "Только для демонологии и разрушения: до «Демоническое клеймо» отнимает угрозу у демона. Колдовству не нужно." }
        },
        {
          ["do"] = "optional",
          spells = { 11739 },
          note = { de = "Fängt eine Weile Schattenschaden ab; nur gegen Gegner, die viel mit Schatten zaubern.", en = "Absorbs Shadow damage for a while; only against enemies that cast a lot of Shadow.", fr = "Absorbe un temps les dégâts d’Ombre ; seulement contre des ennemis qui lancent beaucoup d’Ombre.", es = "Absorbe daño de Sombras un rato; solo contra enemigos que lanzan mucha Sombra.", pt = "Absorve dano de Sombra por um tempo; só contra inimigos que lançam muita Sombra.", ru = "Какое-то время поглощает урон от тьмы; только против врагов, которые много колдуют тьмой." }
        }
      }
    },
    {
      level = 44,
      items = {
        {
          ["do"] = "learn",
          spells = { 11671 }
        },
        {
          ["do"] = "optional",
          spells = { 11703 },
          note = { de = "Nur gegen Zauberer, denen du das Mana nehmen willst; kommt in keiner Leveling-Rotation vor.", en = "Only against casters you want to drain of Mana; not part of any levelling rotation.", fr = "Seulement contre les lanceurs de sorts à priver de mana ; absent de toute rotation de montée.", es = "Solo contra lanzadores a los que quieras quitar el maná; no aparece en ninguna rotación de subida.", pt = "Só contra lançadores que você quer deixar sem mana; não aparece em nenhuma rotação de subida.", ru = "Только против заклинателей, которых нужно лишить маны; ни в одной ротации прокачки не встречается." }
        },
        {
          ["do"] = "info",
          note = { de = "Feuerschild bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Fire Shield is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Bouclier de feu s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Escudo de Fuego se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Escudo de Fogo é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Огненный щит — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 11693 }
        },
        {
          ["do"] = "info",
          note = { de = "Schmerzenspeitsche bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Lash of Pain is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Fouet de la douleur s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Látigo doloroso se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Açoite da Dor é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Всплеск боли — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 11659 }
        },
        {
          ["do"] = "optional",
          spells = { 11725 },
          note = { de = "Übernimmt einen Dämon; fürs Leveln nicht nötig.", en = "Takes control of a demon; not needed for levelling.", fr = "Asservit un démon ; inutile en montée de niveau.", es = "Somete a un demonio; no hace falta para subir.", pt = "Subjuga um demônio; não é preciso para subir.", ru = "Подчиняет демона; для прокачки не нужно." }
        }
      }
    },
    {
      level = 46,
      items = {
        {
          ["do"] = "optional",
          spells = { 17952 },
          note = { de = "Der Feuerstein gibt der Waffe Feuerschaden und kritische Treffer, das passt zu Dämonologie und Zerstörung. Gebrechen nimmt ab 36 Zauberstein herstellen.", en = "The firestone adds Fire damage and critical strikes to your weapon, which suits Demonology and Destruction. Affliction takes Create Spellstone from 36.", fr = "La pierre de feu ajoute dégâts de Feu et coups critiques à l’arme, ce qui convient à Démonologie et Destruction. Affliction prend Création de Pierre de sort dès 36.", es = "La piedra de fuego da daño de Fuego y golpes críticos al arma, algo propio de Demonología y Destrucción. Aflicción usa Crear piedra de hechizos desde el 36.", pt = "A pedra de fogo dá dano de Fogo e acertos críticos à arma, o que serve a Demonologia e Destruição. Suplício usa Criar Pedra Mágica a partir do 36.", ru = "Камень огня добавляет оружию урон от огня и критические удары — это для демонологии и разрушения. Колдовство с 36-го берет «Создание камня чар»." }
        },
        {
          ["do"] = "learn",
          spells = { 11729 }
        },
        {
          ["do"] = "info",
          note = { de = "Magie verschlingen bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Devour Magic is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Dévorer la magie s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Devorar magia se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Devorar Magia é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Пожирание магии — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 11699 }
        },
        {
          ["do"] = "learn",
          spells = { 11688 }
        },
        {
          ["do"] = "optional",
          spells = { 11677 },
          note = { de = "Flächenschaden nur für Gruppen gegen viele Gegner; allein levelst du mit Schaden über Zeit.", en = "Area damage only for groups against many enemies; solo you level with damage over time.", fr = "Dégâts de zone seulement en groupe contre beaucoup d’ennemis ; en solo, vous montez avec les dégâts sur la durée.", es = "Daño de área solo en grupo contra muchos enemigos; en solitario subes con daño en el tiempo.", pt = "Dano em área só em grupo contra muitos inimigos; sozinho você sobe com dano ao longo do tempo.", ru = "Урон по площади только в группе против многих врагов; в одиночку вы качаетесь периодическим уроном." }
        },
        {
          ["do"] = "info",
          note = { de = "Besänftigender Kuss bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Soothing Kiss is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Baiser apaisant s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Beso calmante se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Beijo Reconfortante é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Утешительный поцелуй — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        }
      }
    },
    {
      level = 48,
      items = {
        {
          ["do"] = "learn",
          spells = { 11712 }
        },
        {
          ["do"] = "learn",
          spells = { 18647 }
        },
        {
          ["do"] = "learn",
          spells = { 17727 }
        },
        {
          ["do"] = "info",
          note = { de = "Feuerblitz bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Firebolt is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Eclair de feu s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Descarga de Fuego se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Seta de Fogo é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Огненная стрела — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "info",
          note = { de = "Opferung bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Sacrifice is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Sacrifice s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Sacrificio se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Sacrificar é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Жертвоприношение — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 18880 }
        },
        {
          ["do"] = "optional",
          spells = { 6353 },
          note = { de = "Gehört zu Dämonologie und Zerstörung; die Gebrechen-Rotation nutzt es nicht.", en = "Belongs to Demonology and Destruction; the Affliction rotation does not use it.", fr = "Relève de Démonologie et de Destruction ; la rotation Affliction ne l’utilise pas.", es = "Pertenece a Demonología y Destrucción; la rotación de Aflicción no lo usa.", pt = "Pertence a Demonologia e Destruição; a rotação de Suplício não o usa.", ru = "Относится к демонологии и разрушению; ротация колдовства его не использует." }
        },
        {
          ["do"] = "info",
          note = { de = "Leiden bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Suffering is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Souffrance s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Sufrimiento se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Sofrimento é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Муки — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "info",
          note = { de = "Besudeltes Blut bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Tainted Blood is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Corruption sanguine s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Sangre mácula se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Sangue Maculado é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Порченая кровь — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        }
      }
    },
    {
      level = 50,
      items = {
        {
          ["do"] = "info",
          note = { de = "Blutpakt bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Blood Pact is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Pacte de sang s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Pacto de sangre se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Pacto de Sangue é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Кровавый союз — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "info",
          note = { de = "Schatten verzehren bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Consume Shadows is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Consumer les ombres s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Consumir sombras se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Consumir Sombras é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Поглощение теней — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 20756 }
        },
        {
          ["do"] = "optional",
          spells = { 11719 },
          note = { de = "In keiner Leveling-Rotation; nur gegen Zauberer, wenn der Fluchplatz frei ist.", en = "Not in any levelling rotation; only against casters when your curse slot is free.", fr = "Absent des rotations de montée ; seulement contre des lanceurs de sorts si votre place de malédiction est libre.", es = "En ninguna rotación de subida; solo contra lanzadores si tu hueco de maldición está libre.", pt = "Em nenhuma rotação de subida; só contra lançadores se o espaço de maldição estiver livre.", ru = "Ни в одной ротации прокачки; только против заклинателей, если место для проклятия свободно." }
        },
        {
          ["do"] = "learn",
          spells = { 1311680 }
        },
        {
          ["do"] = "learn",
          spells = { 17925 }
        },
        {
          ["do"] = "learn",
          spells = { 11734 }
        },
        {
          ["do"] = "optional",
          spells = { 11743 },
          note = { de = "Nur gegen unsichtbare Gegner, etwa in Dungeons.", en = "Only against invisible enemies, e.g. in dungeons.", fr = "Seulement contre les ennemis invisibles, par ex. en donjon.", es = "Solo contra enemigos invisibles, p. ej. en mazmorras.", pt = "Só contra inimigos invisíveis, p. ex. em masmorras.", ru = "Только против невидимых врагов, например в подземельях." }
        },
        {
          ["do"] = "learn",
          spells = { 11667 }
        },
        {
          ["do"] = "optional",
          spells = { 1122 },
          note = { de = "Die Spieldaten nennen für Inferno nur Stufe 50, nicht woher. Ein Guide nennt den Klassenlehrer, ein anderer eine Quest; Quest-Datenbanken nennen dafür eine Kette in Teufelswald mit einer Elite-Aufgabe (zu prüfen). Fürs Leveln nicht nötig.", en = "The game data only give level 50 for Inferno, not where it comes from. One guide names the class trainer, another a quest; quest databases name a chain in Felwood with an elite task for it (to verify). Not needed for levelling.", fr = "Les données du jeu ne donnent pour Inferno que le niveau 50, sans dire d’où il vient. Un guide cite le maître de classe, un autre une quête ; les bases de quêtes citent une chaîne en Gangrebois (Felwood) avec une tâche élite (à vérifier). Inutile en montée de niveau.", es = "Los datos del juego solo dan el nivel 50 para Inferno, no de dónde sale. Una guía cita al instructor de clase, otra una misión; las bases de misiones citan una cadena en Frondavil con una tarea élite (por comprobar). No hace falta para subir.", pt = "Os dados do jogo só dão o nível 50 para Inferno, não de onde vem. Um guia cita o instrutor de classe, outro uma missão; bancos de missões citam uma cadeia em Selva Maleva com uma tarefa de elite (a verificar). Não é preciso para subir.", ru = "В данных игры для «Инфернал» указан только 50-й уровень, без источника. Один гайд называет учителя класса, другой — задание; базы заданий называют цепочку в «Оскверненный лес» с элитным заданием (требует проверки). Для прокачки не нужно." }
        },
        {
          ["do"] = "optional",
          spells = { 17922 },
          note = { de = "Nur für Dämonologie und Zerstörung: Vor Dämonisches Brandmal zieht es die Bedrohung vom Dämon weg. Gebrechen braucht es nicht.", en = "Only for Demonology and Destruction: before Demonic Brand it pulls threat off your demon. Affliction does not need it.", fr = "Seulement pour Démonologie et Destruction : avant Marque démoniaque, il arrache la menace à votre démon. Affliction n’en a pas besoin.", es = "Solo para Demonología y Destrucción: antes de Marca demoníaca le quita la amenaza a tu demonio. Aflicción no lo necesita.", pt = "Só para Demonologia e Destruição: antes de Marca Demoníaca ele tira a ameaça do seu demônio. Suplício não precisa dele.", ru = "Только для демонологии и разрушения: до «Демоническое клеймо» отнимает угрозу у демона. Колдовству не нужно." }
        },
        {
          ["do"] = "info",
          note = { de = "Qual bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer. Jeden neuen Rang sofort kaufen: Die Bedrohung, die der Leerwandler damit erzeugt, wächst nur bis 5 Stufen nach dem Rang.", en = "Torment is taught to your demon with a grimoire from the demon trainer, not by the class trainer. Buy every new rank right away: the threat your Voidwalker builds with it only grows for 5 levels after each rank.", fr = "Tourment s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe. Achetez chaque nouveau rang tout de suite : la menace qu’il génère pour le Marcheur du Vide ne grandit que pendant 5 niveaux après chaque rang.", es = "Tormento se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase. Compra cada rango nuevo enseguida: la amenaza que genera el abisario solo crece durante 5 niveles después de cada rango.", pt = "Tormento é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe. Compre cada grau novo na hora: a ameaça que o Emissário do Caos gera com ele só cresce por 5 níveis depois de cada grau.", ru = "Мучение — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса. Покупайте каждый новый ранг сразу: угроза, которую создает демон Бездны, растет лишь 5 уровней после каждого ранга." }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest ab 50 im Teufelswald für beide Fraktionen: Ein Wichtel will Teufelsstoff und Zutaten aus der Gegend, zuletzt Federn aus dem Versunkener Tempel. Zur Wahl ein Stab, ein Schmuckstück oder eine Robe.", en = "Class quest from 50 in Felwood for both factions: an imp wants felcloth and local ingredients, finally feathers from Sunken Temple. You choose a staff, a trinket or a robe.", fr = "Quête de classe dès 50 en Gangrebois (Felwood) pour les deux factions : un diablotin veut de l’étoffe gangrenée et des ingrédients locaux, enfin des plumes de Temple englouti. Au choix un bâton, un bijou ou une robe.", es = "Misión de clase desde el 50 en Frondavil para ambas facciones: un diablillo quiere tela vil e ingredientes de la zona y al final plumas de Templo Sumergido. Eliges un bastón, un abalorio o una túnica.", pt = "Missão de classe a partir do 50 em Selva Maleva para as duas facções: um diabrete quer tecido vil e ingredientes da região, por fim penas de Templo Submerso. Você escolhe um cajado, um berloque ou um manto.", ru = "Классовое задание с 50-го в «Оскверненный лес» для обеих фракций: бес хочет ткань Скверны и местные ингредиенты, а в конце перья из «Затонувший храм». На выбор посох, аксессуар или одеяние." }
        }
      }
    },
    {
      level = 52,
      items = {
        {
          ["do"] = "learn",
          spells = { 11708 }
        },
        {
          ["do"] = "optional",
          spells = { 11675 },
          note = { de = "Seelensplitter sammelst du mit Rang 1, der ist billiger; höhere Ränge machen nur mehr Schaden.", en = "You collect Soul Shards with rank 1, which is cheaper; higher ranks only add damage.", fr = "Les fragments d’âme se récoltent avec le rang 1, moins cher ; les rangs supérieurs n’ajoutent que des dégâts.", es = "Los fragmentos de alma se recogen con el rango 1, que es más barato; los rangos altos solo añaden daño.", pt = "Fragmentos de alma se coletam com o grau 1, mais barato; graus maiores só adicionam dano.", ru = "Осколки души собирайте 1-м рангом, он дешевле; высшие ранги лишь добавляют урона." }
        },
        {
          ["do"] = "learn",
          spells = { 11694 }
        },
        {
          ["do"] = "info",
          note = { de = "Schmerzenspeitsche bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Lash of Pain is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Fouet de la douleur s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Látigo doloroso se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Açoite da Dor é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Всплеск боли — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 11660 }
        },
        {
          ["do"] = "optional",
          spells = { 11740 },
          note = { de = "Fängt eine Weile Schattenschaden ab; nur gegen Gegner, die viel mit Schatten zaubern.", en = "Absorbs Shadow damage for a while; only against enemies that cast a lot of Shadow.", fr = "Absorbe un temps les dégâts d’Ombre ; seulement contre des ennemis qui lancent beaucoup d’Ombre.", es = "Absorbe daño de Sombras un rato; solo contra enemigos que lanzan mucha Sombra.", pt = "Absorve dano de Sombra por um tempo; só contra inimigos que lançam muita Sombra.", ru = "Какое-то время поглощает урон от тьмы; только против врагов, которые много колдуют тьмой." }
        },
        {
          ["do"] = "info",
          note = { de = "Zaubersperre bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Spell Lock is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Verrou magique s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Bloqueo de hechizo se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Bloquear Feitiço é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Запрет чар — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        }
      }
    },
    {
      level = 54,
      items = {
        {
          ["do"] = "learn",
          spells = { 11672 }
        },
        {
          ["do"] = "info",
          note = { de = "Magie verschlingen bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Devour Magic is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Dévorer la magie s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Devorar magia se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Devorar Magia é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Пожирание магии — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 11700 }
        },
        {
          ["do"] = "optional",
          spells = { 11704 },
          note = { de = "Nur gegen Zauberer, denen du das Mana nehmen willst; kommt in keiner Leveling-Rotation vor.", en = "Only against casters you want to drain of Mana; not part of any levelling rotation.", fr = "Seulement contre les lanceurs de sorts à priver de mana ; absent de toute rotation de montée.", es = "Solo contra lanzadores a los que quieras quitar el maná; no aparece en ninguna rotación de subida.", pt = "Só contra lançadores que você quer deixar sem mana; não aparece em nenhuma rotação de subida.", ru = "Только против заклинателей, которых нужно лишить маны; ни в одной ротации прокачки не встречается." }
        },
        {
          ["do"] = "info",
          note = { de = "Feuerschild bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Fire Shield is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Bouclier de feu s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Escudo de Fuego se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Escudo de Fogo é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Огненный щит — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "optional",
          spells = { 11684 },
          note = { de = "Flächenschaden nur für Gruppen gegen viele Gegner; allein levelst du mit Schaden über Zeit.", en = "Area damage only for groups against many enemies; solo you level with damage over time.", fr = "Dégâts de zone seulement en groupe contre beaucoup d’ennemis ; en solo, vous montez avec les dégâts sur la durée.", es = "Daño de área solo en grupo contra muchos enemigos; en solitario subes con daño en el tiempo.", pt = "Dano em área só em grupo contra muitos inimigos; sozinho você sobe com dano ao longo do tempo.", ru = "Урон по площади только в группе против многих врагов; в одиночку вы качаетесь периодическим уроном." }
        },
        {
          ["do"] = "learn",
          spells = { 17928 }
        }
      }
    },
    {
      level = 56,
      items = {
        {
          ["do"] = "optional",
          spells = { 17953 },
          note = { de = "Der Feuerstein gibt der Waffe Feuerschaden und kritische Treffer, das passt zu Dämonologie und Zerstörung. Gebrechen nimmt ab 36 Zauberstein herstellen.", en = "The firestone adds Fire damage and critical strikes to your weapon, which suits Demonology and Destruction. Affliction takes Create Spellstone from 36.", fr = "La pierre de feu ajoute dégâts de Feu et coups critiques à l’arme, ce qui convient à Démonologie et Destruction. Affliction prend Création de Pierre de sort dès 36.", es = "La piedra de fuego da daño de Fuego y golpes críticos al arma, algo propio de Demonología y Destrucción. Aflicción usa Crear piedra de hechizos desde el 36.", pt = "A pedra de fogo dá dano de Fogo e acertos críticos à arma, o que serve a Demonologia e Destruição. Suplício usa Criar Pedra Mágica a partir do 36.", ru = "Камень огня добавляет оружию урон от огня и критические удары — это для демонологии и разрушения. Колдовство с 36-го берет «Создание камня чар»." }
        },
        {
          ["do"] = "learn",
          spells = { 11717 }
        },
        {
          ["do"] = "learn",
          spells = { 6215 }
        },
        {
          ["do"] = "learn",
          spells = { 11689 }
        },
        {
          ["do"] = "info",
          note = { de = "Opferung bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Sacrifice is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Sacrifice s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Sacrificio se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Sacrificar é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Жертвоприношение — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "optional",
          spells = { 17924 },
          note = { de = "Gehört zu Dämonologie und Zerstörung; die Gebrechen-Rotation nutzt es nicht.", en = "Belongs to Demonology and Destruction; the Affliction rotation does not use it.", fr = "Relève de Démonologie et de Destruction ; la rotation Affliction ne l’utilise pas.", es = "Pertenece a Demonología y Destrucción; la rotación de Aflicción no lo usa.", pt = "Pertence a Demonologia e Destruição; a rotação de Suplício não o usa.", ru = "Относится к демонологии и разрушению; ротация колдовства его не использует." }
        },
        {
          ["do"] = "info",
          note = { de = "Besudeltes Blut bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Tainted Blood is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Corruption sanguine s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Sangre mácula se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Sangue Maculado é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Порченая кровь — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        }
      }
    },
    {
      level = 58,
      items = {
        {
          ["do"] = "learn",
          spells = { 11713 }
        },
        {
          ["do"] = "info",
          note = { de = "Schatten verzehren bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Consume Shadows is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Consumer les ombres s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Consumir sombras se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Consumir Sombras é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Поглощение теней — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "learn",
          spells = { 11730 }
        },
        {
          ["do"] = "learn",
          spells = { 17926 }
        },
        {
          ["do"] = "info",
          note = { de = "Feuerblitz bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Firebolt is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Eclair de feu s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Descarga de Fuego se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Seta de Fogo é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Огненная стрела — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "optional",
          spells = { 11678 },
          note = { de = "Flächenschaden nur für Gruppen gegen viele Gegner; allein levelst du mit Schaden über Zeit.", en = "Area damage only for groups against many enemies; solo you level with damage over time.", fr = "Dégâts de zone seulement en groupe contre beaucoup d’ennemis ; en solo, vous montez avec les dégâts sur la durée.", es = "Daño de área solo en grupo contra muchos enemigos; en solitario subes con daño en el tiempo.", pt = "Dano em área só em grupo contra muitos inimigos; sozinho você sobe com dano ao longo do tempo.", ru = "Урон по площади только в группе против многих врагов; в одиночку вы качаетесь периодическим уроном." }
        },
        {
          ["do"] = "optional",
          spells = { 17923 },
          note = { de = "Nur für Dämonologie und Zerstörung: Vor Dämonisches Brandmal zieht es die Bedrohung vom Dämon weg. Gebrechen braucht es nicht.", en = "Only for Demonology and Destruction: before Demonic Brand it pulls threat off your demon. Affliction does not need it.", fr = "Seulement pour Démonologie et Destruction : avant Marque démoniaque, il arrache la menace à votre démon. Affliction n’en a pas besoin.", es = "Solo para Demonología y Destrucción: antes de Marca demoníaca le quita la amenaza a tu demonio. Aflicción no lo necesita.", pt = "Só para Demonologia e Destruição: antes de Marca Demoníaca ele tira a ameaça do seu demônio. Suplício não precisa dele.", ru = "Только для демонологии и разрушения: до «Демоническое клеймо» отнимает угрозу у демона. Колдовству не нужно." }
        },
        {
          ["do"] = "learn",
          spells = { 18881 }
        },
        {
          ["do"] = "info",
          note = { de = "Besänftigender Kuss bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Soothing Kiss is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Baiser apaisant s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Beso calmante se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Beijo Reconfortante é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Утешительный поцелуй — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "optional",
          spells = { 11726 },
          note = { de = "Übernimmt einen Dämon; fürs Leveln nicht nötig.", en = "Takes control of a demon; not needed for levelling.", fr = "Asservit un démon ; inutile en montée de niveau.", es = "Somete a un demonio; no hace falta para subir.", pt = "Subjuga um demônio; não é preciso para subir.", ru = "Подчиняет демона; для прокачки не нужно." }
        }
      }
    },
    {
      level = 60,
      items = {
        {
          ["do"] = "optional",
          spells = { 603 },
          note = { de = "Nur für Bosse, die noch mindestens eine Minute leben; der Zermürben-Build im Schlachtzug lässt es ganz weg.", en = "Only for bosses that live at least another minute; the Wrack raid build leaves it out entirely.", fr = "Seulement pour les boss qui vivent encore au moins une minute ; le build Calvaire de raid s’en passe complètement.", es = "Solo para jefes que vivan al menos un minuto más; el build de Arruinar para bandas lo deja fuera.", pt = "Só para chefes que vivam pelo menos mais um minuto; a build de Destruição para raides o deixa de fora.", ru = "Только для боссов, которые проживут еще не меньше минуты; рейдовая сборка с «Судороги» обходится без него." }
        },
        {
          ["do"] = "learn",
          spells = { 25311 }
        },
        {
          ["do"] = "learn",
          spells = { 20757 }
        },
        {
          ["do"] = "learn",
          spells = { 17728 }
        },
        {
          ["do"] = "learn",
          spells = { 11735 }
        },
        {
          ["do"] = "learn",
          spells = { 11695 }
        },
        {
          ["do"] = "learn",
          spells = { 11668 }
        },
        {
          ["do"] = "learn",
          spells = { 25309 }
        },
        {
          ["do"] = "info",
          note = { de = "Schmerzenspeitsche bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Lash of Pain is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Fouet de la douleur s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Látigo doloroso se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Açoite da Dor é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Всплеск боли — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "optional",
          spells = { 18540 },
          note = { de = "Die Spieldaten nennen für Ritual der Verdammnis nur Stufe 60, nicht woher. Ein Guide nennt den Klassenlehrer, ein anderer eine Quest; Quest-Datenbanken nennen dafür eine Kette im Gebiet Verwüstete Lande mit Aufgaben in Düsterbruch und Winterspring (zu prüfen). Fürs Leveln nicht nötig.", en = "The game data only give level 60 for Ritual of Doom, not where it comes from. One guide names the class trainer, another a quest; quest databases name a chain in Blasted Lands with tasks in Dire Maul and Winterspring for it (to verify). Not needed for levelling.", fr = "Les données du jeu ne donnent pour Rituel de malédiction que le niveau 60, sans dire d’où il vient. Un guide cite le maître de classe, un autre une quête ; les bases de quêtes citent une chaîne dans Terres foudroyées avec des tâches à Hache-tripes et Berceau-de-l’Hiver (à vérifier). Inutile en montée de niveau.", es = "Los datos del juego solo dan el nivel 60 para Ritual de condena, no de dónde sale. Una guía cita al instructor de clase, otra una misión; las bases de misiones citan una cadena en Las Tierras Devastadas con tareas en La Masacre y Cuna del Invierno (por comprobar). No hace falta para subir.", pt = "Os dados do jogo só dão o nível 60 para Ritual de Fatalidade, não de onde vem. Um guia cita o instrutor de classe, outro uma missão; bancos de missões citam uma cadeia em Barreira do Inferno com tarefas em Gládio Cruel e Hibérnia (a verificar). Não é preciso para subir.", ru = "В данных игры для «Ритуал Рока» указан только 60-й уровень, без источника. Один гайд называет учителя класса, другой — задание; базы заданий называют цепочку в «Выжженные земли» с заданиями в «Забытый Город» и «Зимние Ключи» (требует проверки). Для прокачки не нужно." }
        },
        {
          ["do"] = "learn",
          spells = { 11661 }
        },
        {
          ["do"] = "learn",
          spells = { 25307 }
        },
        {
          ["do"] = "optional",
          spells = { 28610 },
          note = { de = "Fängt eine Weile Schattenschaden ab; nur gegen Gegner, die viel mit Schatten zaubern.", en = "Absorbs Shadow damage for a while; only against enemies that cast a lot of Shadow.", fr = "Absorbe un temps les dégâts d’Ombre ; seulement contre des ennemis qui lancent beaucoup d’Ombre.", es = "Absorbe daño de Sombras un rato; solo contra enemigos que lanzan mucha Sombra.", pt = "Absorve dano de Sombra por um tempo; só contra inimigos que lançam muita Sombra.", ru = "Какое-то время поглощает урон от тьмы; только против врагов, которые много колдуют тьмой." }
        },
        {
          ["do"] = "info",
          note = { de = "Leiden bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer.", en = "Suffering is taught to your demon with a grimoire from the demon trainer, not by the class trainer.", fr = "Souffrance s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe.", es = "Sufrimiento se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase.", pt = "Sofrimento é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe.", ru = "Муки — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса." }
        },
        {
          ["do"] = "info",
          note = { de = "Qual bringst du deinem Dämon mit einem Grimoire bei, das du beim Dämonenlehrer kaufst, nicht beim Klassenlehrer. Jeden neuen Rang sofort kaufen: Die Bedrohung, die der Leerwandler damit erzeugt, wächst nur bis 5 Stufen nach dem Rang.", en = "Torment is taught to your demon with a grimoire from the demon trainer, not by the class trainer. Buy every new rank right away: the threat your Voidwalker builds with it only grows for 5 levels after each rank.", fr = "Tourment s’enseigne à votre démon avec un grimoire acheté au maître des démons, pas au maître de classe. Achetez chaque nouveau rang tout de suite : la menace qu’il génère pour le Marcheur du Vide ne grandit que pendant 5 niveaux après chaque rang.", es = "Tormento se le enseña a tu demonio con un grimorio del instructor de demonios, no del instructor de clase. Compra cada rango nuevo enseguida: la amenaza que genera el abisario solo crece durante 5 niveles después de cada rango.", pt = "Tormento é ensinado ao seu demônio com um grimório do instrutor de demônios, não pelo instrutor de classe. Compre cada grau novo na hora: a ameaça que o Emissário do Caos gera com ele só cresce por 5 níveis depois de cada grau.", ru = "Мучение — этому ваш демон учится по гримуару от учителя демонов, а не у учителя класса. Покупайте каждый новый ранг сразу: угроза, которую создает демон Бездны, растет лишь 5 уровней после каждого ранга." }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest ab 60 (Questlevel 58): Die Kette für dein episches Reittier führt über die Brennende Steppe, Winterspring und Teufelswald bis nach Scholomance und Düsterbruch und verlangt viele teure Zutaten. Am Ende steht ein Ritual für fünf Spieler mit mindestens 25 Seelensplittern. Seit dem 25. November gibt sie auch die Reitfertigkeit für schnelle Reittiere.", en = "Class quest from 60 (quest level 58): the chain for your epic mount leads through Burning Steppes, Winterspring and Felwood to Scholomance and Dire Maul and asks for many costly ingredients. It ends with a ritual for five players and at least 25 Soul Shards. Since 25 November it also grants the riding skill for fast mounts.", fr = "Quête de classe dès 60 (niveau de quête 58) : la chaîne de votre monture épique passe par Steppes ardentes, Berceau-de-l’Hiver et Gangrebois (Felwood) jusqu’à Scholomance et Hache-tripes et demande beaucoup d’ingrédients coûteux. Elle se termine par un rituel à cinq joueurs avec au moins 25 fragments d’âme. Depuis le 25 novembre, elle donne aussi la compétence de monte pour les montures rapides.", es = "Misión de clase desde el 60 (nivel de misión 58): la cadena de tu montura épica pasa por Las Estepas Ardientes, Cuna del Invierno y Frondavil hasta Scholomance y La Masacre y pide muchos ingredientes caros. Termina con un ritual para cinco jugadores y al menos 25 fragmentos de alma. Desde el 25 de noviembre también da la habilidad de equitación para monturas rápidas.", pt = "Missão de classe a partir do 60 (nível de missão 58): a cadeia da sua montaria épica passa por Estepes Ardentes, Hibérnia e Selva Maleva até Scolomântia e Gládio Cruel e pede muitos ingredientes caros. Termina com um ritual para cinco jogadores e pelo menos 25 fragmentos de alma. Desde 25 de novembro também dá a habilidade de montaria para montarias rápidas.", ru = "Классовое задание с 60-го (уровень задания 58): цепочка за эпического скакуна ведет через «Пылающие степи», «Зимние Ключи» и «Оскверненный лес» в «Некроситет» и «Забытый Город» и требует много дорогих ингредиентов. В конце — ритуал на пятерых с не менее чем 25 осколками души. С 25 ноября она также дает навык езды на быстрых скакунах." }
        }
      }
    }
  },
  macros = {
    {
      key = "M01",
      level = 4,
      name = { de = "Fokus-DoT", en = "Focus DoT", fr = "DoT focus", es = "DoT foco", pt = "DoT foco", ru = "Фокус" },
      body = "#showtooltip\n/cast [mod:shift,@focus] {spell:172}; {spell:172}",
      icon = 136118,
      note = { de = "Verderbnis auf dein Ziel, mit gedrückter Umschalttaste auf dein Fokusziel, ohne das Ziel zu wechseln. Praktisch, um zwei Gegner mit Schaden über Zeit zu belegen.", en = "Corruption on your target, on your focus while holding Shift, without changing target. Handy to keep damage over time on two enemies.", fr = "Corruption sur votre cible, sur votre focalisation avec Maj enfoncée, sans changer de cible. Pratique pour garder des dégâts sur la durée sur deux ennemis.", es = "Corrupción sobre tu objetivo y, con Mayús pulsada, sobre tu foco, sin cambiar de objetivo. Útil para mantener daño en el tiempo en dos enemigos.", pt = "Corrupção no seu alvo e, segurando Shift, no seu foco, sem trocar de alvo. Prático para manter dano ao longo do tempo em dois inimigos.", ru = "«Порча» на цель, с зажатой Shift — на фокус, не меняя цели. Удобно, чтобы держать периодический урон на двух врагах." }
    },
    {
      key = "M02",
      level = 1,
      name = { de = "Eröffnen", en = "Opener", fr = "Ouverture", es = "Apertura", pt = "Abertura", ru = "Начало" },
      body = "#showtooltip\n/petattack\n/cast {spell:348}",
      icon = 135817,
      note = { de = "Schickt deinen Dämon los und eröffnet mit Feuerbrand.", en = "Sends your demon in and opens with Immolate.", fr = "Envoie votre démon et ouvre avec Immolation.", es = "Envía a tu demonio y abre con Inmolar.", pt = "Manda seu demônio e abre com Imolação.", ru = "Посылает демона в бой и начинает с «Жертвенный огонь»." }
    },
    {
      key = "M03",
      level = 8,
      name = { de = "Furcht Maus", en = "Fear Mouse", fr = "Peur souris", es = "Miedo ratón", pt = "Medo mouse", ru = "Страх" },
      body = "#showtooltip\n/cast [@mouseover,harm,nodead][] {spell:5782}",
      icon = 136183,
      note = { de = "Furcht auf den Gegner unter dem Mauszeiger, sonst auf dein Ziel: So schickst du den zweiten Gegner weg, ohne das Ziel zu wechseln.", en = "Fear on the enemy under your mouse, otherwise on your target: you send the second enemy away without changing target.", fr = "Peur sur l’ennemi sous le curseur, sinon sur votre cible : vous éloignez le second ennemi sans changer de cible.", es = "Miedo sobre el enemigo bajo el ratón o, si no, sobre tu objetivo: alejas al segundo enemigo sin cambiar de objetivo.", pt = "Medo no inimigo sob o mouse ou, se não houver, no seu alvo: você afasta o segundo inimigo sem trocar de alvo.", ru = "«Страх» на врага под курсором, иначе на цель: второй враг убегает, а цель не меняется." }
    },
    {
      key = "M04",
      level = 8,
      name = { de = "Anziehen", en = "Pull", fr = "Engager", es = "Atraer", pt = "Puxar", ru = "Пулл" },
      body = "#showtooltip\n/petattack\n/cast {spell:980}",
      icon = 136139,
      replaces = "M02",
      note = { de = "Ersetzt das Eröffnungsmakro: Ab 8 schickst du den Dämon los und eröffnest mit Omen der Pein, das das Ziel sofort markiert und dem Dämon die Bedrohung lässt.", en = "Replaces the opener macro: from 8 you send in the demon and open with Bane of Agony, which tags the target at once and leaves the threat to the demon.", fr = "Remplace la macro d’ouverture : dès 8, vous envoyez le démon et ouvrez avec Plaie d'agonie, qui marque la cible aussitôt et laisse la menace au démon.", es = "Sustituye la macro de apertura: desde el 8 envías al demonio y abres con Terror de agonía, que marca al objetivo al instante y deja la amenaza al demonio.", pt = "Substitui a macro de abertura: a partir do 8 você manda o demônio e abre com Ruína da Agonia, que marca o alvo na hora e deixa a ameaça com o demônio.", ru = "Заменяет макрос начала боя: с 8-го вы посылаете демона и начинаете с «Бич агонии», которое сразу закрепляет цель и оставляет угрозу демону." }
    }
  },
  tips = {
    {
      level = 1,
      text = { de = "Verkauf die Startausrüstung und lern sofort Feuerbrand. Halte Dämonenhaut immer aktiv und hol dir den Wichtel aus der ersten Klassenquest.", en = "Sell your starting gear and learn Immolate right away. Keep Demon Skin up at all times and get the Imp from your first class quest.", fr = "Vendez votre équipement de départ et apprenez tout de suite Immolation. Gardez toujours Peau de démon et obtenez le diablotin par la première quête de classe.", es = "Vende el equipo inicial y aprende enseguida Inmolar. Mantén siempre Piel de demonio y consigue el diablillo con la primera misión de clase.", pt = "Venda o equipamento inicial e aprenda logo Imolação. Mantenha sempre Pele de Demônio e pegue o diabrete na primeira missão de classe.", ru = "Продайте стартовые вещи и сразу изучите «Жертвенный огонь». Всегда держите «Шкура демона» и получите беса в первом классовом задании." }
    },
    {
      level = 4,
      text = { de = "Neu sind Verderbnis und Fluch der Schwäche. Beim Dämonenlehrer gibt es jetzt das Grimoire für Blutpakt.", en = "New: Corruption and Curse of Weakness. The demon trainer now sells the grimoire for Blood Pact.", fr = "Nouveaux : Corruption et Malédiction de faiblesse. Le maître des démons vend maintenant le grimoire de Pacte de sang.", es = "Nuevos: Corrupción y Maldición de debilidad. El instructor de demonios vende ahora el grimorio de Pacto de sangre.", pt = "Novos: Corrupção e Maldição da Fraqueza. O instrutor de demônios agora vende o grimório de Pacto de Sangue.", ru = "Новое: «Порча» и «Проклятие слабости». У учителя демонов теперь есть гримуар «Кровавый союз»." }
    },
    {
      level = 5,
      text = { de = "Ab 5 kannst du Geringer Magiezauberstab tragen (Verzauberkunst oder Auktionshaus). Vor jedem Schuss musst du 0,5 Sek. stillstehen.", en = "From 5 you can use Lesser Magic Wand (Enchanting or the auction house). You must stand still for 0.5 sec before each shot.", fr = "Dès 5, vous pouvez utiliser Baguette magique inférieure (Enchantement ou hôtel des ventes). Il faut rester immobile 0,5 s avant chaque tir.", es = "Desde el 5 puedes usar Varita mágica inferior (Encantamiento o casa de subastas). Debes quedarte quieto 0,5 s antes de cada disparo.", pt = "A partir do 5 você pode usar Varinha Mágica Inferior (Encantamento ou casa de leilões). É preciso ficar parado 0,5 s antes de cada disparo.", ru = "С 5-го можно использовать «Малый магический жезл» (наложение чар или аукцион). Перед каждым выстрелом нужно 0,5 сек. стоять на месте." }
    },
    {
      level = 6,
      text = { de = "Aderlass macht aus Leben Mana: Zwischen den Kämpfen erst Aderlass, dann essen. Hab immer genug Essen dabei.", en = "Life Tap turns Health into Mana: between fights use Life Tap first, then eat. Always carry enough food.", fr = "Connexion change la vie en mana : entre les combats, d’abord Connexion, puis mangez. Ayez toujours assez de nourriture.", es = "Transfusión de vida convierte salud en maná: entre combates, primero Transfusión de vida y luego come. Lleva siempre comida suficiente.", pt = "Conversão de Vida transforma vida em mana: entre lutas, primeiro Conversão de Vida, depois coma. Leve sempre comida suficiente.", ru = "«Жизнеотвод» превращает здоровье в ману: между боями сначала «Жизнеотвод», потом еда. Всегда носите достаточно еды." }
    },
    {
      level = 8,
      text = { de = "Zieh Gegner mit Omen der Pein an: Es markiert das Ziel sofort für dich, und weil der Schaden langsam steigt, behält dein Dämon die Bedrohung.", en = "Pull with Bane of Agony: it tags the target for you at once, and because its damage ramps up slowly your demon keeps the threat.", fr = "Engagez avec Plaie d'agonie : il marque aussitôt la cible pour vous, et comme ses dégâts montent lentement, votre démon garde la menace.", es = "Atrae con Terror de agonía: marca al objetivo para ti al instante y, como su daño sube despacio, tu demonio conserva la amenaza.", pt = "Puxe com Ruína da Agonia: ele marca o alvo para você na hora e, como o dano sobe devagar, seu demônio fica com a ameaça.", ru = "Начинайте бой с «Бич агонии»: цель сразу закрепляется за вами, а поскольку урон растет медленно, угроза остается у демона." }
    },
    {
      level = 10,
      text = { de = "Erledige Gegner mit Seelendieb Rang 1, wenn du Seelensplitter brauchst; stirbt der Gegner beim Kanalisieren, gibt es immer einen. Hab stets einen Stein aus Gesundheitsstein herstellen dabei.", en = "Finish enemies with Drain Soul rank 1 when you need Soul Shards; if the enemy dies while you channel, you always get one. Always carry a stone from Create Healthstone.", fr = "Achevez les ennemis avec Siphon d'âme rang 1 quand il vous faut des fragments d’âme ; si l’ennemi meurt pendant la canalisation, vous en obtenez toujours un. Ayez toujours une pierre de Création de Pierre de soins.", es = "Remata a los enemigos con Drenar alma rango 1 cuando necesites fragmentos de alma; si el enemigo muere mientras canalizas, siempre obtienes uno. Lleva siempre una piedra de Crear piedra de salud.", pt = "Finalize inimigos com Drenar Alma grau 1 quando precisar de fragmentos de alma; se o inimigo morrer enquanto você canaliza, sempre ganha um. Leve sempre uma pedra de Criar Pedra de Vida.", ru = "Добивайте врагов «Похищение души» 1-го ранга, когда нужны осколки души; если враг умирает во время поддержания, осколок будет всегда. Всегда носите камень из «Создание камня здоровья»." }
    },
    {
      level = 13,
      text = { de = "Ab 13 gibt es Großer Magiezauberstab aus der Verzauberkunst, deutlich stärker als der kleine Stab.", en = "From 13 Enchanting offers Greater Magic Wand, clearly stronger than the small wand.", fr = "Dès 13, l’Enchantement propose Baguette magique supérieure, nettement plus fort que la petite baguette.", es = "Desde el 13 el Encantamiento ofrece Varita mágica superior, mucho más fuerte que la varita pequeña.", pt = "A partir do 13 o Encantamento oferece Varinha Mágica Maior, bem mais forte que a varinha pequena.", ru = "С 13-го наложение чар дает «Большой магический жезл», заметно сильнее малого жезла." }
    },
    {
      level = 14,
      text = { de = "Faustregel ab jetzt: mehr Leben als Mana, dann Aderlass; mehr Mana als Leben, dann Blutsauger.", en = "Rule of thumb from now on: more Health than Mana, Life Tap; more Mana than Health, Drain Life.", fr = "Règle simple désormais : plus de vie que de mana, Connexion ; plus de mana que de vie, Drain de vie.", es = "Regla práctica desde ahora: más salud que maná, Transfusión de vida; más maná que salud, Drenar vida.", pt = "Regra prática a partir de agora: mais vida que mana, Conversão de Vida; mais mana que vida, Drenar Vida.", ru = "Правило с этого момента: здоровья больше, чем маны, — «Жизнеотвод»; маны больше, чем здоровья, — «Похищение жизни»." }
    },
    {
      level = 18,
      text = { de = "Eine Quest in Blackfathom-Tiefe gibt ab 18 einen starken Zauberstab mit 29 Schaden pro Sekunde.", en = "A quest in Blackfathom Deeps gives a strong wand with 29 damage per second from 18.", fr = "Une quête de Profondeurs de Brassenoire donne dès 18 une bonne baguette à 29 dégâts par seconde.", es = "Una misión en Cavernas de Brazanegra da desde el 18 una buena varita de 29 de daño por segundo.", pt = "Uma missão em Profundezas Negras dá a partir do 18 uma varinha forte com 29 de dano por segundo.", ru = "Задание в «Непроглядная Пучина» с 18-го дает сильный жезл с 29 ед. урона в секунду." }
    },
    {
      level = 20,
      text = { de = "Hol dir den Sayaad (Sukkubus oder Inkubus) und level mit ihm; nimmst du viel Schaden, ruf wieder den Leerwandler. Neu sind Ritual der Beschwörung und Dämonenrüstung.", en = "Get the Sayaad (Succubus or Incubus) and level with it; if you take a lot of damage, summon the Voidwalker again. New: Ritual of Summoning and Demon Armor.", fr = "Obtenez le Sayaad (Succube ou Incube) et montez avec lui ; si vous encaissez trop, rappelez le Marcheur du Vide. Nouveaux : Rituel d'invocation et Armure démoniaque.", es = "Consigue el sayaad (súcubo o íncubo) y sube con él; si recibes mucho daño, vuelve a invocar al abisario. Nuevos: Ritual de invocación y Armadura demoníaca.", pt = "Pegue o sayaad (súcubo ou íncubo) e suba com ele; se levar muito dano, invoque de novo o Emissário do Caos. Novos: Ritual de Evocação e Armadura Demoníaca.", ru = "Получите сайаада (суккуба или инкуба) и качайтесь с ним; если получаете много урона, снова призовите демона Бездны. Новое: «Ритуал призывания» и «Демонический доспех»." }
    },
    {
      level = 20,
      text = { de = "Zwei Gegner: Schaden über Zeit auf den ersten, dann Furcht auf den zweiten und ihn nicht mehr treffen. Flieht er auf andere Gegner zu, beendet Fluch der Tollkühnheit die Furcht.", en = "Two enemies: damage over time on the first, then Fear on the second and do not hit it again. If it flees towards other enemies, Curse of Recklessness ends the fear.", fr = "Deux ennemis : dégâts sur la durée sur le premier, puis Peur sur le second, sans plus le frapper. S’il fuit vers d’autres ennemis, Malédiction de témérité met fin à la peur.", es = "Dos enemigos: daño en el tiempo en el primero, luego Miedo en el segundo sin volver a golpearlo. Si huye hacia otros enemigos, Maldición de Temeridad termina el miedo.", pt = "Dois inimigos: dano ao longo do tempo no primeiro, depois Medo no segundo sem acertá-lo mais. Se ele fugir para outros inimigos, Maldição da Temeridade encerra o medo.", ru = "Два врага: периодический урон на первого, затем «Страх» на второго и больше его не трогайте. Если он бежит к другим врагам, «Проклятие безрассудства» снимает страх." }
    },
    {
      level = 25,
      text = { de = "Lass den Sayaad erst eine Sekunde zuschlagen, bevor du großen Schaden machst, sonst holst du dir die Bedrohung.", en = "Let the Sayaad hit for a second before you deal big damage, or you take the threat.", fr = "Laissez le Sayaad frapper une seconde avant de faire de gros dégâts, sinon vous prenez la menace.", es = "Deja que el sayaad golpee un segundo antes de hacer mucho daño o te quedarás con la amenaza.", pt = "Deixe o sayaad bater por um segundo antes de causar muito dano, senão a ameaça fica com você.", ru = "Дайте сайааду секунду побить, прежде чем наносить большой урон, иначе угроза перейдет на вас." }
    },
    {
      level = 30,
      text = { de = "Ab jetzt spielst du über Blutsauger: Der Dämon tankt, Schaden über Zeit läuft, Blutsauger ist dein Füller.", en = "From now on you play through drains: the demon tanks, damage over time ticks and Drain Life is your filler.", fr = "Désormais, vous jouez avec les drains : le démon tanke, les dégâts sur la durée tournent et Drain de vie sert à combler.", es = "Desde ahora juegas con drenajes: el demonio tanquea, el daño en el tiempo corre y Drenar vida es tu relleno.", pt = "A partir de agora você joga com drenos: o demônio tanqueia, o dano ao longo do tempo corre e Drenar Vida é seu preenchimento.", ru = "Теперь вы играете через вытягивание: демон танкует, периодический урон тикает, а «Похищение жизни» — основное заклинание." }
    },
    {
      level = 36,
      text = { de = "Zauberstein herstellen verstärkt deine Waffe mit Schattenschaden; Öle der Verzauberkunst kannst du zusätzlich nutzen.", en = "Create Spellstone empowers your weapon with Shadow damage; you can use Enchanting oils on top.", fr = "Création de Pierre de sort renforce votre arme en dégâts d’Ombre ; les huiles d’Enchantement s’y ajoutent.", es = "Crear piedra de hechizos refuerza tu arma con daño de Sombras; puedes usar además aceites de Encantamiento.", pt = "Criar Pedra Mágica reforça sua arma com dano de Sombra; dá para usar óleos de Encantamento por cima.", ru = "«Создание камня чар» усиливает оружие уроном от тьмы; масла от наложения чар можно использовать дополнительно." }
    },
    {
      level = 37,
      text = { de = "Lebensentzug lohnt auf Gegnern, die lange leben; auf schwachen Gegnern spar dir das Mana.", en = "Siphon Life pays off on enemies that live long; on weak enemies save the Mana.", fr = "Siphon de vie est rentable sur les ennemis qui durent ; sur les faibles, économisez le mana.", es = "Succionar vida compensa en enemigos que viven mucho; en los débiles ahorra el maná.", pt = "Sifão de Vida compensa em inimigos que vivem muito; nos fracos, poupe a mana.", ru = "«Вытягивание жизни» окупается на долгоживущих врагах; на слабых экономьте ману." }
    },
    {
      level = 40,
      text = { de = "Fluch der Elemente Rang 3 erhöht den Magieschaden, den das Ziel erleidet, um 8 %: zuerst auf zähe Gegner. In Forever gibt es nur einen Fluch und ein Omen von dir pro Ziel, beide zugleich.", en = "Curse of the Elements rank 3 raises the magic damage the target takes by 8%: put it on tough enemies first. In Forever you have one curse and one bane per target, both at once.", fr = "Malédiction des éléments rang 3 augmente de 8 % les dégâts magiques subis par la cible : d’abord sur les ennemis coriaces. Dans Forever, vous avez une malédiction et une plaie par cible, les deux en même temps.", es = "Maldición de los Elementos rango 3 aumenta un 8 % el daño mágico que recibe el objetivo: primero en enemigos duros. En Forever tienes una maldición y un terror por objetivo, ambos a la vez.", pt = "Maldição dos Elementos grau 3 aumenta em 8% o dano mágico que o alvo sofre: primeiro em inimigos resistentes. No Forever você tem uma maldição e uma ruína por alvo, as duas ao mesmo tempo.", ru = "«Проклятие стихий» 3-го ранга увеличивает получаемый целью магический урон на 8%: сначала на живучих врагов. В Forever от вас на цели одно проклятие и один бич одновременно." }
    },
    {
      level = 47,
      text = { de = "Zermürben statt Blutsauger, wenn Leben und Mana hoch sind: mehr Schaden, aber keine Heilung.", en = "Wrack instead of Drain Life when Health and Mana are high: more damage, but no healing.", fr = "Calvaire à la place de Drain de vie quand vie et mana sont hautes : plus de dégâts, mais pas de soins.", es = "Arruinar en lugar de Drenar vida cuando salud y maná están altos: más daño, pero sin sanación.", pt = "Destruição no lugar de Drenar Vida quando vida e mana estão altas: mais dano, mas sem cura.", ru = "«Судороги» вместо «Похищение жизни», когда здоровья и маны много: больше урона, но без лечения." }
    },
    {
      level = 58,
      text = { de = "Farme Die Schwarzschlundfeste und Die Terrasse des Formers, die neuen Dungeons für die Höchststufe, und sammle Teile aus der Liste „Vor dem Schlachtzug“.", en = "Farm Blackmaw Hold and The Shaper's Terrace, the new dungeons for the level cap, and collect pieces from the pre-raid list.", fr = "Farmez Repaire des Noiregueules et La terrasse du Façonneur, les nouveaux donjons du niveau maximum, et réunissez les pièces de la liste d’avant-raid.", es = "Farmea Bastión Faucenegra y El Bancal del Creador, las nuevas mazmorras de nivel máximo, y reúne piezas de la lista previa a la banda.", pt = "Farme Gruta Bocanera e O Terraço do Moldador, as novas masmorras de nível máximo, e junte peças da lista pré-raide.", ru = "Фармите «Крепость Черночревов» и «Терраса Создателя» — новые подземелья для максимального уровня — и собирайте вещи из списка до рейда." }
    },
    {
      level = 60,
      text = { de = "Schlachtzüge öffnen am 9. Dezember. Für den Schlachtzug lohnt der Zermürben-Build aus den Endgame-Notizen, am besten als zweite Talentverteilung.", en = "Raids open on 9 December. For raids the Wrack build from the Endgame notes pays off, ideally as your second spec.", fr = "Les raids ouvrent le 9 décembre. En raid, le build Calvaire des notes Endgame est rentable, idéalement en seconde spécialisation.", es = "Las bandas abren el 9 de diciembre. Para bandas compensa el build de Arruinar de las notas de Endgame, mejor como segunda especialización.", pt = "As raides abrem em 9 de dezembro. Para raides compensa a build de Destruição das notas de Endgame, de preferência como segunda especialização.", ru = "Рейды открываются 9 декабря. Для рейда подходит сборка с «Судороги» из заметок Endgame, лучше как вторая специализация." }
    }
  },
  notes = {
    {
      title = { de = "Was in Forever anders ist", en = "What is different in Forever", fr = "Ce qui change dans Forever", es = "Qué cambia en Forever", pt = "O que muda no Forever", ru = "Что изменилось в Forever" },
      text = { de = "Neu als Hexenmeister: Troll. Aus den alten Flüchen über Zeit wurden Omen (Omen der Pein, Omen der Verdammnis); von dir darf auf jedem Ziel ein Omen und ein Fluch liegen, beide zugleich. Curse of Shadow und Dark Pact gibt es nicht mehr, Fluch der Elemente wirkt auf alle Magieschulen und kommt schon auf 20. Aderlass wächst mit Willenskraft. Seelendieb kann auch ohne Tod einen Seelensplitter geben (seit dem 3. November seltener), Schaden über Zeit kann kritisch treffen, Dämonen wachsen mit deinen Werten. Feuer- und Zauberstein sind Waffenverstärkungen. Spieler beschwörst du nur noch mit Ritual der Beschwörung, Versammlungssteine tun das nicht mehr. Talente gibt es ab Stufe 10.", en = "New as warlocks: Troll. The old curses over time became banes (Bane of Agony, Bane of Doom); each target can carry one bane and one curse from you, both at once. Curse of Shadow and Dark Pact are gone, Curse of the Elements affects all magic schools and arrives at 20. Life Tap scales with Spirit. Drain Soul can give a Soul Shard even without a kill (rarer since 3 November), damage over time can crit, and demons scale with your stats. Firestone and spellstone are weapon enhancements. Players can only be summoned with Ritual of Summoning; meeting stones no longer do it. Talents start at level 10.", fr = "Nouveau en démoniste : Troll. Les anciennes malédictions sur la durée sont devenues des plaies (Plaie d'agonie, Plaie funeste) ; chaque cible peut porter une plaie et une malédiction de votre part, les deux à la fois. Malédiction de l’ombre et Pacte noir ont disparu, Malédiction des éléments touche toutes les écoles de magie et arrive dès 20. Connexion évolue avec l’Esprit. Siphon d'âme peut donner un fragment d’âme même sans mort (plus rarement depuis le 3 novembre), les dégâts sur la durée peuvent être critiques et les démons évoluent avec vos caractéristiques. Pierre de feu et pierre de sort sont des améliorations d’arme. On ne peut invoquer des joueurs qu’avec Rituel d'invocation ; les pierres de rencontre ne le font plus. Les talents commencent au niveau 10.", es = "Nuevo como brujo: Trol. Las antiguas maldiciones en el tiempo son ahora terrores (Terror de agonía, Terror de fatalidad); cada objetivo puede tener un terror y una maldición tuyos a la vez. Maldición de las Sombras y Pacto oscuro ya no existen, Maldición de los Elementos afecta a todas las escuelas de magia y llega en el 20. Transfusión de vida escala con el Espíritu. Drenar alma puede dar un fragmento de alma incluso sin muerte (menos desde el 3 de noviembre), el daño en el tiempo puede ser crítico y los demonios escalan con tus atributos. Piedra de fuego y piedra de hechizo son mejoras de arma. A los jugadores solo se les invoca con Ritual de invocación; las piedras de encuentro ya no lo hacen. Los talentos empiezan en el nivel 10.", pt = "Novo como bruxo: Troll. As antigas maldições ao longo do tempo viraram ruínas (Ruína da Agonia, Ruína do Destino); cada alvo pode ter uma ruína e uma maldição suas ao mesmo tempo. Maldição das Sombras e Pacto Sombrio sumiram, Maldição dos Elementos afeta todas as escolas de magia e chega no 20. Conversão de Vida escala com Espírito. Drenar Alma pode dar um fragmento de alma mesmo sem abate (mais raro desde 3 de novembro), dano ao longo do tempo pode ser crítico e demônios escalam com seus atributos. Pedra de fogo e pedra de feitiço são melhorias de arma. Jogadores só são invocados com Ritual de Evocação; pedras de encontro não fazem mais isso. Os talentos começam no nível 10.", ru = "Новое у чернокнижников: «Тролль». Прежние периодические проклятия стали бичами («Бич агонии», «Бич судьбы»); на каждой цели может быть один ваш бич и одно проклятие одновременно. Проклятия тьмы и Темного пакта больше нет, «Проклятие стихий» действует на все школы магии и появляется уже на 20-м. «Жизнеотвод» растет с духом. «Похищение души» может дать осколок души и без убийства (с 3 ноября реже), периодический урон может быть критическим, демоны растут вместе с вашими характеристиками. Камни огня и чар — усиления оружия. Игроков призывают только «Ритуал призывания»; камни встреч этого больше не делают. Таланты начинаются с 10-го уровня." }
    },
    {
      title = { de = "Dämonen", en = "Demons", fr = "Démons", es = "Demonios", pt = "Demônios", ru = "Демоны" },
      text = { de = "Der Wichtel kommt auf Stufe 1, der Leerwandler auf 10, Sukkubus oder Inkubus auf 20, der Teufelsjäger auf 30, jeweils aus einer Klassenquest. Bis 20 tankt der Leerwandler, danach kämpft der Sayaad mit; bei viel Schaden wechselst du zurück. Ihre Fähigkeiten lernen Dämonen aus Grimoires beim Dämonenlehrer, nicht beim Klassenlehrer; Qual kaufst du in jedem Rang sofort. Dämonen wachsen mit deinen Werten (2 Leben je Punkt Ausdauer), haben einen neuen Befehl zum Bewegen und nehmen von Flächenschaden der Bosse nur die Hälfte.", en = "The Imp comes at level 1, the Voidwalker at 10, Succubus or Incubus at 20 and the Felhunter at 30, each from a class quest. The Voidwalker tanks until 20, then the Sayaad fights with you; switch back when you take a lot of damage. Demons learn their abilities from grimoires sold by the demon trainer, not the class trainer; buy every rank of Torment right away. Demons scale with your stats (2 Health per point of Stamina), have a new command to move, and take only half of bosses’ area damage.", fr = "Le diablotin arrive au niveau 1, le Marcheur du Vide à 10, la Succube ou l’Incube à 20 et le chasseur corrompu à 30, chacun par une quête de classe. Le Marcheur du Vide tanke jusqu’à 20, puis le Sayaad combat avec vous ; revenez en arrière si vous encaissez beaucoup. Les démons apprennent leurs techniques avec des grimoires du maître des démons, pas du maître de classe ; achetez chaque rang de Tourment tout de suite. Les démons évoluent avec vos caractéristiques (2 points de vie par point d’Endurance), ont un nouvel ordre de déplacement et ne subissent que la moitié des dégâts de zone des boss.", es = "El diablillo llega en el nivel 1, el abisario en el 10, el súcubo o el íncubo en el 20 y el manáfago en el 30, cada uno con una misión de clase. El abisario tanquea hasta el 20, después lucha el sayaad; vuelve atrás si recibes mucho daño. Los demonios aprenden sus habilidades con grimorios del instructor de demonios, no del de clase; compra cada rango de Tormento enseguida. Los demonios escalan con tus atributos (2 de salud por punto de Aguante), tienen una orden nueva para moverse y solo reciben la mitad del daño de área de los jefes.", pt = "O diabrete vem no nível 1, o Emissário do Caos no 10, o súcubo ou o íncubo no 20 e o caçador vil no 30, cada um numa missão de classe. O Emissário do Caos tanqueia até o 20, depois o sayaad luta com você; volte se levar muito dano. Demônios aprendem suas habilidades com grimórios do instrutor de demônios, não do instrutor de classe; compre cada grau de Tormento na hora. Demônios escalam com seus atributos (2 de vida por ponto de Vigor), têm um comando novo para se mover e sofrem só metade do dano em área dos chefes.", ru = "Бес появляется на 1-м уровне, демон Бездны на 10-м, суккуб или инкуб на 20-м, охотник Скверны на 30-м — каждый за классовое задание. До 20-го танкует демон Бездны, затем с вами сражается сайаад; при большом уроне переключайтесь обратно. Способности демоны изучают по гримуарам от учителя демонов, а не у учителя класса; каждый ранг «Мучение» покупайте сразу. Демоны растут вместе с вашими характеристиками (2 ед. здоровья за очко выносливости), получили новую команду перемещения и получают лишь половину урона по площади от боссов." }
    },
    {
      title = { de = "Seelensplitter und Steine", en = "Soul Shards and stones", fr = "Fragments d’âme et pierres", es = "Fragmentos de alma y piedras", pt = "Fragmentos de alma e pedras", ru = "Осколки души и камни" },
      text = { de = "Seelensplitter sammelst du mit Seelendieb Rang 1 auf sterbenden Gegnern. Sie gehen in die Seelentasche, die in Forever in den Reagenzienplatz passt. Einen Stein aus Gesundheitsstein herstellen solltest du immer dabeihaben, in der Gruppe für alle; seine Abklingzeit ist von der der Tränke getrennt. Seelenstein herstellen ist die Wiederbelebung im Kampf. Ab 36 verstärkt Zauberstein herstellen deine Waffe mit Schattenschaden.", en = "You collect Soul Shards with Drain Soul rank 1 on dying enemies. They go into the soul pouch, which fits the reagent slot in Forever. Always carry a stone from Create Healthstone, in groups one for everyone; its cooldown is separate from potions. Create Soulstone is your combat resurrection. From 36 Create Spellstone empowers your weapon with Shadow damage.", fr = "Les fragments d’âme se récoltent avec Siphon d'âme rang 1 sur les ennemis mourants. Ils vont dans la bourse d’âmes, qui se place dans l’emplacement de composants dans Forever. Ayez toujours une pierre de Création de Pierre de soins, en groupe une pour chacun ; sa recharge est séparée de celle des potions. Création de pierre d'âme est votre résurrection en combat. Dès 36, Création de Pierre de sort renforce votre arme en dégâts d’Ombre.", es = "Los fragmentos de alma se recogen con Drenar alma rango 1 en enemigos moribundos. Van a la bolsa de almas, que en Forever cabe en la ranura de componentes. Lleva siempre una piedra de Crear piedra de salud, en grupo una para cada uno; su reutilización es aparte de la de las pociones. Crear piedra de alma es tu resurrección en combate. Desde el 36, Crear piedra de hechizos refuerza tu arma con daño de Sombras.", pt = "Fragmentos de alma se coletam com Drenar Alma grau 1 em inimigos morrendo. Eles vão para a bolsa de almas, que no Forever cabe no espaço de reagentes. Leve sempre uma pedra de Criar Pedra de Vida, em grupo uma para cada um; a recarga dela é separada da das poções. Criar Pedra da Alma é sua ressurreição em combate. A partir do 36, Criar Pedra Mágica reforça sua arma com dano de Sombra.", ru = "Осколки души собирайте «Похищение души» 1-го ранга на умирающих врагах. Они кладутся в сумку душ, которая в Forever помещается в ячейку для реагентов. Всегда носите камень из «Создание камня здоровья», в группе — по одному на каждого; его восстановление не связано с зельями. «Создание камня души» — ваше воскрешение в бою. С 36-го «Создание камня чар» усиливает оружие уроном от тьмы." }
    },
    {
      title = { de = "Talentpfad und Alternativen", en = "Talent path and alternatives", fr = "Voie de talents et variantes", es = "Ruta de talentos y alternativas", pt = "Rota de talentos e alternativas", ru = "Путь талантов и варианты" },
      text = { de = "Der Pfad endet bei 41/7/3: Gebrechen für Schaden über Zeit und Blutsauger, Unheilige Macht und Dämonische Energien für den Dämon, Verbesserter Schattenblitz zum Schluss. Wer früher Zermürben will, setzt auf 40 die Talente zurück und nimmt gleich 31 Punkte Gebrechen. Auf PvP-Servern lohnen Grimmige Reichweite, Fluch der Erschöpfung und Dämonische Umarmung. Ein anderer Guide lässt Zermürben weg und nimmt Teufelskonzentration früh. Talente setzt du beim Klassenlehrer einer Hauptstadt zurück; ab 40 gibt es eine zweite Talentverteilung.", en = "The path ends at 41/7/3: Affliction for damage over time and drains, Unholy Power and Demonic Energies for the demon, Improved Shadow Bolt at the end. If you want Wrack earlier, reset your talents at 40 and take 31 Affliction points straight away. On PvP servers Grim Reach, Curse of Exhaustion and Demonic Embrace pay off. Another guide skips Wrack and takes Fel Concentration early. You reset talents at a class trainer in a capital; from 40 a second talent spec is available.", fr = "La voie s’arrête à 41/7/3 : Affliction pour les dégâts sur la durée et les drains, Puissance impie et Énergie démoniaque pour le démon, Trait de l'ombre amélioré pour finir. Pour avoir Calvaire plus tôt, réinitialisez vos talents à 40 et prenez directement 31 points en Affliction. Sur serveur JcJ, Allonge sinistre, Malédiction de fatigue et Baiser démoniaque sont rentables. Un autre guide se passe de Calvaire et prend Concentration corrompue tôt. Les talents se réinitialisent chez un maître de classe d’une capitale ; dès 40, une seconde spécialisation est disponible.", es = "La ruta termina en 41/7/3: Aflicción para daño en el tiempo y drenajes, Poder profano y Energías demoníacas para el demonio, Descarga de Sombras mejorada al final. Si quieres Arruinar antes, reinicia los talentos en el 40 y toma directamente 31 puntos en Aflicción. En reinos JcJ compensan Alcance macabro, Maldición de agotamiento y Abrazo demoníaco. Otra guía prescinde de Arruinar y toma Concentración vil pronto. Los talentos se reinician con un instructor de clase de una capital; desde el 40 hay una segunda especialización.", pt = "A rota termina em 41/7/3: Suplício para dano ao longo do tempo e drenos, Poder Profano e Energias Demoníacas para o demônio, Seta Sombria Aprimorada no fim. Se quiser Destruição antes, redefina os talentos no 40 e pegue logo 31 pontos em Suplício. Em reinos JxJ compensam Borda Sinistra, Maldição da Exaustão e Abraço Demoníaco. Outro guia deixa Destruição de fora e pega Concentração Vil cedo. Talentos se redefinem com um instrutor de classe numa capital; a partir do 40 há uma segunda especialização.", ru = "Путь заканчивается на 41/7/3: колдовство ради периодического урона и вытягивания, «Нечестивая сила» и «Демоническая энергия» для демона, «Улучшенная стрела Тьмы» в конце. Кому «Судороги» нужен раньше, сбрасывает таланты на 40-м и сразу берет 31 очко в колдовстве. На PvP-серверах полезны «Предел мрака», «Проклятие изнеможения» и «Демоническое облачение». Другой гайд обходится без «Судороги» и рано берет «Сосредоточение Скверны». Таланты сбрасываются у учителя класса в столице; с 40-го доступна вторая специализация." }
    },
    {
      title = { de = "Volk: Mensch", en = "Race: Human", fr = "Race : Humain", es = "Raza: Humano", pt = "Raça: Humano", ru = "Раса: Человек" },
      text = { de = "Gnadenlos gibt +1 % kritische Chance für alle Zauber, Unbeugsamkeit +10 % Willenskraft und damit etwas mehr Mana aus Aderlass; Überlebenswille löst Betäubungen. Ein Guide nennt Menschen das stärkste Volk für Hexenmeister.", en = "Ruthless gives +1% critical chance for all spells, The Human Spirit +10% Spirit and so a little more Mana from Life Tap; Will to Survive breaks stuns. One guide calls humans the strongest warlock race.", fr = "Impitoyabilité donne +1 % de chances de critique à tous les sorts, L'esprit humain +10 % d’Esprit et donc un peu plus de mana avec Connexion ; Volonté de survie rompt les étourdissements. Un guide qualifie les humains de race de démoniste la plus forte.", es = "Crueldad da +1 % de prob. de crítico a todos los hechizos, El espíritu humano +10 % de Espíritu y así algo más de maná con Transfusión de vida; Voluntad de supervivencia rompe aturdimientos. Una guía llama a los humanos la raza más fuerte para brujos.", pt = "Impiedoso dá +1% de chance de crítico a todos os feitiços, O Espírito Humano +10% de Espírito e assim um pouco mais de mana com Conversão de Vida; Desejo de Sobreviver quebra atordoamentos. Um guia chama os humanos de a raça mais forte para bruxos.", ru = "«Беспощадность» дает +1% к шансу крита всех заклинаний, «Человеческий дух» +10% к духу и потому чуть больше маны от «Жизнеотвод»; «Воля к жизни» снимает оглушение. Один гайд называет людей сильнейшей расой для чернокнижника." }
    },
    {
      title = { de = "Volk: Gnom", en = "Race: Gnome", fr = "Race : Gnome", es = "Raza: Gnomo", pt = "Raça: Gnomo", ru = "Раса: Гном" },
      text = { de = "Wacher Geist gibt +5 % Mana. Heureka! macht 8 Sek. lang (2 Min. Abklingzeit) Schadenszauber ohne Wirkung über Zeit 10 % billiger und 10 % stärker: Nutz es für Schattenblitz, nicht für Schaden über Zeit. Für Gebrechen sehen die Guides Gnome am schwächsten.", en = "Expansive Mind gives +5% Mana. Eureka! makes damage spells without an effect over time 10% cheaper and 10% stronger for 8 sec (2 min cooldown): use it for Shadow Bolt, not for damage over time. The guides rate gnomes weakest for Affliction.", fr = "Pensée expansive donne +5 % de mana. Eurêka ! rend pendant 8 s (recharge de 2 min) les sorts de dégâts sans effet sur la durée 10 % moins chers et 10 % plus forts : utilisez-le pour Trait de l'ombre, pas pour les dégâts sur la durée. Les guides jugent les gnomes les plus faibles en Affliction.", es = "Mente expansiva da +5 % de maná. ¡Eureka! hace durante 8 s (2 min de reutilización) los hechizos de daño sin efecto en el tiempo un 10 % más baratos y un 10 % más fuertes: úsalo para Descarga de las Sombras, no para el daño en el tiempo. Las guías ven a los gnomos como los más flojos en Aflicción.", pt = "Mente Expansiva dá +5% de mana. Eureca! deixa por 8 s (recarga de 2 min) os feitiços de dano sem efeito ao longo do tempo 10% mais baratos e 10% mais fortes: use para Seta Sombria, não para dano ao longo do tempo. Os guias veem os gnomos como os mais fracos em Suplício.", ru = "«Пытливый ум» дает +5% маны. «Эврика!» на 8 сек. (восстановление 2 мин.) делает заклинания урона без периодического эффекта на 10% дешевле и на 10% сильнее: используйте для «Стрела Тьмы», а не для периодического урона. Гайды считают гномов самыми слабыми в колдовстве." }
    },
    {
      title = { de = "Volk: Orc", en = "Race: Orc", fr = "Race : Orc", es = "Raza: Orco", pt = "Raça: Orc", ru = "Раса: Орк" },
      text = { de = "Kochendes Blut stärkt 15 Sek. lang deine Zauber (2 Min. Abklingzeit): zum Eröffnen zünden. Befehlsgewalt gibt deinen Dämonen +5 % Schaden, Fluch brechen entfernt Flüche und Omen von dir.", en = "Blood Fury boosts your spells for 15 sec (2 min cooldown): use it on the opener. Command gives your demons +5% damage, Shatter Curse removes curses and banes from you.", fr = "Fureur sanguinaire renforce vos sorts pendant 15 s (recharge de 2 min) : déclenchez-le à l’ouverture. Ordre donne +5 % de dégâts à vos démons, Bris de malédictions retire de vous malédictions et plaies.", es = "Furia sangrienta potencia tus hechizos 15 s (2 min de reutilización): úsalo al abrir. Ordenar da +5 % de daño a tus demonios, Trizar maldición te quita maldiciones y terrores.", pt = "Fúria Sangrenta fortalece seus feitiços por 15 s (recarga de 2 min): use na abertura. Comando dá +5% de dano aos seus demônios, Estilhaçar Maldição remove maldições e ruínas de você.", ru = "«Кровавое неистовство» на 15 сек. усиливает заклинания (восстановление 2 мин.): применяйте в начале боя. «Властность» дает демонам +5% к урону, «Разбивание проклятий» снимает с вас проклятия и бичи." }
    },
    {
      title = { de = "Volk: Troll", en = "Race: Troll", fr = "Race : Troll", es = "Raza: Trol", pt = "Raça: Troll", ru = "Раса: Тролль" },
      text = { de = "Neu als Hexenmeister in Forever, mit eigener Startquest. Berserker gibt 15 Sek. lang +10 % Zauber- und Angriffstempo (3 Min.), wirkt aber nicht auf Schaden über Zeit und Kanäle. Rasche Regeneration heilt kanalisiert 50 % Leben in 6 Sek.: erst Aderlass bis das Mana voll ist, dann kanalisieren. Wildtierschlächter gibt +5 % Schaden gegen Wildtiere.", en = "New as warlocks in Forever, with a starting quest of their own. Berserking gives +10% casting and attack speed for 15 sec (3 min) but does not affect damage over time or channels. Rapid Regeneration channels 50% Health back in 6 sec: Life Tap to full Mana first, then channel. Beast Slaying gives +5% damage against beasts.", fr = "Nouveaux démonistes dans Forever, avec leur propre quête de départ. Berserker donne +10 % de vitesse d’incantation et d’attaque pendant 15 s (3 min), mais n’agit ni sur les dégâts sur la durée ni sur les canalisations. Régénération rapide rend en canalisation 50 % de la vie en 6 s : d’abord Connexion jusqu’au mana plein, puis canalisez. Tueur de bêtes donne +5 % de dégâts contre les bêtes.", es = "Nuevos como brujos en Forever, con su propia misión inicial. Iracundia da +10 % de velocidad de lanzamiento y ataque durante 15 s (3 min), pero no afecta al daño en el tiempo ni a las canalizaciones. Regeneración rápida canaliza un 50 % de salud en 6 s: primero Transfusión de vida hasta llenar el maná y luego canaliza. Matanza de bestias da +5 % de daño contra bestias.", pt = "Novos como bruxos no Forever, com missão inicial própria. Berserk dá +10% de velocidade de lançamento e ataque por 15 s (3 min), mas não afeta dano ao longo do tempo nem canalizações. Regeneração Rápida canaliza 50% da vida em 6 s: primeiro Conversão de Vida até a mana encher, depois canalize. Matança de Feras dá +5% de dano contra feras.", ru = "Впервые чернокнижники в Forever, со своим стартовым заданием. «Боевое исступление» на 15 сек. дает +10% к скорости заклинаний и атаки (3 мин.), но не действует на периодический урон и поддерживаемые заклинания. «Быстрая регенерация» за 6 сек. поддержания восполняет 50% здоровья: сначала «Жизнеотвод» до полной маны, потом поддерживайте. «Убийство животных» дает +5% к урону по зверям." }
    },
    {
      title = { de = "Volk: Untoter", en = "Race: Undead", fr = "Race : Mort-vivant", es = "Raza: No-muerto", pt = "Raça: Morto-vivo", ru = "Раса: Нежить" },
      text = { de = "Wille der Verlassenen bricht Furcht, Bezauberung und Schlaf. Kannibalismus an Leichen gibt jetzt auch Mana zurück. Berührung des Grabes entzieht Gegnern nebenbei Leben.", en = "Will of the Forsaken breaks fear, charm and sleep. Cannibalize on corpses now restores Mana as well. Touch of the Grave drains Health from enemies on the side.", fr = "Volonté des Réprouvés rompt peur, charme et sommeil. Cannibalisme sur les cadavres rend désormais aussi du mana. Toucher du tombeau draine de la vie aux ennemis au passage.", es = "Voluntad de los Renegados rompe miedo, encantamiento y sueño. Canibalizar en cadáveres ahora también devuelve maná. Toque de la tumba drena salud a los enemigos de paso.", pt = "Determinação dos Renegados quebra medo, encanto e sono. Canibalizar em cadáveres agora também devolve mana. Toque do Túmulo drena vida dos inimigos de quebra.", ru = "«Воля Отрекшихся» снимает страх, подчинение и сон. «Каннибализм» на трупах теперь восполняет и ману. «Могильное касание» попутно вытягивает здоровье врагов." }
    },
    {
      title = { de = "Endgame: Schlachtzüge in Forever", en = "Endgame: raids in Forever", fr = "Endgame : raids dans Forever", es = "Endgame: bandas en Forever", pt = "Endgame: raides no Forever", ru = "Endgame: рейды в Forever" },
      text = { de = "Ab 9. Dezember öffnen drei Schlachtzüge der Stufe 60, alle mit wöchentlicher Sperre: „Barrow Deeps“ (10 Spieler, 8 Bosse) im Hyjal, „Hyjal Summit“ (20 Spieler, 13 Bosse) und Onyxias Hort (40 Spieler). Für Onyxia brauchst du das Amulett aus einer langen Questreihe und Feuerwiderstand.", en = "From 9 December three level 60 raids open, all with a weekly lockout: “Barrow Deeps” (10 players, 8 bosses) inside Mount Hyjal, “Hyjal Summit” (20 players, 13 bosses) and Onyxia's Lair (40 players). Onyxia needs the amulet from a long quest chain and Fire resistance.", fr = "Dès le 9 décembre, trois raids de niveau 60 ouvrent, tous avec un verrouillage hebdomadaire : « Barrow Deeps » (10 joueurs, 8 boss) dans le Mont Hyjal, « Hyjal Summit » (20 joueurs, 13 boss) et Repaire d'Onyxia (40 joueurs). Pour Onyxia, il faut l’amulette d’une longue chaîne de quêtes et de la résistance au Feu.", es = "Desde el 9 de diciembre abren tres bandas de nivel 60, todas con bloqueo semanal: «Barrow Deeps» (10 jugadores, 8 jefes) en el Monte Hyjal, «Hyjal Summit» (20 jugadores, 13 jefes) y Guarida de Onyxia (40 jugadores). Para Onyxia necesitas el amuleto de una larga cadena de misiones y resistencia al Fuego.", pt = "A partir de 9 de dezembro abrem três raides de nível 60, todas com bloqueio semanal: “Barrow Deeps” (10 jogadores, 8 chefes) no Monte Hyjal, “Hyjal Summit” (20 jogadores, 13 chefes) e Covil de Onyxia (40 jogadores). Para Onyxia você precisa do amuleto de uma longa cadeia de missões e de resistência a Fogo.", ru = "С 9 декабря открываются три рейда 60-го уровня, все с еженедельным сохранением: «Barrow Deeps» (10 игроков, 8 боссов) в «Гора Хиджал», «Hyjal Summit» (20 игроков, 13 боссов) и «Логово Ониксии» (40 игроков). Для Ониксии нужен амулет из длинной цепочки заданий и сопротивление огню." }
    },
    {
      title = { de = "Endgame: Aufgabe des Hexenmeisters", en = "Endgame: the warlock’s job", fr = "Endgame : rôle du démoniste", es = "Endgame: tarea del brujo", pt = "Endgame: papel do bruxo", ru = "Endgame: задача чернокнижника" },
      text = { de = "Du machst Fernkampfschaden und bringst dazu: den Fluch, den der Schlachtzug dir zuteilt (Fluch der Elemente wirkt auf alle Magieschulen), Steine aus Gesundheitsstein herstellen für alle, die Wiederbelebung im Kampf über Seelenstein herstellen und Ritual der Beschwörung. Gegen Bosse brauchst du 17 % Trefferchance; Unterdrückung deckt davon 5 %.", en = "You deal ranged damage and bring: the curse your raid assigns you (Curse of the Elements affects all magic schools), stones from Create Healthstone for everyone, combat resurrection through Create Soulstone, and Ritual of Summoning. Against bosses you need 17% hit; Suppression covers 5% of it.", fr = "Vous faites des dégâts à distance et apportez : la malédiction que le raid vous attribue (Malédiction des éléments touche toutes les écoles de magie), des pierres de Création de Pierre de soins pour tous, la résurrection en combat par Création de pierre d'âme et Rituel d'invocation. Contre les boss, il faut 17 % de toucher ; Suppression en couvre 5 %.", es = "Haces daño a distancia y aportas: la maldición que te asigne la banda (Maldición de los Elementos afecta a todas las escuelas de magia), piedras de Crear piedra de salud para todos, la resurrección en combate con Crear piedra de alma y Ritual de invocación. Contra jefes necesitas un 17 % de golpe; Supresión cubre un 5 %.", pt = "Você causa dano à distância e traz: a maldição que a raide atribuir a você (Maldição dos Elementos afeta todas as escolas de magia), pedras de Criar Pedra de Vida para todos, a ressurreição em combate com Criar Pedra da Alma e Ritual de Evocação. Contra chefes você precisa de 17% de acerto; Supressão cobre 5% disso.", ru = "Вы наносите урон издалека и приносите: проклятие, которое назначил рейд («Проклятие стихий» действует на все школы магии), камни из «Создание камня здоровья» для всех, воскрешение в бою через «Создание камня души» и «Ритуал призывания». Против боссов нужно 17% меткости; «Подавление» покрывает из них 5%." }
    },
    {
      title = { de = "Endgame: Talente für Schlachtzüge (35/11/5)", en = "Endgame: raid talents (35/11/5)", fr = "Endgame : talents de raid (35/11/5)", es = "Endgame: talentos para bandas (35/11/5)", pt = "Endgame: talentos para raides (35/11/5)", ru = "Endgame: таланты для рейда (35/11/5)" },
      text = { de = "Gebrechen 35: Unterdrückung 5, Verbesserte Verderbnis 5, Verbesserter Aderlass 2, Verbessertes Omen der Pein 2, Fluch verstärken 1, Pandemie 3, Böswilligkeit 5, Einbruch der Nacht 2, Lebensentzug 1, Seelenentzug 3, Schattenbeherrschung 5, Zermürben 1. Dämonologie 11: Dämonische Umarmung 5, Dämonische Ägide 2, Teuflische Vitalität 3, Dämonische Opferung 1. Zerstörung 5: Verbesserter Schattenblitz 5. Den Wichtel opferst du mit Dämonische Opferung.", en = "Affliction 35: Suppression 5, Improved Corruption 5, Improved Life Tap 2, Improved Bane of Agony 2, Amplify Curse 1, Pandemic 3, Malevolence 5, Nightfall 2, Siphon Life 1, Soul Siphon 3, Shadow Mastery 5, Wrack 1. Demonology 11: Demonic Embrace 5, Demonic Aegis 2, Fel Vitality 3, Demonic Sacrifice 1. Destruction 5: Improved Shadow Bolt 5. You sacrifice the Imp with Demonic Sacrifice.", fr = "Affliction 35 : Suppression 5, Corruption améliorée 5, Connexion améliorée 2, Plaie d’agonie améliorée 2, Malédiction amplifiée 1, Pandémie 3, Malveillance 5, Crépuscule 2, Siphon de vie 1, Siphon d’âme 3, Maîtrise de l'ombre 5, Calvaire 1. Démonologie 11 : Baiser démoniaque 5, Égide démoniaque 2, Vitalité gangrenée 3, Sacrifice démoniaque 1. Destruction 5 : Trait de l'ombre amélioré 5. Vous sacrifiez le diablotin avec Sacrifice démoniaque.", es = "Aflicción 35: Supresión 5, Corrupción mejorado 5, Transfusión de  vida mejorada 2, Terror de agonía mejorado 2, Amplificar maldición 1, Pandemia 3, Malevolencia 5, Ocaso 2, Succionar vida 1, Succión de alma 3, Maestría de las Sombras 5, Arruinar 1. Demonología 11: Abrazo demoníaco 5, Égida demoníaca 2, Vitalidad vil 3, Sacrificio demoníaco 1. Destrucción 5: Descarga de Sombras mejorada 5. Sacrificas al diablillo con Sacrificio demoníaco.", pt = "Suplício 35: Supressão 5, Corrupção Aprimorada 5, Conversão de Vida Aprimorada 2, Ruína da Agonia Aprimorada 2, Amplificar Maldição 1, Pandemia 3, Malevolência 5, Martelo do Ocaso 2, Sifão de Vida 1, Sifão da Alma 3, Maestria em Sombras 5, Destruição 1. Demonologia 11: Abraço Demoníaco 5, Égide Demoníaca 2, Vitalidade Vil 3, Sacrifício Demoníaco 1. Destruição 5: Seta Sombria Aprimorada 5. Você sacrifica o diabrete com Sacrifício Demoníaco.", ru = "Колдовство 35: «Подавление» 5, «Улучшенная порча» 5, «Улучшенный жизнеотвод» 2, «Улучшенный бич агонии» 2, «Усиление проклятия» 1, «Пандемия» 3, «Злоба» 5, «Сумерки» 2, «Вытягивание жизни» 1, «Вытягивание души» 3, «Власть над Тенями» 5, «Судороги» 1. Демонология 11: «Демоническое облачение» 5, «Демоническая эгида» 2, «Энергия Скверны» 3, «Демоническое жертвоприношение» 1. Разрушение 5: «Улучшенная стрела Тьмы» 5. Беса вы приносите в жертву «Демоническое жертвоприношение»." }
    },
    {
      title = { de = "Endgame: andere Verteilungen", en = "Endgame: other specs", fr = "Endgame : autres répartitions", es = "Endgame: otras especializaciones", pt = "Endgame: outras distribuições", ru = "Endgame: другие распределения" },
      text = { de = "30/0/21 mit Schattenbeherrschung und Verderben: Schattenblitz als Füller, der Sayaad bleibt draußen; weniger Schaden, aber für Dungeons empfohlen. Zerstörung mit Sayaad (14/4/33) und Dämonologie für Feuer und Schatten (2/31/18) sind weitere Wege. Für Dämonologie und Zerstörung mindestens 2 Seelensplitter vor dem Zug bereithalten.", en = "30/0/21 with Shadow Mastery and Ruin: Shadow Bolt as filler, the Sayaad stays out; less damage, but recommended for dungeons. Destruction with the Sayaad (14/4/33) and Demonology for Fire and Shadow (2/31/18) are other options. For Demonology and Destruction keep at least 2 Soul Shards ready before the pull.", fr = "30/0/21 avec Maîtrise de l'ombre et Ruine : Trait de l'ombre pour combler, le Sayaad reste invoqué ; moins de dégâts, mais conseillé en donjon. Destruction avec Sayaad (14/4/33) et Démonologie Feu et Ombre (2/31/18) sont d’autres voies. En Démonologie et Destruction, gardez au moins 2 fragments d’âme avant l’engagement.", es = "30/0/21 con Maestría de las Sombras y Ruina: Descarga de las Sombras como relleno, el sayaad se queda fuera; menos daño, pero recomendado para mazmorras. Destrucción con sayaad (14/4/33) y Demonología de Fuego y Sombras (2/31/18) son otras opciones. En Demonología y Destrucción ten al menos 2 fragmentos de alma antes del pull.", pt = "30/0/21 com Maestria em Sombras e Ruína: Seta Sombria como preenchimento, o sayaad fica invocado; menos dano, mas recomendado para masmorras. Destruição com sayaad (14/4/33) e Demonologia de Fogo e Sombra (2/31/18) são outras opções. Em Demonologia e Destruição, tenha pelo menos 2 fragmentos de alma antes do pull.", ru = "30/0/21 с «Власть над Тенями» и «Разгром»: «Стрела Тьмы» как заполнитель, сайаад остается призванным; урона меньше, но для подземелий рекомендуется. Разрушение с сайаадом (14/4/33) и демонология огня и тьмы (2/31/18) — другие варианты. Для демонологии и разрушения держите перед боем не меньше 2 осколков души." }
    },
    {
      title = { de = "Endgame: Vorbereitung", en = "Endgame: preparation", fr = "Endgame : préparation", es = "Endgame: preparación", pt = "Endgame: preparação", ru = "Endgame: подготовка" },
      text = { de = "Vor dem Schlachtzug: Großes Arkanelixier und Elixier der Schattenmacht, Essen mit Zauberschaden und ein großer Zauberstein (Erheblicher Zauberstein); in Dungeons mit viel Flächenschaden hilft Begrenzter Unverwundbarkeitstrank. Farme Die Schwarzschlundfeste und Die Terrasse des Formers und starte früh die Questreihe für Onyxias Hort. Dein Reittier kommt auf 40, das epische auf 60 aus Klassenquests.", en = "Before raids: Greater Arcane Elixir and Elixir of Shadow Power, food with Spell Damage and a major spellstone (Major Spellstone); in dungeons with heavy area damage Limited Invulnerability Potion helps. Farm Blackmaw Hold and The Shaper's Terrace and start the Onyxia's Lair quest chain early. Your mount comes at 40 and the epic one at 60, both from class quests.", fr = "Avant les raids : Elixir des arcanes supérieur et Elixir de Puissance de l'ombre, de la nourriture aux dégâts des sorts et une pierre de sort majeure (Pierre de sort majeure) ; dans les donjons à gros dégâts de zone, Potion d'invulnérabilité limitée aide. Farmez Repaire des Noiregueules et La terrasse du Façonneur et lancez tôt la chaîne de Repaire d'Onyxia. Votre monture arrive à 40 et l’épique à 60, toutes deux par des quêtes de classe.", es = "Antes de las bandas: Elixir superior arcano y Elixir de poder de las Sombras, comida con daño con hechizos y una piedra de hechizo superior (Piedra de hechizo sublime); en mazmorras con mucho daño de área ayuda Poción de invulnerabilidad limitada. Farmea Bastión Faucenegra y El Bancal del Creador y empieza pronto la cadena de Guarida de Onyxia. Tu montura llega en el 40 y la épica en el 60, ambas con misiones de clase.", pt = "Antes das raides: Elixir Arcano Maior e Elixir de Poder Sombrio, comida com dano mágico e uma pedra de feitiço superior (Pedra Mágica Elevada); em masmorras com muito dano em área ajuda Poção de Invulnerabilidade Limitada. Farme Gruta Bocanera e O Terraço do Moldador e comece cedo a cadeia de Covil de Onyxia. Sua montaria vem no 40 e a épica no 60, ambas de missões de classe.", ru = "Перед рейдом: «Сильный чародейский эликсир» и «Эликсир силы тьмы», еда с уроном от заклинаний и большой камень чар («Крупный камень чар»); в подземельях с сильным уроном по площади помогает «Слабое зелье неуязвимости». Фармите «Крепость Черночревов» и «Терраса Создателя» и пораньше начните цепочку для «Логово Ониксии». Скакун появляется на 40-м, эпический на 60-м — оба за классовые задания." }
    }
  },
  playstyle = {
    about = { de = "Dieser Guide levelt dich als Gebrechen-Hexenmeister: Schaden über Zeit mit Omen der Pein, Verderbnis und Feuerbrand, dazu ein Dämon, der für dich tankt, und bis 30 der Zauberstab als Füller. Ab 30 spielst du über Blutsauger: Blutsauger hält dich am Leben, Aderlass macht aus Leben wieder Mana, so brauchst du kaum Pausen. Ab 37 kommt Lebensentzug dazu, ab 47 Zermürben, das deine Schadenszauber über Zeit während des Kanalisierens doppelt so schnell ticken lässt. Bis 20 tankt der Leerwandler, danach kämpft der Sayaad mit (Sukkubus oder Inkubus). Einen zweiten Gegner hältst du mit Furcht fern. Seelensplitter sammelst du mit Seelendieb Rang 1. Auf 60 opferst du im Schlachtzug den Wichtel mit Dämonische Opferung und füllst mit Zermürben.", en = "This guide levels you as an Affliction warlock: damage over time with Bane of Agony, Corruption and Immolate, a demon that tanks for you, and the wand as filler until 30. From 30 you play through drains: Drain Life keeps you alive and Life Tap turns Health back into Mana, so you hardly need breaks. Siphon Life joins at 37, and at 47 Wrack, which makes your damage over time tick twice as fast while you channel it. The Voidwalker tanks until 20, then the Sayaad fights at your side (Succubus or Incubus). You keep a second enemy away with Fear. You collect Soul Shards with Drain Soul rank 1. At 60 in raids you sacrifice the Imp with Demonic Sacrifice and fill with Wrack.", fr = "Ce guide vous fait monter en démoniste Affliction : dégâts sur la durée avec Plaie d'agonie, Corruption et Immolation, un démon qui tanke pour vous, et la baguette pour combler jusqu’à 30. Dès 30, vous jouez avec les drains : Drain de vie vous garde en vie et Connexion retransforme la vie en mana, si bien que vous n’avez presque pas de pauses. Siphon de vie arrive à 37, puis Calvaire à 47, qui fait battre vos dégâts sur la durée deux fois plus vite pendant que vous le canalisez. Le Marcheur du Vide tanke jusqu’à 20, ensuite le Sayaad combat avec vous (Succube ou Incube). Un second ennemi, vous le tenez à distance avec Peur. Les fragments d’âme se récoltent avec Siphon d'âme rang 1. Au niveau 60, en raid, vous sacrifiez le diablotin avec Sacrifice démoniaque et comblez avec Calvaire.", es = "Esta guía te sube como brujo de Aflicción: daño en el tiempo con Terror de agonía, Corrupción e Inmolar, un demonio que tanquea por ti y la varita como relleno hasta el 30. Desde el 30 juegas con drenajes: Drenar vida te mantiene con vida y Transfusión de vida convierte la salud de nuevo en maná, así que apenas necesitas pausas. Succionar vida llega en el 37 y en el 47 Arruinar, que hace que tu daño en el tiempo pulse el doble de rápido mientras lo canalizas. El abisario tanquea hasta el 20, después lucha contigo el sayaad (súcubo o íncubo). A un segundo enemigo lo mantienes lejos con Miedo. Los fragmentos de alma se recogen con Drenar alma rango 1. En el 60, en banda, sacrificas al diablillo con Sacrificio demoníaco y rellenas con Arruinar.", pt = "Este guia leva você ao 60 como bruxo de Suplício: dano ao longo do tempo com Ruína da Agonia, Corrupção e Imolação, um demônio que tanqueia por você e a varinha como preenchimento até o 30. A partir do 30 você joga com drenos: Drenar Vida mantém você vivo e Conversão de Vida transforma vida de volta em mana, então você quase não precisa de pausas. Sifão de Vida entra no 37 e no 47 Destruição, que faz seu dano ao longo do tempo pulsar duas vezes mais rápido enquanto você o canaliza. O Emissário do Caos tanqueia até o 20, depois o sayaad luta com você (súcubo ou íncubo). Um segundo inimigo você afasta com Medo. Fragmentos de alma se coletam com Drenar Alma grau 1. No 60, em raides, você sacrifica o diabrete com Sacrifício Demoníaco e preenche com Destruição.", ru = "Этот гайд ведет вас до 60-го чернокнижником школы колдовства: периодический урон с «Бич агонии», «Порча» и «Жертвенный огонь», демон, который танкует за вас, и до 30-го жезл как заполнитель. С 30-го вы играете через вытягивание: «Похищение жизни» держит вас в живых, а «Жизнеотвод» превращает здоровье обратно в ману, так что перерывы почти не нужны. С 37-го добавляется «Вытягивание жизни», с 47-го «Судороги», при поддержании которого ваш периодический урон тикает вдвое быстрее. До 20-го танкует демон Бездны, затем с вами сражается сайаад (суккуб или инкуб). Второго врага держите на расстоянии «Страх». Осколки души собирайте «Похищение души» 1-го ранга. На 60-м в рейде вы приносите беса в жертву «Демоническое жертвоприношение» и заполняете паузы «Судороги»." },
    phases = {
      {
        level = 1,
        title = { de = "Stufe 1–9", en = "Levels 1–9", fr = "Niveaux 1–9", es = "Niveles 1–9", pt = "Níveis 1–9", ru = "Уровни 1–9" },
        text = { de = "1. Dämonenhaut immer aktiv halten, den Wichtel aus der ersten Klassenquest (Wichtel beschwören) vorschicken.\n2. Ab 8 mit Omen der Pein anziehen: Das Ziel gehört sofort dir, der Dämon behält die Bedrohung.\n3. Ab 4 Verderbnis.\n4. Feuerbrand nur auf Gegner, die lange genug leben.\n5. Den Rest mit Schattenblitz, ab 5 mit dem Zauberstab.\nZwischen den Kämpfen ab 6 Aderlass, dann essen. Kommt ein zweiter Gegner: ab 8 Furcht auf ihn.", en = "1. Keep Demon Skin up at all times and send in the Imp from your first class quest (Summon Imp).\n2. From 8 pull with Bane of Agony: the target is yours at once and the demon keeps the threat.\n3. From 4 Corruption.\n4. Immolate only on enemies that live long enough.\n5. Finish with Shadow Bolt, from 5 with the wand.\nBetween fights from 6 Life Tap, then eat. A second enemy joins: from 8 Fear it.", fr = "1. Gardez toujours Peau de démon et envoyez le diablotin de votre première quête de classe (Invocation d'un diablotin).\n2. Dès 8, engagez avec Plaie d'agonie : la cible est à vous tout de suite et le démon garde la menace.\n3. Dès 4, Corruption.\n4. Immolation seulement sur les ennemis qui vivent assez longtemps.\n5. Finissez avec Trait de l'ombre, dès 5 avec la baguette.\nEntre les combats, dès 6, Connexion puis mangez. Un second ennemi arrive : dès 8, Peur sur lui.", es = "1. Mantén siempre Piel de demonio y envía al diablillo de tu primera misión de clase (Invocar a diablillo).\n2. Desde el 8 atrae con Terror de agonía: el objetivo es tuyo al instante y el demonio conserva la amenaza.\n3. Desde el 4, Corrupción.\n4. Inmolar solo en enemigos que vivan lo suficiente.\n5. Remata con Descarga de las Sombras, desde el 5 con la varita.\nEntre combates, desde el 6, Transfusión de vida y luego come. Llega un segundo enemigo: desde el 8, Miedo sobre él.", pt = "1. Mantenha sempre Pele de Demônio e mande o diabrete da sua primeira missão de classe (Evocar Diabrete).\n2. A partir do 8 puxe com Ruína da Agonia: o alvo é seu na hora e o demônio fica com a ameaça.\n3. A partir do 4, Corrupção.\n4. Imolação só em inimigos que vivem o bastante.\n5. Finalize com Seta Sombria, a partir do 5 com a varinha.\nEntre lutas, a partir do 6, Conversão de Vida e depois coma. Chega um segundo inimigo: a partir do 8, Medo nele.", ru = "1. Всегда держите «Шкура демона» и посылайте вперед беса из первого классового задания («Призыв беса»).\n2. С 8-го начинайте бой с «Бич агонии»: цель сразу ваша, а угроза остается у демона.\n3. С 4-го «Порча».\n4. «Жертвенный огонь» только на врагов, которые живут достаточно долго.\n5. Добивайте «Стрела Тьмы», с 5-го жезлом.\nМежду боями с 6-го «Жизнеотвод», потом еда. Подошел второй враг: с 8-го «Страх» на него." },
        spells = { 687, 688, 980, 172, 348, 686, 1454, 5782 }
      },
      {
        level = 10,
        title = { de = "Stufe 10–19 (Leerwandler)", en = "Levels 10–19 (Voidwalker)", fr = "Niveaux 10–19 (Marcheur du Vide)", es = "Niveles 10–19 (abisario)", pt = "Níveis 10–19 (Emissário do Caos)", ru = "Уровни 10–19 (демон Бездны)" },
        text = { de = "1. Der Leerwandler (Leerwandler beschwören) tankt; Qual hält die Bedrohung, neue Ränge sofort beim Dämonenlehrer kaufen.\n2. Omen der Pein, dann Verderbnis.\n3. Feuerbrand auf Gegner, die lange leben.\n4. Zauberstab bis zum Tod; den letzten Rest mit Seelendieb Rang 1, wenn du Seelensplitter brauchst.\nBlutsauger nur, wenn du Leben brauchst. Aderlass, wenn du mehr Leben als Mana hast. Immer einen Stein aus Gesundheitsstein herstellen dabeihaben.", en = "1. The Voidwalker (Summon Voidwalker) tanks; Torment holds threat, buy new ranks from the demon trainer right away.\n2. Bane of Agony, then Corruption.\n3. Immolate on enemies that live long.\n4. Wand until it dies; finish the last bit with Drain Soul rank 1 when you need Soul Shards.\nDrain Life only when you need Health. Life Tap when you have more Health than Mana. Always carry a stone from Create Healthstone.", fr = "1. Le Marcheur du Vide (Invocation d'un marcheur du Vide) tanke ; Tourment garde la menace, achetez les nouveaux rangs au maître des démons tout de suite.\n2. Plaie d'agonie, puis Corruption.\n3. Immolation sur les ennemis qui vivent longtemps.\n4. Baguette jusqu’à la mort ; achevez avec Siphon d'âme rang 1 quand il vous faut des fragments d’âme.\nDrain de vie seulement si vous avez besoin de vie. Connexion quand vous avez plus de vie que de mana. Ayez toujours une pierre de Création de Pierre de soins sur vous.", es = "1. El abisario (Invocar a abisario) tanquea; Tormento mantiene la amenaza, compra los rangos nuevos al instructor de demonios enseguida.\n2. Terror de agonía, luego Corrupción.\n3. Inmolar en enemigos que viven mucho.\n4. Varita hasta que muera; remata con Drenar alma rango 1 cuando necesites fragmentos de alma.\nDrenar vida solo si necesitas salud. Transfusión de vida cuando tengas más salud que maná. Lleva siempre una piedra de Crear piedra de salud.", pt = "1. O Emissário do Caos (Evocar Emissário do Caos) tanqueia; Tormento segura a ameaça, compre os graus novos com o instrutor de demônios na hora.\n2. Ruína da Agonia, depois Corrupção.\n3. Imolação em inimigos que vivem muito.\n4. Varinha até morrer; finalize com Drenar Alma grau 1 quando precisar de fragmentos de alma.\nDrenar Vida só quando precisar de vida. Conversão de Vida quando tiver mais vida que mana. Leve sempre uma pedra de Criar Pedra de Vida.", ru = "1. Танкует демон Бездны («Призыв демона Бездны»); «Мучение» удерживает угрозу, новые ранги сразу покупайте у учителя демонов.\n2. «Бич агонии», затем «Порча».\n3. «Жертвенный огонь» на врагов, которые живут долго.\n4. Жезл до смерти цели; добивайте «Похищение души» 1-го ранга, когда нужны осколки души.\n«Похищение жизни» только когда нужно здоровье. «Жизнеотвод», когда здоровья больше, чем маны. Всегда носите камень из «Создание камня здоровья»." },
        spells = { 697, 3716, 980, 172, 348, 1120, 689, 1454 }
      },
      {
        level = 20,
        title = { de = "Stufe 20–29 (Sayaad)", en = "Levels 20–29 (Sayaad)", fr = "Niveaux 20–29 (Sayaad)", es = "Niveles 20–29 (sayaad)", pt = "Níveis 20–29 (sayaad)", ru = "Уровни 20–29 (сайаад)" },
        text = { de = "1. Sukkubus oder Inkubus (Sukkubus beschwören, Inkubus beschwören) kämpft mit; nimmst du viele Treffer, zurück zum Leerwandler.\n2. Den Dämon kurz zuschlagen lassen, dann Omen der Pein und Verderbnis.\n3. Feuerbrand auf Gegner, die lange leben, dann Zauberstab.\n4. Zweiter Gegner: Schaden über Zeit auf den ersten, Furcht auf den zweiten und ihn danach nicht mehr treffen. Läuft er zu anderen Gegnern, beendet Fluch der Tollkühnheit die Furcht.", en = "1. The Succubus or Incubus (Summon Succubus, Summon Incubus) fights with you; if you take many hits, go back to the Voidwalker.\n2. Let the demon hit for a moment, then Bane of Agony and Corruption.\n3. Immolate on enemies that live long, then the wand.\n4. Second enemy: damage over time on the first, Fear on the second, then do not hit it again. If it runs towards other enemies, Curse of Recklessness ends the fear.", fr = "1. La Succube ou l’Incube (Invocation d'une succube, Invocation d’incube) combat avec vous ; si vous encaissez beaucoup, revenez au Marcheur du Vide.\n2. Laissez le démon frapper un instant, puis Plaie d'agonie et Corruption.\n3. Immolation sur les ennemis qui vivent longtemps, puis la baguette.\n4. Second ennemi : dégâts sur la durée sur le premier, Peur sur le second, puis ne le frappez plus. S’il court vers d’autres ennemis, Malédiction de témérité met fin à la peur.", es = "1. El súcubo o el íncubo (Invocar a súcubo, Invocar íncubo) lucha contigo; si recibes muchos golpes, vuelve al abisario.\n2. Deja que el demonio golpee un momento, luego Terror de agonía y Corrupción.\n3. Inmolar en enemigos que viven mucho, después la varita.\n4. Segundo enemigo: daño en el tiempo en el primero, Miedo en el segundo y no lo vuelvas a golpear. Si corre hacia otros enemigos, Maldición de Temeridad termina el miedo.", pt = "1. O súcubo ou o íncubo (Evocar Súcubo, Evocar Íncubo) luta com você; se levar muitos golpes, volte ao Emissário do Caos.\n2. Deixe o demônio bater um instante, depois Ruína da Agonia e Corrupção.\n3. Imolação em inimigos que vivem muito, depois a varinha.\n4. Segundo inimigo: dano ao longo do tempo no primeiro, Medo no segundo e não o acerte mais. Se ele correr para outros inimigos, Maldição da Temeridade encerra o medo.", ru = "1. С вами сражается суккуб или инкуб («Призыв суккуба», «Призыв инкуба»); если получаете много ударов, вернитесь к демону Бездны.\n2. Дайте демону немного побить, затем «Бич агонии» и «Порча».\n3. «Жертвенный огонь» на долгоживущих врагов, потом жезл.\n4. Второй враг: периодический урон на первого, «Страх» на второго и больше его не трогайте. Если он бежит к другим врагам, «Проклятие безрассудства» снимает страх." },
        spells = { 712, 713, 980, 172, 348, 5782, 704 }
      },
      {
        level = 30,
        title = { de = "Stufe 30–39 (Blutsauger)", en = "Levels 30–39 (drains)", fr = "Niveaux 30–39 (drains)", es = "Niveles 30–39 (drenajes)", pt = "Níveis 30–39 (drenos)", ru = "Уровни 30–39 (вытягивание)" },
        text = { de = "1. Dämon schicken, Omen der Pein, Verderbnis, auf langlebige Gegner Feuerbrand.\n2. Blutsauger bis zum Tod; bei vollem Leben vorher Aderlass.\n3. Ab 37 Lebensentzug auf Gegner, die lange leben.\n4. Zauberstab nur für den letzten Rest.\nFaustregel: mehr Leben als Mana, dann Aderlass; mehr Mana als Leben, dann Blutsauger. Ab 36 die Waffe mit Zauberstein herstellen verstärken.", en = "1. Send the demon, Bane of Agony, Corruption, Immolate on long-lived enemies.\n2. Drain Life until it dies; at full Health Life Tap first.\n3. From 37 Siphon Life on enemies that live long.\n4. Wand only for the last bit.\nRule of thumb: more Health than Mana, Life Tap; more Mana than Health, Drain Life. From 36 empower your weapon with Create Spellstone.", fr = "1. Envoyez le démon, Plaie d'agonie, Corruption, Immolation sur les ennemis qui durent.\n2. Drain de vie jusqu’à la mort ; à vie pleine, d’abord Connexion.\n3. Dès 37, Siphon de vie sur les ennemis qui vivent longtemps.\n4. Baguette seulement pour la fin.\nRègle simple : plus de vie que de mana, Connexion ; plus de mana que de vie, Drain de vie. Dès 36, renforcez l’arme avec Création de Pierre de sort.", es = "1. Envía al demonio, Terror de agonía, Corrupción, Inmolar en enemigos duraderos.\n2. Drenar vida hasta que muera; con la salud llena, antes Transfusión de vida.\n3. Desde el 37, Succionar vida en enemigos que viven mucho.\n4. Varita solo para el final.\nRegla práctica: más salud que maná, Transfusión de vida; más maná que salud, Drenar vida. Desde el 36 refuerza el arma con Crear piedra de hechizos.", pt = "1. Mande o demônio, Ruína da Agonia, Corrupção, Imolação em inimigos duradouros.\n2. Drenar Vida até morrer; com a vida cheia, antes Conversão de Vida.\n3. A partir do 37, Sifão de Vida em inimigos que vivem muito.\n4. Varinha só para o finzinho.\nRegra prática: mais vida que mana, Conversão de Vida; mais mana que vida, Drenar Vida. A partir do 36 reforce a arma com Criar Pedra Mágica.", ru = "1. Пошлите демона, «Бич агонии», «Порча», на долгоживущих врагов «Жертвенный огонь».\n2. «Похищение жизни» до смерти цели; при полном здоровье сначала «Жизнеотвод».\n3. С 37-го «Вытягивание жизни» на врагов, которые живут долго.\n4. Жезл только для остатка.\nПравило: здоровья больше, чем маны, — «Жизнеотвод»; маны больше, чем здоровья, — «Похищение жизни». С 36-го усиливайте оружие «Создание камня чар»." },
        spells = { 980, 172, 348, 689, 1454, 18265, 2362 }
      },
      {
        level = 40,
        title = { de = "Stufe 40–59", en = "Levels 40–59", fr = "Niveaux 40–59", es = "Niveles 40–59", pt = "Níveis 40–59", ru = "Уровни 40–59" },
        text = { de = "1. Fluch der Elemente zuerst auf Gegner mit viel Leben.\n2. Omen der Pein, Verderbnis, auf langlebigen Gegnern Feuerbrand und Lebensentzug.\n3. Blutsauger bis zum Tod; ab 47 stattdessen Zermürben, wenn Leben und Mana hoch sind (Zermürben heilt nicht).\n4. Ab 56: Löst Einbruch der Nacht aus, sofort Schattenblitz ohne Zauberzeit.\nDrei Gegner gleichzeitig gehen: Einen tankst du selbst mit Blutsauger.", en = "1. Curse of the Elements first on enemies with lots of Health.\n2. Bane of Agony, Corruption, Immolate and Siphon Life on long-lived enemies.\n3. Drain Life until it dies; from 47 Wrack instead when Health and Mana are high (Wrack does not heal).\n4. From 56: when Nightfall triggers, cast the instant Shadow Bolt right away.\nThree enemies at once are fine: you tank one yourself with Drain Life.", fr = "1. Malédiction des éléments d’abord sur les ennemis qui ont beaucoup de vie.\n2. Plaie d'agonie, Corruption, Immolation et Siphon de vie sur les ennemis qui durent.\n3. Drain de vie jusqu’à la mort ; dès 47, Calvaire à la place quand vie et mana sont hautes (Calvaire ne soigne pas).\n4. Dès 56 : quand Crépuscule se déclenche, lancez aussitôt le Trait de l'ombre instantané.\nTrois ennemis à la fois, ça passe : vous en tankez un vous-même avec Drain de vie.", es = "1. Maldición de los Elementos primero en enemigos con mucha salud.\n2. Terror de agonía, Corrupción, Inmolar y Succionar vida en enemigos duraderos.\n3. Drenar vida hasta que muera; desde el 47, Arruinar en su lugar si salud y maná están altos (Arruinar no sana).\n4. Desde el 56: cuando salte Ocaso, lanza enseguida el Descarga de las Sombras instantáneo.\nTres enemigos a la vez se pueden: a uno lo tanqueas tú con Drenar vida.", pt = "1. Maldição dos Elementos primeiro em inimigos com muita vida.\n2. Ruína da Agonia, Corrupção, Imolação e Sifão de Vida em inimigos duradouros.\n3. Drenar Vida até morrer; a partir do 47, Destruição no lugar quando vida e mana estão altas (Destruição não cura).\n4. A partir do 56: quando Martelo do Ocaso ativar, lance na hora o Seta Sombria instantâneo.\nTrês inimigos ao mesmo tempo dá: um você tanqueia sozinho com Drenar Vida.", ru = "1. «Проклятие стихий» сначала на врагов с большим запасом здоровья.\n2. «Бич агонии», «Порча», на долгоживущих «Жертвенный огонь» и «Вытягивание жизни».\n3. «Похищение жизни» до смерти цели; с 47-го вместо этого «Судороги», если здоровья и маны много («Судороги» не лечит).\n4. С 56-го: сработал «Сумерки» — сразу мгновенная «Стрела Тьмы».\nТри врага сразу — нормально: одного вы танкуете сами с «Похищение жизни»." },
        spells = { 440892, 980, 172, 348, 18265, 689, 1316697, 18094 }
      },
      {
        level = 60,
        title = { de = "Stufe 60: Schlachtzug (Zermürben-Build)", en = "Level 60: raid (Wrack build)", fr = "Niveau 60 : raid (build Calvaire)", es = "Nivel 60: banda (build de Arruinar)", pt = "Nível 60: raide (build de Destruição)", ru = "Уровень 60: рейд (сборка с «Судороги»)" },
        text = { de = "Füller ist Zermürben. Priorität:\n1. Omen der Pein, mit Fluch verstärken, sobald bereit.\n2. Der Fluch, den der Schlachtzug dir zuteilt: Fluch der Elemente oder Fluch der Tollkühnheit.\n3. Verderbnis.\n4. Lebensentzug.\n5. Schattenblitz nur, wenn Einbruch der Nacht ausgelöst hat.\n6. Aderlass unter etwa 40 % Mana, am Ende eines vollen Zermürben.\n7. Zermürben; abbrechen, sobald etwas darüber fällig ist.\nVor dem Kampf den Wichtel rufen und mit Dämonische Opferung opfern, ohne Dämon spielen; beim Zug schon Schattenblitz im Zauber. Omen der Verdammnis gehört nicht in diesen Build.", en = "Your filler is Wrack. Priority:\n1. Bane of Agony, with Amplify Curse whenever ready.\n2. The curse your raid assigns you: Curse of the Elements or Curse of Recklessness.\n3. Corruption.\n4. Siphon Life.\n5. Shadow Bolt only when Nightfall has triggered.\n6. Life Tap below about 40% Mana, at the end of a full Wrack.\n7. Wrack; cancel it as soon as something above is due.\nBefore the fight summon the Imp and sacrifice it with Demonic Sacrifice, play without a demon; have Shadow Bolt already casting on the pull. Bane of Doom has no place in this build.", fr = "Votre sort de remplissage est Calvaire. Priorité :\n1. Plaie d'agonie, avec Malédiction amplifiée dès qu’il est prêt.\n2. La malédiction que le raid vous attribue : Malédiction des éléments ou Malédiction de témérité.\n3. Corruption.\n4. Siphon de vie.\n5. Trait de l'ombre seulement quand Crépuscule s’est déclenché.\n6. Connexion sous environ 40 % de mana, à la fin d’un Calvaire complet.\n7. Calvaire ; interrompez-le dès que quelque chose au-dessus est dû.\nAvant le combat, invoquez le diablotin et sacrifiez-le avec Sacrifice démoniaque, jouez sans démon ; ayez Trait de l'ombre déjà en incantation à l’engagement. Plaie funeste n’a pas sa place dans ce build.", es = "Tu relleno es Arruinar. Prioridad:\n1. Terror de agonía, con Amplificar maldición en cuanto esté listo.\n2. La maldición que te asigne la banda: Maldición de los Elementos o Maldición de Temeridad.\n3. Corrupción.\n4. Succionar vida.\n5. Descarga de las Sombras solo cuando haya saltado Ocaso.\n6. Transfusión de vida por debajo de un 40 % de maná, al final de un Arruinar completo.\n7. Arruinar; córtalo en cuanto toque algo de arriba.\nAntes del combate invoca al diablillo y sacrifícalo con Sacrificio demoníaco, juega sin demonio; al empezar, ten ya Descarga de las Sombras en lanzamiento. Terror de fatalidad no entra en este build.", pt = "Seu preenchimento é Destruição. Prioridade:\n1. Ruína da Agonia, com Amplificar Maldição assim que pronto.\n2. A maldição que a raide atribuir a você: Maldição dos Elementos ou Maldição da Temeridade.\n3. Corrupção.\n4. Sifão de Vida.\n5. Seta Sombria só quando Martelo do Ocaso tiver ativado.\n6. Conversão de Vida abaixo de uns 40% de mana, no fim de um Destruição completo.\n7. Destruição; interrompa assim que algo acima estiver pendente.\nAntes da luta invoque o diabrete e sacrifique-o com Sacrifício Demoníaco, jogue sem demônio; no pull já tenha Seta Sombria sendo lançado. Ruína do Destino não entra nesta build.", ru = "Заполнитель — «Судороги». Приоритет:\n1. «Бич агонии», с «Усиление проклятия» по готовности.\n2. Проклятие, которое назначил рейд: «Проклятие стихий» или «Проклятие безрассудства».\n3. «Порча».\n4. «Вытягивание жизни».\n5. «Стрела Тьмы» только после срабатывания «Сумерки».\n6. «Жизнеотвод» ниже примерно 40% маны, в конце полного «Судороги».\n7. «Судороги»; прерывайте, как только нужно что-то из пунктов выше.\nПеред боем призовите беса и принесите его в жертву «Демоническое жертвоприношение», играйте без демона; к началу боя «Стрела Тьмы» уже применяется. «Бич судьбы» в эту сборку не входит." },
        spells = { 1316697, 980, 18288, 440892, 704, 172, 18265, 686 }
      },
      {
        level = 60,
        title = { de = "Stufe 60: Dungeons (30/0/21)", en = "Level 60: dungeons (30/0/21)", fr = "Niveau 60 : donjons (30/0/21)", es = "Nivel 60: mazmorras (30/0/21)", pt = "Nível 60: masmorras (30/0/21)", ru = "Уровень 60: подземелья (30/0/21)" },
        text = { de = "Mit der Verteilung 30/0/21 (Schattenbeherrschung und Verderben): Schattenblitz als Füller, der Sayaad bleibt draußen, Verderbnis und Omen der Pein halten. Omen der Verdammnis nur auf Gegner, die noch mindestens eine Minute leben.", en = "With the 30/0/21 spec (Shadow Mastery and Ruin): Shadow Bolt as filler, the Sayaad stays out, keep Corruption and Bane of Agony up. Bane of Doom only on enemies that live at least another minute.", fr = "Avec la répartition 30/0/21 (Maîtrise de l'ombre et Ruine) : Trait de l'ombre pour combler, le Sayaad reste invoqué, gardez Corruption et Plaie d'agonie. Plaie funeste seulement sur les ennemis qui vivent encore au moins une minute.", es = "Con la especialización 30/0/21 (Maestría de las Sombras y Ruina): Descarga de las Sombras como relleno, el sayaad se queda fuera, mantén Corrupción y Terror de agonía. Terror de fatalidad solo en enemigos que vivan al menos un minuto más.", pt = "Com a distribuição 30/0/21 (Maestria em Sombras e Ruína): Seta Sombria como preenchimento, o sayaad fica invocado, mantenha Corrupção e Ruína da Agonia. Ruína do Destino só em inimigos que vivam pelo menos mais um minuto.", ru = "С распределением 30/0/21 («Власть над Тенями» и «Разгром»): «Стрела Тьмы» как заполнитель, сайаад остается призванным, держите «Порча» и «Бич агонии». «Бич судьбы» только на врагов, которые проживут еще не меньше минуты." },
        spells = { 18271, 17959, 686, 172, 980, 603 }
      }
    },
    stats = {
      {
        level = 1,
        order = { "WEAPONDPS", "SPELLDMG", "INT", "STA", "SPI" },
        note = { de = "Wichtigstes Teil ist der Zauberstab. Zauberschaden und Intelligenz liegen gleichauf, Ausdauer und Willenskraft ebenso.", en = "Your most important item is the wand. Spell Damage and Intellect are about equal, and so are Stamina and Spirit.", fr = "Votre pièce la plus importante est la baguette. Dégâts des sorts et Intelligence se valent, Endurance et Esprit aussi.", es = "Tu pieza más importante es la varita. Daño con hechizos e Inteligencia valen parecido, y lo mismo Aguante y Espíritu.", pt = "Seu item mais importante é a varinha. Dano mágico e Intelecto se equivalem, e Vigor e Espírito também.", ru = "Главный предмет — жезл. Урон от заклинаний и интеллект примерно равны, выносливость и дух тоже." }
      },
      {
        level = 10,
        order = { "SPELLDMG", "WEAPONDPS", "SPI", "INT", "STA" },
        note = { de = "Schattenschaden zählt wie Zauberschaden. Willenskraft und Intelligenz liegen gleichauf. Ein Guide setzt kritische Treffer direkt hinter Zauberschaden, ein anderer Willenskraft und Ausdauer vor Intelligenz.", en = "Shadow damage counts like Spell Damage. Spirit and Intellect are about equal. One guide puts critical strikes right after Spell Damage, another ranks Spirit and Stamina above Intellect.", fr = "Les dégâts d’Ombre comptent comme les dégâts des sorts. Esprit et Intelligence se valent. Un guide place le critique juste après les dégâts des sorts, un autre met Esprit et Endurance avant l’Intelligence.", es = "El daño de Sombras cuenta como daño con hechizos. Espíritu e Inteligencia valen parecido. Una guía pone el crítico justo detrás del daño con hechizos y otra coloca Espíritu y Aguante por delante de la Inteligencia.", pt = "Dano de Sombra conta como dano mágico. Espírito e Intelecto se equivalem. Um guia põe o crítico logo depois do dano mágico, outro coloca Espírito e Vigor à frente do Intelecto.", ru = "Урон от тьмы засчитывается как урон от заклинаний. Дух и интеллект примерно равны. Один гайд ставит критический удар сразу за уроном от заклинаний, другой — дух и выносливость выше интеллекта." }
      },
      {
        level = 30,
        order = { "SPELLDMG", "SPI", "INT", "STA" },
        note = { de = "Der Zauberstab verliert ab 30 an Gewicht, weil Blutsauger den Rest übernimmt. Ausdauer zählt für Hexenmeister etwas mehr als sonst: Mehr Leben heißt mehr Mana aus Aderlass.", en = "From 30 the wand matters less because Drain Life takes over the finish. Stamina counts a bit more for warlocks than for others: more Health means more Mana from Life Tap.", fr = "Dès 30, la baguette compte moins, car Drain de vie se charge de la fin. L’Endurance compte un peu plus pour un démoniste : plus de vie, c’est plus de mana grâce à Connexion.", es = "Desde el 30 la varita pesa menos porque Drenar vida se encarga del final. El Aguante cuenta algo más para un brujo: más salud es más maná con Transfusión de vida.", pt = "A partir do 30 a varinha pesa menos porque Drenar Vida cuida do final. Vigor conta um pouco mais para bruxos: mais vida é mais mana com Conversão de Vida.", ru = "С 30-го жезл теряет вес, потому что добивает «Похищение жизни». Выносливость для чернокнижника чуть важнее обычного: больше здоровья — больше маны от «Жизнеотвод»." }
      },
      {
        level = 60,
        order = { "SPELLDMG", "SPELLCRIT", "SPELLHIT", "HASTE", "INT", "SPI" },
        note = { de = "Gegen Bosse brauchst du 17 % Zaubertrefferchance; Unterdrückung bringt davon 5 %, den Rest Ausrüstung und Buffs. Zauberdurchschlag liegt zwischen Tempo und Intelligenz. Feuerschaden zählt im Zermürben-Build nicht.", en = "Against bosses you need 17% spell hit; Suppression gives 5% of it, gear and buffs the rest. Spell Penetration ranks between Haste and Intellect. Fire damage does not count in the Wrack build.", fr = "Contre les boss, il faut 17 % de toucher des sorts ; Suppression en apporte 5 %, l’équipement et les améliorations le reste. La pénétration des sorts se place entre la Hâte et l’Intelligence. Les dégâts de Feu ne comptent pas dans le build Calvaire.", es = "Contra jefes necesitas un 17 % de golpe con hechizos; Supresión aporta un 5 % y el equipo y los beneficios, el resto. La penetración de hechizos va entre Celeridad e Inteligencia. El daño de Fuego no cuenta en el build de Arruinar.", pt = "Contra chefes você precisa de 17% de acerto de feitiço; Supressão dá 5% disso, equipamento e bônus o resto. Penetração em feitiço fica entre Aceleração e Intelecto. Dano de Fogo não conta na build de Destruição.", ru = "Против боссов нужно 17% меткости заклинаний; «Подавление» дает из них 5%, остальное — экипировка и баффы. Проникающая способность заклинаний идет между скоростью и интеллектом. Урон от огня в сборке с «Судороги» не важен." },
        title = { de = "Gebrechen (Schlachtzug)", en = "Affliction (raid)", fr = "Affliction (raid)", es = "Aflicción (banda)", pt = "Suplício (raide)", ru = "Колдовство (рейд)" }
      }
    },
    gear = {
      {
        level = 5,
        title = { de = "Leveln ab Stufe 5", en = "Levelling from level 5", fr = "Montée de niveau dès le niveau 5", es = "Subida desde el nivel 5", pt = "Subida a partir do nível 5", ru = "Прокачка с 5-го уровня" },
        items = {
          {
            slot = "RANGED",
            item = 11287,
            how = "craft",
            note = { de = "Verzauberkunst oder Auktionshaus, ab Stufe 5.", en = "Enchanting or the auction house, from level 5.", fr = "Enchantement ou hôtel des ventes, dès le niveau 5.", es = "Encantamiento o casa de subastas, desde el nivel 5.", pt = "Encantamento ou casa de leilões, a partir do nível 5.", ru = "Наложение чар или аукцион, с 5-го уровня." }
          },
          {
            slot = "TWOHAND",
            item = 281274,
            alt = { 248008 },
            how = "quest",
            note = { de = "Horde-Quest um Stufe 7; die Allianz bekommt die Alternative aus einer eigenen Quest.", en = "Horde quest around level 7; the Alliance gets the alternative from a quest of its own.", fr = "Quête de la Horde vers le niveau 7 ; l’Alliance obtient l’alternative par sa propre quête.", es = "Misión de la Horda hacia el nivel 7; la Alianza obtiene la alternativa con una misión propia.", pt = "Missão da Horda por volta do nível 7; a Aliança recebe a alternativa numa missão própria.", ru = "Задание Орды около 7-го уровня; Альянс получает альтернативу за свое задание." }
          }
        }
      },
      {
        level = 13,
        title = { de = "Leveln ab Stufe 13", en = "Levelling from level 13", fr = "Montée de niveau dès le niveau 13", es = "Subida desde el nivel 13", pt = "Subida a partir do nível 13", ru = "Прокачка с 13-го уровня" },
        items = {
          {
            slot = "RANGED",
            item = 11288,
            alt = { 5356, 279896, 5198 },
            how = "craft",
            note = { de = "Verzauberkunst oder Auktionshaus, ab 13. Alternativen: eine Quest im Brachland, eine Allianz-Dungeonquest (Die Halle der Thanen) und Beute in den Todesminen.", en = "Enchanting or the auction house, from 13. Alternatives: a quest in The Barrens, an Alliance dungeon quest in The Hall of Thanes and Deadmines.", fr = "Enchantement ou hôtel des ventes, dès 13. Alternatives : une quête dans Les Tarides, une quête de donjon de l’Alliance à La salle des Thanes et Mortemines.", es = "Encantamiento o casa de subastas, desde el 13. Alternativas: una misión en Los Baldíos, una misión de mazmorra de la Alianza en El Salón de los Feudales y Minas de la Muerte.", pt = "Encantamento ou casa de leilões, a partir do 13. Alternativas: uma missão em Sertões, uma missão de masmorra da Aliança em Salão dos Thanes e Minas Mortas.", ru = "Наложение чар или аукцион, с 13-го. Альтернативы: задание в «Степи», задание Альянса в подземелье «Чертоги танов» и «Мертвые копи»." }
          },
          {
            slot = "TWOHAND",
            item = 3446,
            alt = { 15397, 15444, 5201 },
            how = "quest",
            note = { de = "Horde-Quest ab 13. Alternativen: Allianz-Quest (13), Horde-Dungeonquest in Ragefireabgrund (16), Beute in den Todesminen (17).", en = "Horde quest from 13. Alternatives: Alliance quest (13), Horde dungeon quest in Ragefire Chasm (16), a drop in Deadmines (17).", fr = "Quête de la Horde dès 13. Alternatives : quête de l’Alliance (13), quête de donjon de la Horde à Gouffre de Ragefeu (16), butin à Mortemines (17).", es = "Misión de la Horda desde el 13. Alternativas: misión de la Alianza (13), misión de mazmorra de la Horda en Sima Ígnea (16), botín en Minas de la Muerte (17).", pt = "Missão da Horda a partir do 13. Alternativas: missão da Aliança (13), missão de masmorra da Horda em Cavernas Ígneas (16), saque em Minas Mortas (17).", ru = "Задание Орды с 13-го. Альтернативы: задание Альянса (13), задание Орды в подземелье «Огненная пропасть» (16), добыча в «Мертвые копи» (17)." }
          }
        }
      },
      {
        level = 20,
        title = { de = "Leveln ab Stufe 20", en = "Levelling from level 20", fr = "Montée de niveau dès le niveau 20", es = "Subida desde el nivel 20", pt = "Subida a partir do nível 20", ru = "Прокачка с 20-го уровня" },
        items = {
          {
            slot = "TWOHAND",
            item = 15109,
            alt = { 1155, 9452, 273040 },
            place = { de = "Brachland", en = "The Barrens", fr = "Les Tarides", es = "Los Baldíos", pt = "Sertões", ru = "Степи" },
            how = "quest",
            note = { de = "Klassenquest ab 20 mit Bruchstücken aus Blackfathom-Tiefe und Burg Shadowfang; in Forever verbessert. Alternativen: Blackfathom-Tiefe, Gnomeregan und Dalaran.", en = "Class quest from 20 with fragments from Blackfathom Deeps and Shadowfang Keep; improved in Forever. Alternatives from Blackfathom Deeps, Gnomeregan and City of Dalaran.", fr = "Quête de classe dès 20 avec des fragments de Profondeurs de Brassenoire et de Donjon d'Ombrecroc ; améliorée dans Forever. Alternatives : Profondeurs de Brassenoire, Gnomeregan et Cité de Dalaran.", es = "Misión de clase desde el 20 con fragmentos de Cavernas de Brazanegra y Castillo de Colmillo Oscuro; mejorada en Forever. Alternativas de Cavernas de Brazanegra, Gnomeregan y Ciudad de Dalaran.", pt = "Missão de classe a partir do 20 com fragmentos de Profundezas Negras e Bastilha da Presa Negra; melhorada no Forever. Alternativas de Profundezas Negras, Gnomeregan e Dalaran.", ru = "Классовое задание с 20-го с осколками из «Непроглядная Пучина» и «Крепость Темного Клыка»; в Forever усилено. Альтернативы из «Непроглядная Пучина», «Гномреган» и «Даларан»." }
          },
          {
            slot = "HOLDABLE",
            item = 6898,
            place = { de = "Brachland", en = "The Barrens", fr = "Les Tarides", es = "Los Baldíos", pt = "Sertões", ru = "Степи" },
            how = "quest",
            note = { de = "Andere Wahl aus derselben Quest statt des Stabs, zusammen mit einer Einhandwaffe.", en = "The other choice from the same quest instead of the staff, together with a one-handed weapon.", fr = "L’autre choix de la même quête à la place du bâton, avec une arme à une main.", es = "La otra opción de la misma misión en lugar del bastón, junto a un arma de una mano.", pt = "A outra escolha da mesma missão no lugar do cajado, junto com uma arma de uma mão.", ru = "Другой вариант награды того же задания вместо посоха, вместе с одноручным оружием." }
          },
          {
            slot = "RANGED",
            item = 7001,
            alt = { 273043 },
            place = { de = "Blackfathom-Tiefe", en = "Blackfathom Deeps", fr = "Profondeurs de Brassenoire", es = "Cavernas de Brazanegra", pt = "Profundezas Negras", ru = "Непроглядная Пучина" },
            how = "quest",
            note = { de = "Questbelohnung ab 18, 29 Schaden pro Sekunde. Alternative: Dalaran.", en = "Quest reward from 18, 29 damage per second. Alternative from City of Dalaran.", fr = "Récompense de quête dès 18, 29 dégâts par seconde. Alternative : Cité de Dalaran.", es = "Recompensa de misión desde el 18, 29 de daño por segundo. Alternativa de Ciudad de Dalaran.", pt = "Recompensa de missão a partir do 18, 29 de dano por segundo. Alternativa de Dalaran.", ru = "Награда за задание с 18-го, 29 ед. урона в секунду. Альтернатива из «Даларан»." }
          },
          {
            slot = "CHEST",
            item = 253907,
            alt = { 253905 },
            how = "craft",
            note = { de = "Schneiderei, nur der Hersteller kann sie tragen, ab 15; die Schatten-Robe ist die für Gebrechen.", en = "Tailoring, only the maker can wear it, from 15; the Shadow robe is the one for Affliction.", fr = "Couture, seul l’artisan peut la porter, dès 15 ; la robe d’Ombre est celle de l’Affliction.", es = "Sastrería, solo quien la fabrica puede llevarla, desde el 15; la túnica de Sombras es la de Aflicción.", pt = "Alfaiataria, só quem fabrica pode usar, a partir do 15; o manto de Sombra é o de Suplício.", ru = "Портняжное дело, носить может только изготовитель, с 15-го; для колдовства — одеяние тьмы." }
          }
        }
      },
      {
        level = 30,
        title = { de = "Beste Ausrüstung auf Stufe 30", en = "Best gear at level 30", fr = "Meilleur équipement au niveau 30", es = "Mejor equipo en el nivel 30", pt = "Melhor equipamento no nível 30", ru = "Лучшая экипировка на 30-м уровне" },
        items = {
          {
            slot = "HEAD",
            item = 10502,
            alt = { 253981 },
            how = "craft",
            note = { de = "Ingenieurskunst 225. Alternative: Schneiderei, nur für den Hersteller.", en = "Engineering 225. Alternative: Tailoring, maker only.", fr = "Ingénierie 225. Alternative : Couture, réservée à l’artisan.", es = "Ingeniería 225. Alternativa: Sastrería, solo para quien la fabrica.", pt = "Engenharia 225. Alternativa: Alfaiataria, só para quem fabrica.", ru = "Инженерное дело 225. Альтернатива: портняжное дело, только для изготовителя." }
          },
          {
            slot = "NECK",
            item = 286995,
            alt = { 6695 },
            place = { de = "Dalaran", en = "City of Dalaran", fr = "Cité de Dalaran", es = "Ciudad de Dalaran", pt = "Dalaran", ru = "Даларан" },
            how = "drop",
            note = { de = "Alternative: Kral von Razorfen.", en = "Alternative from Razorfen Kraul.", fr = "Alternative : Kraal de Tranchebauge.", es = "Alternativa de Horado Rajacieno.", pt = "Alternativa de Urzal dos Tuscos.", ru = "Альтернатива из «Лабиринты Иглошкурых»." }
          },
          {
            slot = "SHOULDER",
            item = 14201,
            alt = { 7684 },
            how = "world",
            note = { de = "Zufallswerte: nach dem vollen Namen mit Schattenschaden suchen. Alternative: Scharlachrotes Kloster.", en = "Random stats: look for the full name with Shadow damage. Alternative from Scarlet Monastery.", fr = "Caractéristiques aléatoires : cherchez le nom complet avec dégâts d’Ombre. Alternative : Monastère écarlate.", es = "Atributos aleatorios: busca el nombre completo con daño de Sombras. Alternativa de Monasterio Escarlata.", pt = "Atributos aleatórios: procure o nome completo com dano de Sombra. Alternativa de Monastério Escarlate.", ru = "Случайные характеристики: ищите полное название с уроном от тьмы. Альтернатива из «Монастырь Алого ордена»." }
          },
          {
            slot = "BACK",
            item = 7436,
            alt = { 277206 },
            how = "world",
            note = { de = "Zufallswerte: nach dem vollen Namen mit Schattenschaden suchen. Alternative: Quest im Alteracgebirge.", en = "Random stats: look for the full name with Shadow damage. Alternative: a quest in Alterac Mountains.", fr = "Caractéristiques aléatoires : cherchez le nom complet avec dégâts d’Ombre. Alternative : une quête dans Montagnes d'Alterac.", es = "Atributos aleatorios: busca el nombre completo con daño de Sombras. Alternativa: una misión en Montañas de Alterac.", pt = "Atributos aleatórios: procure o nome completo com dano de Sombra. Alternativa: uma missão em Montanhas de Alterac.", ru = "Случайные характеристики: ищите полное название с уроном от тьмы. Альтернатива: задание в «Альтеракские горы»." }
          },
          {
            slot = "CHEST",
            item = 7353,
            alt = { 15455 },
            how = "world",
            note = { de = "Zufallswerte: nach dem vollen Namen mit Schattenschaden suchen. Alternative: Allianz-Quest ab 30.", en = "Random stats: look for the full name with Shadow damage. Alternative: Alliance quest from 30.", fr = "Caractéristiques aléatoires : cherchez le nom complet avec dégâts d’Ombre. Alternative : quête de l’Alliance dès 30.", es = "Atributos aleatorios: busca el nombre completo con daño de Sombras. Alternativa: misión de la Alianza desde el 30.", pt = "Atributos aleatórios: procure o nome completo com dano de Sombra. Alternativa: missão da Aliança a partir do 30.", ru = "Случайные характеристики: ищите полное название с уроном от тьмы. Альтернатива: задание Альянса с 30-го." }
          },
          {
            slot = "WRIST",
            item = 4744,
            alt = { 9448 },
            place = { de = "Arathihochland", en = "Arathi Highlands", fr = "Hautes-terres Arathies", es = "Tierras Altas de Arathi", pt = "Planalto Arathi", ru = "Нагорье Арати" },
            how = "quest",
            note = { de = "Allianz-Quest ab 30. Alternative: Gnomeregan.", en = "Alliance quest from 30. Alternative from Gnomeregan.", fr = "Quête de l’Alliance dès 30. Alternative : Gnomeregan.", es = "Misión de la Alianza desde el 30. Alternativa de Gnomeregan.", pt = "Missão da Aliança a partir do 30. Alternativa de Gnomeregan.", ru = "Задание Альянса с 30-го. Альтернатива из «Гномреган»." }
          },
          {
            slot = "HANDS",
            item = 14211,
            alt = { 7047 },
            how = "world",
            note = { de = "Zufallswerte: nach dem vollen Namen mit Schattenschaden suchen. Alternative: Schneiderei.", en = "Random stats: look for the full name with Shadow damage. Alternative: Tailoring.", fr = "Caractéristiques aléatoires : cherchez le nom complet avec dégâts d’Ombre. Alternative : Couture.", es = "Atributos aleatorios: busca el nombre completo con daño de Sombras. Alternativa: Sastrería.", pt = "Atributos aleatórios: procure o nome completo com dano de Sombra. Alternativa: Alfaiataria.", ru = "Случайные характеристики: ищите полное название с уроном от тьмы. Альтернатива: портняжное дело." }
          },
          {
            slot = "WAIST",
            item = 16975,
            alt = { 6392 },
            how = "quest",
            note = { de = "Horde-Quest ab 22. Alternative: Burg Shadowfang.", en = "Horde quest from 22. Alternative from Shadowfang Keep.", fr = "Quête de la Horde dès 22. Alternative : Donjon d'Ombrecroc.", es = "Misión de la Horda desde el 22. Alternativa de Castillo de Colmillo Oscuro.", pt = "Missão da Horda a partir do 22. Alternativa de Bastilha da Presa Negra.", ru = "Задание Орды с 22-го. Альтернатива из «Крепость Темного Клыка»." }
          },
          {
            slot = "LEGS",
            item = 7709,
            alt = { 14203 },
            place = { de = "Scharlachrotes Kloster", en = "Scarlet Monastery", fr = "Monastère écarlate", es = "Monasterio Escarlata", pt = "Monastério Escarlate", ru = "Монастырь Алого ордена" },
            how = "drop"
          },
          {
            slot = "FEET",
            item = 254007,
            alt = { 279843, 4320 },
            how = "craft",
            note = { de = "Schneiderei, nur für den Hersteller, ab 30. Alternativen: Horde-Dungeonquest in Dalaran und Schneiderei.", en = "Tailoring, maker only, from 30. Alternatives: a Horde dungeon quest in City of Dalaran and Tailoring.", fr = "Couture, réservée à l’artisan, dès 30. Alternatives : quête de donjon de la Horde à Cité de Dalaran et Couture.", es = "Sastrería, solo para quien la fabrica, desde el 30. Alternativas: misión de mazmorra de la Horda en Ciudad de Dalaran y Sastrería.", pt = "Alfaiataria, só para quem fabrica, a partir do 30. Alternativas: missão de masmorra da Horda em Dalaran e Alfaiataria.", ru = "Портняжное дело, только для изготовителя, с 30-го. Альтернативы: задание Орды в подземелье «Даларан» и портняжное дело." }
          },
          {
            slot = "FINGER",
            item = 281635,
            how = "quest",
            note = { de = "Für 20 Bibliotheksbücher; keine Stufenanforderung.", en = "For 20 library books; no level requirement.", fr = "Contre 20 livres de bibliothèque ; aucun niveau requis.", es = "A cambio de 20 libros de biblioteca; sin nivel requerido.", pt = "Em troca de 20 livros de biblioteca; sem nível exigido.", ru = "За 20 библиотечных книг; без требования к уровню." }
          },
          {
            slot = "FINGER",
            item = 2043,
            alt = { 9622 },
            how = "quest",
            note = { de = "Allianz-Quest ab 22. Alternative aus einer Quest ab 30.", en = "Alliance quest from 22. Alternative from a quest from 30.", fr = "Quête de l’Alliance dès 22. Alternative : une quête dès 30.", es = "Misión de la Alianza desde el 22. Alternativa de una misión desde el 30.", pt = "Missão da Aliança a partir do 22. Alternativa de uma missão a partir do 30.", ru = "Задание Альянса с 22-го. Альтернатива за задание с 30-го." }
          },
          {
            slot = "TRINKET",
            item = 4381,
            how = "craft",
            note = { de = "Ingenieurskunst 140.", en = "Engineering 140.", fr = "Ingénierie 140.", es = "Ingeniería 140.", pt = "Engenharia 140.", ru = "Инженерное дело 140." }
          },
          {
            slot = "TRINKET",
            item = 3456,
            place = { de = "Scharlachrotes Kloster", en = "Scarlet Monastery", fr = "Monastère écarlate", es = "Monasterio Escarlata", pt = "Monastério Escarlate", ru = "Монастырь Алого ордена" },
            how = "drop"
          },
          {
            slot = "TWOHAND",
            item = 281312,
            alt = { 273040, 9452 },
            place = { de = "Sumpfland", en = "Wetlands", fr = "Les Paluns", es = "Los Humedales", pt = "Pantanal", ru = "Болотина" },
            how = "quest",
            note = { de = "Allianz-Elitequest für Gruppen, ab 24. Statt Waffe und Nebenhand.", en = "Alliance elite quest for groups, from 24. Instead of weapon and off-hand.", fr = "Quête élite de l’Alliance pour groupes, dès 24. À la place de l’arme et de la main gauche.", es = "Misión élite de la Alianza para grupos, desde el 24. En lugar de arma y mano izquierda.", pt = "Missão de elite da Aliança para grupos, a partir do 24. No lugar de arma e mão secundária.", ru = "Элитное задание Альянса для группы, с 24-го. Вместо оружия и левой руки." }
          },
          {
            slot = "MAINHAND",
            item = 6691,
            place = { de = "Kral von Razorfen", en = "Razorfen Kraul", fr = "Kraal de Tranchebauge", es = "Horado Rajacieno", pt = "Urzal dos Tuscos", ru = "Лабиринты Иглошкурых" },
            how = "drop",
            note = { de = "Zusammen mit der Kugel aus der Klassenquest (Stufe 20).", en = "Together with the orb from the class quest (level 20).", fr = "Avec l’orbe de la quête de classe (niveau 20).", es = "Junto al orbe de la misión de clase (nivel 20).", pt = "Junto com o orbe da missão de classe (nível 20).", ru = "Вместе со сферой из классового задания (20-й уровень)." }
          },
          {
            slot = "RANGED",
            item = 270084,
            alt = { 5249 },
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "quest",
            note = { de = "Der Gegner der Quest ist ein Elite der Stufe 43, auf 30 sehr schwer. Alternative: Allianz-Quest ab 30.", en = "The quest’s target is a level 43 elite, very hard at 30. Alternative: Alliance quest from 30.", fr = "La cible de la quête est un élite de niveau 43, très difficile au niveau 30. Alternative : quête de l’Alliance dès 30.", es = "El objetivo de la misión es un élite de nivel 43, muy difícil en el 30. Alternativa: misión de la Alianza desde el 30.", pt = "O alvo da missão é um elite de nível 43, muito difícil no 30. Alternativa: missão da Aliança a partir do 30.", ru = "Цель задания — элитный противник 43-го уровня, на 30-м очень трудно. Альтернатива: задание Альянса с 30-го." }
          }
        }
      },
      {
        level = 35,
        title = { de = "Leveln ab Stufe 35", en = "Levelling from level 35", fr = "Montée de niveau dès le niveau 35", es = "Subida desde el nivel 35", pt = "Subida a partir do nível 35", ru = "Прокачка с 35-го уровня" },
        items = {
          {
            slot = "RANGED",
            item = 7708,
            alt = { 249144, 249234, 249232 },
            place = { de = "Scharlachrotes Kloster", en = "Scarlet Monastery", fr = "Monastère écarlate", es = "Monasterio Escarlata", pt = "Monastério Escarlate", ru = "Монастырь Алого ордена" },
            how = "drop",
            note = { de = "Ab 30. Alternativen aus der Verzauberkunst (ab 37, 43 und 49).", en = "From 30. Alternatives from Enchanting (from 37, 43 and 49).", fr = "Dès 30. Alternatives : Enchantement (dès 37, 43 et 49).", es = "Desde el 30. Alternativas de Encantamiento (desde 37, 43 y 49).", pt = "A partir do 30. Alternativas de Encantamento (a partir de 37, 43 e 49).", ru = "С 30-го. Альтернативы от наложения чар (с 37, 43 и 49)." }
          },
          {
            slot = "TWOHAND",
            item = 7713,
            alt = { 271803, 18082 },
            place = { de = "Scharlachrotes Kloster", en = "Scarlet Monastery", fr = "Monastère écarlate", es = "Monasterio Escarlata", pt = "Monastério Escarlate", ru = "Монастырь Алого ордена" },
            how = "drop",
            note = { de = "Ab 34. Alternativen: Desolace (35) und Zul'Farrak (43).", en = "From 34. Alternatives from Desolace (35) and Zul'Farrak (43).", fr = "Dès 34. Alternatives : Désolace (35) et Zul'Farrak (43).", es = "Desde el 34. Alternativas de Desolace (35) y Zul'Farrak (43).", pt = "A partir do 34. Alternativas de Desolação (35) e Zul'Farrak (43).", ru = "С 34-го. Альтернативы из «Пустоши» (35) и «Зул'Фаррак» (43)." }
          },
          {
            slot = "CHEST",
            item = 6900,
            how = "quest",
            note = { de = "Klassenquest ab 31; ob sie in Forever spielbar ist, ist noch zu prüfen.", en = "Class quest from 31; whether it can be done in Forever is still to verify.", fr = "Quête de classe dès 31 ; reste à vérifier si elle est faisable dans Forever.", es = "Misión de clase desde el 31; está por comprobar si se puede hacer en Forever.", pt = "Missão de classe a partir do 31; ainda falta verificar se dá para fazer no Forever.", ru = "Классовое задание с 31-го; выполнимо ли оно в Forever, требует проверки." }
          },
          {
            slot = "HOLDABLE",
            item = 15108,
            alt = { 15107 },
            how = "quest",
            note = { de = "Klassenquest ab 35, am Ende Wahl zwischen Kugel und Stab; ob sie in Forever spielbar ist, ist noch zu prüfen.", en = "Class quest from 35, ending with a choice of orb or staff; whether it can be done in Forever is still to verify.", fr = "Quête de classe dès 35, avec au bout le choix entre orbe et bâton ; reste à vérifier si elle est faisable dans Forever.", es = "Misión de clase desde el 35, al final eliges entre orbe y bastón; está por comprobar si se puede hacer en Forever.", pt = "Missão de classe a partir do 35, no fim você escolhe entre orbe e cajado; ainda falta verificar se dá para fazer no Forever.", ru = "Классовое задание с 35-го, в конце выбор между сферой и посохом; выполнимо ли оно в Forever, требует проверки." }
          }
        }
      },
      {
        level = 50,
        title = { de = "Leveln ab Stufe 50", en = "Levelling from level 50", fr = "Montée de niveau dès le niveau 50", es = "Subida desde el nivel 50", pt = "Subida a partir do nível 50", ru = "Прокачка с 50-го уровня" },
        items = {
          {
            slot = "TWOHAND",
            item = 20536,
            alt = { 280023, 873 },
            place = { de = "Teufelswald", en = "Felwood", fr = "Gangrebois (Felwood)", es = "Frondavil", pt = "Selva Maleva", ru = "Оскверненный лес" },
            how = "quest",
            note = { de = "Klassenquest ab 50, letzter Schritt mit Federn aus Versunkener Tempel. Alternativen: Die Terrasse des Formers (58) und ein Weltfund.", en = "Class quest from 50, last step with feathers from Sunken Temple. Alternatives from The Shaper's Terrace (58) and as a world drop.", fr = "Quête de classe dès 50, dernière étape avec des plumes de Temple englouti. Alternatives : La terrasse du Façonneur (58) et butin dans le monde.", es = "Misión de clase desde el 50, último paso con plumas de Templo Sumergido. Alternativas de El Bancal del Creador (58) y como botín del mundo.", pt = "Missão de classe a partir do 50, última etapa com penas de Templo Submerso. Alternativas de O Terraço do Moldador (58) e como saque do mundo.", ru = "Классовое задание с 50-го, последний шаг с перьями из «Затонувший храм». Альтернативы из «Терраса Создателя» (58) и как добыча в мире." }
          },
          {
            slot = "RANGED",
            item = 19108,
            alt = { 249237, 279246 },
            how = "quest",
            note = { de = "Questbelohnung im Alteractal, ab 51. Alternativen aus der Verzauberkunst (ab 55 und 60).", en = "Quest reward in Alterac Valley, from 51. Alternatives from Enchanting (from 55 and 60).", fr = "Récompense de quête dans la Vallée d’Alterac, dès 51. Alternatives : Enchantement (dès 55 et 60).", es = "Recompensa de misión en el Valle de Alterac, desde el 51. Alternativas de Encantamiento (desde 55 y 60).", pt = "Recompensa de missão no Vale Alterac, a partir do 51. Alternativas de Encantamento (a partir de 55 e 60).", ru = "Награда за задание в Альтеракской долине, с 51-го. Альтернативы от наложения чар (с 55 и 60)." }
          },
          {
            slot = "TRINKET",
            item = 20534,
            place = { de = "Teufelswald", en = "Felwood", fr = "Gangrebois (Felwood)", es = "Frondavil", pt = "Selva Maleva", ru = "Оскверненный лес" },
            how = "quest",
            note = { de = "Andere Wahl aus derselben Quest wie der Stab, nur eins von beiden.", en = "The other choice from the same quest as the staff; you get only one.", fr = "L’autre choix de la même quête que le bâton ; un seul des deux.", es = "La otra opción de la misma misión que el bastón; solo una de las dos.", pt = "A outra escolha da mesma missão do cajado; só uma das duas.", ru = "Другой вариант награды того же задания, что и посох; только что-то одно." }
          }
        }
      },
      {
        level = 60,
        title = { de = "Vor dem Schlachtzug (Stufe 60)", en = "Pre-raid (level 60)", fr = "Avant le raid (niveau 60)", es = "Antes de la banda (nivel 60)", pt = "Antes da raide (nível 60)", ru = "До рейда (уровень 60)" },
        items = {
          {
            slot = "HEAD",
            item = 10250,
            alt = { 22267, 14111 },
            how = "world",
            note = { de = "Zufallswerte: nach dem vollen Namen mit Schattenschaden suchen. Alternativen: Blackrockspitze und Schneiderei.", en = "Random stats: look for the full name with Shadow damage. Alternatives from Blackrock Spire and Tailoring.", fr = "Caractéristiques aléatoires : cherchez le nom complet avec dégâts d’Ombre. Alternatives : Pic Rochenoire et Couture.", es = "Atributos aleatorios: busca el nombre completo con daño de Sombras. Alternativas de Cumbre de Roca Negra y Sastrería.", pt = "Atributos aleatórios: procure o nome completo com dano de Sombra. Alternativas de Pico da Rocha Negra e Alfaiataria.", ru = "Случайные характеристики: ищите полное название с уроном от тьмы. Альтернативы из «Вершина Черной горы» и от портняжного дела." }
          },
          {
            slot = "NECK",
            item = 18691,
            alt = { 22149 },
            place = { de = "Scholomance", en = "Scholomance", fr = "Scholomance", es = "Scholomance", pt = "Scolomântia", ru = "Некроситет" },
            how = "drop",
            note = { de = "Alternative: Dungeonquest in Düsterbruch, ab 58.", en = "Alternative: a dungeon quest in Dire Maul, from 58.", fr = "Alternative : une quête de donjon à Hache-tripes, dès 58.", es = "Alternativa: una misión de mazmorra en La Masacre, desde el 58.", pt = "Alternativa: uma missão de masmorra em Gládio Cruel, a partir do 58.", ru = "Альтернатива: задание в подземелье «Забытый Город», с 58-го." }
          },
          {
            slot = "SHOULDER",
            item = 10253,
            alt = { 14112 },
            how = "world",
            note = { de = "Zufallswerte: nach dem vollen Namen mit Schattenschaden suchen. Alternative: Schneiderei.", en = "Random stats: look for the full name with Shadow damage. Alternative: Tailoring.", fr = "Caractéristiques aléatoires : cherchez le nom complet avec dégâts d’Ombre. Alternative : Couture.", es = "Atributos aleatorios: busca el nombre completo con daño de Sombras. Alternativa: Sastrería.", pt = "Atributos aleatórios: procure o nome completo com dano de Sombra. Alternativa: Alfaiataria.", ru = "Случайные характеристики: ищите полное название с уроном от тьмы. Альтернатива: портняжное дело." }
          },
          {
            slot = "BACK",
            item = 10249,
            alt = { 272411 },
            how = "world",
            note = { de = "Zufallswerte: nach dem vollen Namen mit Schattenschaden suchen. Alternative für 75 Angelaufener Real aus Undermine im Schlingendorntal.", en = "Random stats: look for the full name with Shadow damage. Alternative for 75 Tarnished Undermine Real in Stranglethorn Vale.", fr = "Caractéristiques aléatoires : cherchez le nom complet avec dégâts d’Ombre. Alternative contre 75 Réal de Terremine terni à Vallée de Strangleronce.", es = "Atributos aleatorios: busca el nombre completo con daño de Sombras. Alternativa por 75 Real deslustrado de Minahonda en Vega de Tuercespina.", pt = "Atributos aleatórios: procure o nome completo com dano de Sombra. Alternativa por 75 Real da Inframina Desgastado em Selva do Espinhaço.", ru = "Случайные характеристики: ищите полное название с уроном от тьмы. Альтернатива за 75 шт. «Потускневший реал Нижней шахты» в «Тернистая долина»." }
          },
          {
            slot = "CHEST",
            item = 14153,
            alt = { 14136 },
            how = "craft",
            note = { de = "Schneiderei, nur für den Hersteller; das Rezept stammt aus Scholomance. Alternative: Schneiderei.", en = "Tailoring, maker only; the pattern comes from Scholomance. Alternative: Tailoring.", fr = "Couture, réservée à l’artisan ; le patron vient de Scholomance. Alternative : Couture.", es = "Sastrería, solo para quien la fabrica; el patrón sale de Scholomance. Alternativa: Sastrería.", pt = "Alfaiataria, só para quem fabrica; o molde vem de Scolomântia. Alternativa: Alfaiataria.", ru = "Портняжное дело, только для изготовителя; выкройка из «Некроситет». Альтернатива: портняжное дело." }
          },
          {
            slot = "WRIST",
            item = 13409,
            alt = { 254123 },
            place = { de = "Stratholme", en = "Stratholme", fr = "Stratholme", es = "Stratholme", pt = "Stratholme", ru = "Стратхольм" },
            how = "drop",
            note = { de = "Zufallswerte: nach dem vollen Namen mit Schattenschaden suchen. Alternative: Schneiderei.", en = "Random stats: look for the full name with Shadow damage. Alternative: Tailoring.", fr = "Caractéristiques aléatoires : cherchez le nom complet avec dégâts d’Ombre. Alternative : Couture.", es = "Atributos aleatorios: busca el nombre completo con daño de Sombras. Alternativa: Sastrería.", pt = "Atributos aleatórios: procure o nome completo com dano de Sombra. Alternativa: Alfaiataria.", ru = "Случайные характеристики: ищите полное название с уроном от тьмы. Альтернатива: портняжное дело." }
          },
          {
            slot = "HANDS",
            item = 18407,
            alt = { 10251 },
            how = "craft",
            note = { de = "Schneiderei.", en = "Tailoring.", fr = "Couture.", es = "Sastrería.", pt = "Alfaiataria.", ru = "Портняжное дело." }
          },
          {
            slot = "WAIST",
            item = 18405,
            alt = { 12083 },
            how = "craft",
            note = { de = "Schneiderei. Alternative: Dungeonquest in Blackrocktiefen, ab 52.", en = "Tailoring. Alternative: a dungeon quest in Blackrock Depths, from 52.", fr = "Couture. Alternative : une quête de donjon à Profondeurs de Rochenoire, dès 52.", es = "Sastrería. Alternativa: una misión de mazmorra en Profundidades de Roca Negra, desde el 52.", pt = "Alfaiataria. Alternativa: uma missão de masmorra em Abismo Rocha Negra, a partir do 52.", ru = "Портняжное дело. Альтернатива: задание в подземелье «Глубины Черной горы», с 52-го." }
          },
          {
            slot = "LEGS",
            item = 10141,
            alt = { 13170, 14107 },
            how = "world",
            note = { de = "Zufallswerte: nach dem vollen Namen mit Schattenschaden suchen. Alternativen: Blackrockspitze und Schneiderei.", en = "Random stats: look for the full name with Shadow damage. Alternatives from Blackrock Spire and Tailoring.", fr = "Caractéristiques aléatoires : cherchez le nom complet avec dégâts d’Ombre. Alternatives : Pic Rochenoire et Couture.", es = "Atributos aleatorios: busca el nombre completo con daño de Sombras. Alternativas de Cumbre de Roca Negra y Sastrería.", pt = "Atributos aleatórios: procure o nome completo com dano de Sombra. Alternativas de Pico da Rocha Negra e Alfaiataria.", ru = "Случайные характеристики: ищите полное название с уроном от тьмы. Альтернативы из «Вершина Черной горы» и от портняжного дела." }
          },
          {
            slot = "FEET",
            item = 10247,
            alt = { 11822 },
            how = "world",
            note = { de = "Zufallswerte: nach dem vollen Namen mit Schattenschaden suchen. Alternative: Blackrocktiefen.", en = "Random stats: look for the full name with Shadow damage. Alternative from Blackrock Depths.", fr = "Caractéristiques aléatoires : cherchez le nom complet avec dégâts d’Ombre. Alternative : Profondeurs de Rochenoire.", es = "Atributos aleatorios: busca el nombre completo con daño de Sombras. Alternativa de Profundidades de Roca Negra.", pt = "Atributos aleatórios: procure o nome completo com dano de Sombra. Alternativa de Abismo Rocha Negra.", ru = "Случайные характеристики: ищите полное название с уроном от тьмы. Альтернатива из «Глубины Черной горы»." }
          },
          {
            slot = "FINGER",
            item = 862,
            place = { de = "Zul'Farrak", en = "Zul'Farrak", fr = "Zul'Farrak", es = "Zul'Farrak", pt = "Zul'Farrak", ru = "Зул'Фаррак" },
            how = "drop",
            note = { de = "Zufallswerte: nach dem vollen Namen mit Schattenschaden suchen.", en = "Random stats: look for the full name with Shadow damage.", fr = "Caractéristiques aléatoires : cherchez le nom complet avec dégâts d’Ombre.", es = "Atributos aleatorios: busca el nombre completo con daño de Sombras.", pt = "Atributos aleatórios: procure o nome completo com dano de Sombra.", ru = "Случайные характеристики: ищите полное название с уроном от тьмы." }
          },
          {
            slot = "FINGER",
            item = 12543,
            alt = { 12545 },
            place = { de = "Blackrocktiefen", en = "Blackrock Depths", fr = "Profondeurs de Rochenoire", es = "Profundidades de Roca Negra", pt = "Abismo Rocha Negra", ru = "Глубины Черной горы" },
            how = "quest",
            note = { de = "Allianz-Quest; die Horde bekommt die Alternative.", en = "Alliance quest; the Horde gets the alternative.", fr = "Quête de l’Alliance ; la Horde obtient l’alternative.", es = "Misión de la Alianza; la Horda obtiene la alternativa.", pt = "Missão da Aliança; a Horda recebe a alternativa.", ru = "Задание Альянса; Орда получает альтернативу." }
          },
          {
            slot = "TRINKET",
            item = 18467,
            place = { de = "Düsterbruch", en = "Dire Maul", fr = "Hache-tripes", es = "La Masacre", pt = "Gládio Cruel", ru = "Забытый Город" },
            how = "quest",
            note = { de = "Dungeonquest ab 54.", en = "Dungeon quest from 54.", fr = "Quête de donjon dès 54.", es = "Misión de mazmorra desde el 54.", pt = "Missão de masmorra a partir do 54.", ru = "Задание в подземелье с 54-го." }
          },
          {
            slot = "TRINKET",
            item = 12930,
            alt = { 22268 },
            place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
            how = "drop"
          },
          {
            slot = "TWOHAND",
            item = 13937,
            alt = { 18534, 18353 },
            place = { de = "Scholomance", en = "Scholomance", fr = "Scholomance", es = "Scholomance", pt = "Scolomântia", ru = "Некроситет" },
            how = "drop",
            note = { de = "Statt Waffe und Nebenhand. Alternativen: Düsterbruch.", en = "Instead of weapon and off-hand. Alternatives from Dire Maul.", fr = "À la place de l’arme et de la main gauche. Alternatives : Hache-tripes.", es = "En lugar de arma y mano izquierda. Alternativas de La Masacre.", pt = "No lugar de arma e mão secundária. Alternativas de Gládio Cruel.", ru = "Вместо оружия и левой руки. Альтернативы из «Забытый Город»." }
          },
          {
            slot = "MAINHAND",
            item = 18372,
            alt = { 287034, 13964 },
            place = { de = "Düsterbruch", en = "Dire Maul", fr = "Hache-tripes", es = "La Masacre", pt = "Gládio Cruel", ru = "Забытый Город" },
            how = "drop",
            note = { de = "Alternativen: Die Schwarzschlundfeste und Scholomance.", en = "Alternatives from Blackmaw Hold and Scholomance.", fr = "Alternatives : Repaire des Noiregueules et Scholomance.", es = "Alternativas de Bastión Faucenegra y Scholomance.", pt = "Alternativas de Gruta Bocanera e Scolomântia.", ru = "Альтернативы из «Крепость Черночревов» и «Некроситет»." }
          },
          {
            slot = "HOLDABLE",
            item = 11904,
            how = "quest",
            note = { de = "Questbelohnung ab 47.", en = "Quest reward from 47.", fr = "Récompense de quête dès 47.", es = "Recompensa de misión desde el 47.", pt = "Recompensa de missão a partir do 47.", ru = "Награда за задание с 47-го." }
          },
          {
            slot = "RANGED",
            item = 13396,
            alt = { 13938 },
            place = { de = "Stratholme", en = "Stratholme", fr = "Stratholme", es = "Stratholme", pt = "Stratholme", ru = "Стратхольм" },
            how = "drop",
            note = { de = "Alternative: Scholomance.", en = "Alternative from Scholomance.", fr = "Alternative : Scholomance.", es = "Alternativa de Scholomance.", pt = "Alternativa de Scolomântia.", ru = "Альтернатива из «Некроситет»." }
          }
        }
      }
    },
    sources = { "Warcraft Tavern", "Method", "Icy Veins", "ForeverChanges", "Blizzard" }
  }
})
