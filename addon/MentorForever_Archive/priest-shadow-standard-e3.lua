-- Mentor Forever: edition 3 of the built-in guide priest-shadow-standard, kept so players can stay on it.
-- Written by tools/guides/archive_guide.py from MentorForever_Priest/Guide.lua; do not edit by hand.
MentorForever.RegisterArchivedGuide({
  format = "mentor-guide",
  version = 1,
  id = "priest-shadow-standard",
  class = "PRIEST",
  title = { de = "Priester: Schatten 1–60", en = "Priest: Shadow 1–60", fr = "Prêtre : Ombre 1–60", es = "Sacerdote: Sombra 1–60", pt = "Sacerdote: Sombra 1–60", ru = "Жрец: Тьма 1–60" },
  author = "Mentor Forever",
  updated = "2026-12-08",
  game = "1.60.1.71139", -- rule W2: game version this guide is based on
  edition = 3,
  talents = {
    {
      key = "st",
      tree = 3,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Willensentzug", en = "Spirit Tap", fr = "Connexion spirituelle", es = "Transfusión de espíritu", pt = "Transfusão de Espírito", ru = "Захват духа" },
      spell = 15270,
      note = { de = "+20 % Chance pro Rang (5/5: 100 %): Nach dem Tod eines nicht grauen Gegners 15 Sek. lang +100 % Willenskraft, dabei laufen 50 % der Manaregeneration beim Zaubern weiter. Dein wichtigstes Mittel gegen Trinkpausen.", en = "+20% chance per rank (5/5: 100%): after a non-trivial enemy dies, +100% Spirit for 15 sec and 50% of your Mana regeneration continues while casting. Your main tool against drinking breaks.", fr = "+20 % de chances par rang (5/5 : 100 %) : après la mort d’un ennemi non négligeable, +100 % d’Esprit pendant 15 s et 50 % de la régénération de mana continue pendant les incantations. Votre principal remède aux pauses pour boire.", es = "+20 % de prob. por rango (5/5: 100 %): tras morir un enemigo no trivial, +100 % de Espíritu durante 15 s y el 50 % de la regeneración de maná sigue al lanzar. Tu mejor arma contra las pausas para beber.", pt = "+20% de chance por grau (5/5: 100%): após a morte de um inimigo não trivial, +100% de Espírito por 15 s e 50% da regeneração de mana continua ao lançar. Sua principal arma contra pausas para beber.", ru = "+20% шанса за ранг (5/5: 100%): после смерти не серого противника +100% к духу на 15 сек., и 50% восполнения маны продолжается во время применения. Главное средство против перерывов на питье." }
    },
    {
      key = "iswp",
      tree = 3,
      row = 2,
      col = 3,
      max = 2,
      name = { de = "Verbessertes Schattenwort: Schmerz", en = "Improved Shadow Word: Pain", fr = "Mot de l'ombre : Douleur amélioré", es = "Palabra de las Sombras: dolor mejorada", pt = "Palavra Sombria Aprimorada: Dor", ru = "Улучшенное слово Тьмы: Боль" },
      spell = 15275,
      note = { de = "+3 Sek. Dauer pro Rang für Schattenwort: Schmerz (2/2: 24 statt 18 Sek.). Mehr Schaden für dasselbe Mana.", en = "+3 sec duration per rank for Shadow Word: Pain (2/2: 24 instead of 18 sec). More damage for the same Mana.", fr = "+3 s de durée par rang pour Mot de l'ombre : Douleur (2/2 : 24 s au lieu de 18). Plus de dégâts pour le même mana.", es = "+3 s de duración por rango para Palabra de las Sombras: Dolor (2/2: 24 s en vez de 18). Más daño por el mismo maná.", pt = "+3 s de duração por grau para Palavra Sombria: Dor (2/2: 24 s em vez de 18). Mais dano pelo mesmo mana.", ru = "+3 сек. длительности «Слово Тьмы: Боль» за ранг (2/2: 24 вместо 18 сек.). Больше урона за ту же ману." }
    },
    {
      key = "sf",
      tree = 3,
      row = 1,
      col = 1,
      max = 5,
      name = { de = "Schattenfokus", en = "Shadow Focus", fr = "Focalisation de l'ombre", es = "Enfoque de las Sombras", pt = "Concentração Sombria", ru = "Средоточие Тьмы" },
      spell = 15260,
      note = { de = "+1 % Trefferchance mit Schattenzaubern pro Rang (hier 4/5: +4 %). Weniger verfehlte Zauber, auch gegen höherstufige Gegner.", en = "+1% hit chance with Shadow spells per rank (4/5 here: +4%). Fewer misses, also against higher-level enemies.", fr = "+1 % de chances de toucher avec les sorts d’Ombre par rang (ici 4/5 : +4 %). Moins de sorts ratés, même contre des ennemis de plus haut niveau.", es = "+1 % de prob. de golpe con hechizos de Sombras por rango (aquí 4/5: +4 %). Menos fallos, también contra enemigos de más nivel.", pt = "+1% de chance de acerto com feitiços de Sombra por grau (aqui 4/5: +4%). Menos erros, também contra inimigos de nível maior.", ru = "+1% к меткости заклинаний тьмы за ранг (здесь 4/5: +4%). Меньше промахов, в том числе по противникам выше уровнем." }
    },
    {
      key = "mf",
      tree = 3,
      row = 3,
      col = 3,
      max = 1,
      name = { de = "Gedankenschinden", en = "Mind Flay", fr = "Fouet mental", es = "Despelleje mental", pt = "Açoite Mental", ru = "Пытка разума" },
      spell = 15407,
      note = { de = "Kanalisierter Schattenschaden über 3 Sek., verlangsamt das Ziel um 50 %. Ab 20 dein Füllzauber statt Heilige Pein.", en = "Channelled Shadow damage over 3 sec that slows the target by 50%. From 20 your filler instead of Smite.", fr = "Dégâts d’Ombre canalisés sur 3 s, ralentit la cible de 50 %. Dès 20, votre sort de remplissage à la place de Châtiment.", es = "Daño de Sombras canalizado durante 3 s que ralentiza al objetivo un 50 %. Desde el 20 tu relleno en lugar de Acometida.", pt = "Dano de Sombra canalizado por 3 s que deixa o alvo 50% mais lento. A partir do 20, seu preenchimento no lugar de Punição.", ru = "Поддерживаемый урон от тьмы за 3 сек., замедляет цель на 50%. С 20-го основное заклинание вместо «Кара»." }
    },
    {
      key = "imf",
      tree = 3,
      row = 3,
      col = 4,
      max = 2,
      name = { de = "Verbessertes Gedankenschinden", en = "Improved Mind Flay", fr = "Fouet mental amélioré", es = "Tortura mental mejorada", pt = "Açoite Mental Aprimorado", ru = "Улучшенная пытка разума" },
      spell = 1225139,
      note = { de = "Jeder Schadenstick von Gedankenschinden trifft pro Rang um 10 % stärker als der vorige (2/2: +20 %). Lass Gedankenschinden immer voll durchlaufen.", en = "Each damage tick of Mind Flay hits 10% harder per rank than the one before (2/2: +20%). Always let Mind Flay run to the end.", fr = "Chaque tick de Fouet mental inflige 10 % de plus par rang que le précédent (2/2 : +20 %). Laissez toujours Fouet mental aller jusqu’au bout.", es = "Cada tic de Despelleje mental golpea un 10 % más por rango que el anterior (2/2: +20 %). Deja siempre que Despelleje mental termine.", pt = "Cada pulso de Açoite Mental causa 10% a mais por grau que o anterior (2/2: +20%). Deixe Açoite Mental sempre ir até o fim.", ru = "Каждый тик «Пытка разума» за ранг сильнее предыдущего на 10% (2/2: +20%). Всегда доводите «Пытка разума» до конца." }
    },
    {
      key = "sr",
      tree = 3,
      row = 2,
      col = 4,
      max = 2,
      name = { de = "Schattenreichweite", en = "Shadow Reach", fr = "Allonge de l'Ombre", es = "Alcance de las Sombras", pt = "Alcance Sombrio", ru = "Предел Тьмы" },
      spell = 17322,
      note = { de = "+10 % Reichweite der offensiven Schattenzauber pro Rang (2/2: +20 %). Du ziehst Gegner aus größerer Entfernung und hast mehr Zeit, bevor sie dich erreichen.", en = "+10% range of offensive Shadow spells per rank (2/2: +20%). You pull from further away and get more time before enemies reach you.", fr = "+10 % de portée des sorts d’Ombre offensifs par rang (2/2 : +20 %). Vous engagez de plus loin et gagnez du temps avant le contact.", es = "+10 % de alcance de los hechizos ofensivos de Sombras por rango (2/2: +20 %). Atraes desde más lejos y ganas tiempo antes del contacto.", pt = "+10% de alcance dos feitiços ofensivos de Sombra por grau (2/2: +20%). Você puxa de mais longe e ganha tempo antes do contato.", ru = "+10% к дальности атакующих заклинаний тьмы за ранг (2/2: +20%). Вы начинаете бой издалека и выигрываете время." }
    },
    {
      key = "ve",
      tree = 3,
      row = 4,
      col = 2,
      max = 1,
      name = { de = "Vampirumarmung", en = "Vampiric Embrace", fr = "Etreinte vampirique", es = "Unirse a vampírica", pt = "Abraço Vampírico", ru = "Объятия вампира" },
      spell = 15286,
      note = { de = "30 Sek. auf dem Ziel: Deine Gruppe wird um 10 % deines Schattenschadens geheilt, du selbst doppelt so stark. Stirbt das Ziel, löst das Willensentzug aus. 30 Sek. Abklingzeit.", en = "30 sec on the target: your party is healed for 10% of your Shadow damage, you twice as much. If the target dies, it triggers Spirit Tap. 30 sec cooldown.", fr = "30 s sur la cible : votre groupe est soigné de 10 % de vos dégâts d’Ombre, vous deux fois plus. Si la cible meurt, cela déclenche Connexion spirituelle. Recharge de 30 s.", es = "30 s sobre el objetivo: tu grupo se sana un 10 % de tu daño de Sombras, tú el doble. Si el objetivo muere, activa Transfusión de espíritu. 30 s de reutilización.", pt = "30 s no alvo: seu grupo é curado em 10% do seu dano de Sombra, você em dobro. Se o alvo morrer, ativa Transfusão de Espírito. Recarga de 30 s.", ru = "30 сек. на цели: группа исцеляется на 10% вашего урона от тьмы, вы — вдвое больше. Смерть цели запускает «Захват духа». Восстановление 30 сек." }
    },
    {
      key = "sw",
      tree = 3,
      row = 4,
      col = 3,
      max = 3,
      name = { de = "Schattenwirken", en = "Shadow Weaving", fr = "Tissage de l'ombre", es = "Tejido de las Sombras", pt = "Trama Sombria", ru = "Плетение Тьмы" },
      spell = 15257,
      note = { de = "33 % Chance pro Rang (3/3: 100 %), dass deine Schattenzauber den Schattenschaden, den das Ziel von dir erleidet, 15 Sek. lang um 2 % erhöhen, bis zu 5-mal (+10 %).", en = "33% chance per rank (3/3: 100%) that your Shadow spells raise the Shadow damage the target takes from you by 2% for 15 sec, stacking up to 5 times (+10%).", fr = "33 % de chances par rang (3/3 : 100 %) que vos sorts d’Ombre augmentent de 2 % les dégâts d’Ombre que la cible subit de votre part pendant 15 s, cumulable 5 fois (+10 %).", es = "33 % de prob. por rango (3/3: 100 %) de que tus hechizos de Sombras aumenten un 2 % el daño de Sombras que el objetivo recibe de ti durante 15 s, hasta 5 veces (+10 %).", pt = "33% de chance por grau (3/3: 100%) de seus feitiços de Sombra aumentarem em 2% o dano de Sombra que o alvo sofre de você por 15 s, acumulando até 5 vezes (+10%).", ru = "33% шанса за ранг (3/3: 100%), что заклинания тьмы на 15 сек. увеличат получаемый целью от вас урон от тьмы на 2%, до 5 раз (+10%)." }
    },
    {
      key = "di",
      tree = 3,
      row = 4,
      col = 1,
      max = 5,
      name = { de = "Dunkle Inspiration", en = "Dark Inspiration", fr = "Sombre inspiration", es = "Inspiración macabra", pt = "Inspiração Sombria", ru = "Темное воодушевление" },
      spell = 1326159,
      note = { de = "+3 % Willenskraft pro Rang für dich und deine Gruppe, 10 Sek. nach Gedankenschlag oder voll kanalisiertem Gedankenschinden (5/5: +15 %). Mehr Manaregeneration nebenbei.", en = "+3% Spirit per rank for you and your party for 10 sec after Mind Blast or a fully channelled Mind Flay (5/5: +15%). More Mana regeneration on the side.", fr = "+3 % d’Esprit par rang pour vous et votre groupe pendant 10 s après Attaque mentale ou un Fouet mental canalisé jusqu’au bout (5/5 : +15 %). Plus de régénération de mana.", es = "+3 % de Espíritu por rango para ti y tu grupo durante 10 s tras Explosión mental o un Despelleje mental canalizado entero (5/5: +15 %). Más regeneración de maná.", pt = "+3% de Espírito por grau para você e seu grupo por 10 s após Impacto Mental ou um Açoite Mental canalizado até o fim (5/5: +15%). Mais regeneração de mana.", ru = "+3% к духу за ранг для вас и группы на 10 сек. после «Взрыв разума» или полностью проведенного «Пытка разума» (5/5: +15%). Больше восполнения маны." }
    },
    {
      key = "dc",
      tree = 3,
      row = 5,
      col = 3,
      max = 2,
      name = { de = "Verschlingende Ansteckung", en = "Devouring Contagion", fr = "Contagion dévorante", es = "Contagio devorador", pt = "Contágio Devorador", ru = "Всепожирающее заражение" },
      spell = 1309950,
      note = { de = "-25 % Manakosten für Verschlingende Seuche pro Rang (2/2: -50 %). Stirbt das Ziel, springt die Seuche mit ihrer Restdauer auf 2 Gegner in der Nähe (2/2: 10 Meter).", en = "-25% Mana cost of Devouring Plague per rank (2/2: -50%). When the target dies, the plague jumps to 2 nearby enemies for its remaining duration (2/2: 10 yards).", fr = "-25 % de coût en mana pour Peste dévorante par rang (2/2 : -50 %). Si la cible meurt, la peste saute sur 2 ennemis proches pour sa durée restante (2/2 : 10 mètres).", es = "-25 % de coste de maná de Peste devoradora por rango (2/2: -50 %). Si el objetivo muere, la plaga salta a 2 enemigos cercanos con su duración restante (2/2: 10 m).", pt = "-25% de custo de mana de Peste Devoradora por grau (2/2: -50%). Se o alvo morrer, a praga salta para 2 inimigos próximos com a duração restante (2/2: 10 m).", ru = "-25% к стоимости «Всепожирающая чума» за ранг (2/2: -50%). Если цель умирает, чума перескакивает на 2 ближних противников на оставшееся время (2/2: 10 м)." }
    },
    {
      key = "sil",
      tree = 3,
      row = 5,
      col = 1,
      max = 1,
      name = { de = "Stille", en = "Silence", fr = "Silence", es = "Silencio", pt = "Silêncio", ru = "Молчание" },
      spell = 15487,
      note = { de = "Bringt das Ziel 5 Sek. zum Schweigen und unterbricht seinen Zauber; 45 Sek. Abklingzeit. Gegen heilende und zaubernde Gegner; öffnet zugleich Reihe 6.", en = "Silences the target for 5 sec and interrupts its cast; 45 sec cooldown. For healing and casting enemies; also opens row 6.", fr = "Réduit la cible au silence 5 s et interrompt son sort ; recharge de 45 s. Contre les soigneurs et lanceurs de sorts ; ouvre aussi la rangée 6.", es = "Silencia al objetivo 5 s e interrumpe su hechizo; 45 s de reutilización. Contra sanadores y lanzadores; además abre la fila 6.", pt = "Silencia o alvo por 5 s e interrompe o feitiço; recarga de 45 s. Contra inimigos que curam ou lançam feitiços; também abre a linha 6.", ru = "Безмолвие цели на 5 сек. с прерыванием заклинания; восстановление 45 сек. Против лекарей и заклинателей; заодно открывает 6-й ряд." }
    },
    {
      key = "dark",
      tree = 3,
      row = 6,
      col = 3,
      max = 5,
      name = { de = "Dunkelheit", en = "Darkness", fr = "Ténèbres", es = "Oscuridad", pt = "Trevas", ru = "Мрак" },
      spell = 15259,
      note = { de = "+2 % Schattenschaden pro Rang (5/5: +10 %).", en = "+2% Shadow damage per rank (5/5: +10%).", fr = "+2 % de dégâts d’Ombre par rang (5/5 : +10 %).", es = "+2 % de daño de Sombras por rango (5/5: +10 %).", pt = "+2% de dano de Sombra por grau (5/5: +10%).", ru = "+2% к урону от тьмы за ранг (5/5: +10%)." }
    },
    {
      key = "sform",
      tree = 3,
      row = 7,
      col = 2,
      max = 1,
      name = { de = "Schattengestalt", en = "Shadowform", fr = "Forme d'Ombre", es = "Forma de las Sombras", pt = "Forma de Sombra", ru = "Облик Тьмы" },
      spell = 15473,
      note = { de = "+10 % Schattenschaden, -50 % Manakosten aller Schattenzauber, +100 % kritischer Schadensbonus für Schattenzauber, -15 % erlittener körperlicher Schaden. In der Form kannst du nicht heilen.", en = "+10% Shadow damage, -50% Mana cost of all Shadow spells, +100% critical damage bonus for Shadow spells, -15% Physical damage taken. You cannot heal in this form.", fr = "+10 % de dégâts d’Ombre, -50 % de coût en mana des sorts d’Ombre, +100 % de bonus aux dégâts critiques des sorts d’Ombre, -15 % de dégâts physiques subis. Pas de soins sous cette forme.", es = "+10 % de daño de Sombras, -50 % de coste de maná de los hechizos de Sombras, +100 % de bonificación al daño crítico de Sombras, -15 % de daño físico recibido. En esta forma no puedes sanar.", pt = "+10% de dano de Sombra, -50% de custo de mana dos feitiços de Sombra, +100% de bônus de dano crítico de Sombra, -15% de dano físico sofrido. Nessa forma você não pode curar.", ru = "+10% к урону от тьмы, -50% к стоимости заклинаний тьмы, +100% к бонусу крит. урона заклинаний тьмы, -15% получаемого физического урона. В этом облике лечить нельзя." }
    },
    {
      key = "ws",
      tree = 1,
      row = 1,
      col = 2,
      max = 2,
      name = { de = "Zauberstab-Spezialisierung", en = "Wand Specialization", fr = "Spécialisation Baguette", es = "Especialización en varitas", pt = "Especialização em Varinha", ru = "Специализация на жезлах" },
      spell = 14524,
      note = { de = "+13 % / +25 % Zauberstabschaden (2/2: +25 %). Zauberstäbe gewinnen in Forever nichts mehr aus Zauberschaden, das Talent ist dein einziger Bonus.", en = "+13% / +25% wand damage (2/2: +25%). In Forever wands no longer gain from Spell Damage, so this talent is your only bonus.", fr = "+13 % / +25 % de dégâts des baguettes (2/2 : +25 %). Dans Forever, les baguettes ne profitent plus des dégâts des sorts : ce talent est votre seul bonus.", es = "+13 % / +25 % de daño con varitas (2/2: +25 %). En Forever las varitas ya no ganan nada del daño con hechizos: este talento es tu único bono.", pt = "+13% / +25% de dano com varinhas (2/2: +25%). No Forever as varinhas não ganham mais nada com dano mágico, então este talento é seu único bônus.", ru = "+13% / +25% к урону жезлов (2/2: +25%). В Forever жезлы больше не усиливаются уроном от заклинаний, так что это единственный бонус." }
    },
    {
      key = "td",
      tree = 1,
      row = 1,
      col = 3,
      max = 5,
      name = { de = "Zwillingsdisziplinen", en = "Twin Disciplines", fr = "Disciplines jumelles", es = "Disciplinas gemelas", pt = "Disciplinas Gêmeas", ru = "Две дисциплины" },
      spell = 1225132,
      note = { de = "+1 % Schaden und Heilung deiner Spontanzauber pro Rang (5/5: +5 %): Schattenwort: Schmerz, Schattenwort: Tod, Verschlingende Seuche; laut Blizzard zählt auch Gedankenschinden.", en = "+1% damage and healing of your instant spells per rank (5/5: +5%): Shadow Word: Pain, Shadow Word: Death, Devouring Plague; according to Blizzard Mind Flay counts too.", fr = "+1 % de dégâts et de soins de vos sorts instantanés par rang (5/5 : +5 %) : Mot de l'ombre : Douleur, Mot de l’ombre : Mort, Peste dévorante ; selon Blizzard, Fouet mental compte aussi.", es = "+1 % de daño y sanación de tus hechizos instantáneos por rango (5/5: +5 %): Palabra de las Sombras: Dolor, Palabra de las Sombras: muerte, Peste devoradora; según Blizzard también Despelleje mental.", pt = "+1% de dano e cura dos seus feitiços instantâneos por grau (5/5: +5%): Palavra Sombria: Dor, Palavra Sombria: Morte, Peste Devoradora; segundo a Blizzard, Açoite Mental também conta.", ru = "+1% к урону и исцелению мгновенных заклинаний за ранг (5/5: +5%): «Слово Тьмы: Боль», «Слово Тьмы: Смерть», «Всепожирающая чума»; по данным Blizzard, и «Пытка разума»." }
    },
    {
      key = "ms",
      tree = 1,
      row = 2,
      col = 3,
      max = 5,
      name = { de = "Mentale Stärke", en = "Mental Strength", fr = "Force mentale", es = "Fuerza mental", pt = "Força Mental", ru = "Сила мысли" },
      spell = 18551,
      note = { de = "+2 % Intelligenz pro Rang (hier 3/5: +6 %). Größerer Manavorrat.", en = "+2% Intellect per rank (3/5 here: +6%). A larger Mana pool.", fr = "+2 % d’Intelligence par rang (ici 3/5 : +6 %). Une plus grande réserve de mana.", es = "+2 % de Inteligencia por rango (aquí 3/5: +6 %). Más reserva de maná.", pt = "+2% de Intelecto por grau (aqui 3/5: +6%). Uma reserva de mana maior.", ru = "+2% к интеллекту за ранг (здесь 3/5: +6%). Больше запас маны." }
    },
    {
      key = "inf",
      tree = 1,
      row = 3,
      col = 2,
      max = 1,
      name = { de = "Innerer Fokus", en = "Inner Focus", fr = "Focalisation améliorée", es = "Enfoque interno", pt = "Concentração Interior", ru = "Внутреннее сосредоточение" },
      spell = 14751,
      note = { de = "Der nächste Zauber kostet kein Mana und hat, wenn er nicht periodisch ist, +25 % kritische Chance; 3 Min. Abklingzeit. Gut mit Gedankenschlag oder einer großen Heilung.", en = "Your next spell costs no Mana and, if it is not periodic, gets +25% critical chance; 3 min cooldown. Good with Mind Blast or a big heal.", fr = "Votre prochain sort ne coûte pas de mana et, s’il n’est pas périodique, gagne +25 % de chances de critique ; recharge de 3 min. Idéal avec Attaque mentale ou un gros soin.", es = "Tu siguiente hechizo no cuesta maná y, si no es periódico, gana +25 % de prob. de crítico; 3 min de reutilización. Bueno con Explosión mental o una sanación grande.", pt = "Seu próximo feitiço não custa mana e, se não for periódico, ganha +25% de chance de crítico; recarga de 3 min. Bom com Impacto Mental ou uma cura grande.", ru = "Следующее заклинание не тратит ману и, если оно не периодическое, получает +25% к шансу крита; восстановление 3 мин. Хорошо с «Взрыв разума» или большим исцелением." }
    },
    {
      key = "med",
      tree = 1,
      row = 3,
      col = 4,
      max = 3,
      name = { de = "Meditation", en = "Meditation", fr = "Méditation", es = "Meditación", pt = "Meditação", ru = "Медитация" },
      spell = 14521,
      note = { de = "17 / 33 / 50 % deiner Manaregeneration laufen beim Zaubern weiter (3/3: 50 %). Wirkt auch ohne Willensentzug.", en = "17 / 33 / 50% of your Mana regeneration continues while casting (3/3: 50%). Works without Spirit Tap too.", fr = "17 / 33 / 50 % de votre régénération de mana continue pendant les incantations (3/3 : 50 %). Fonctionne aussi sans Connexion spirituelle.", es = "El 17 / 33 / 50 % de tu regeneración de maná sigue al lanzar (3/3: 50 %). Funciona también sin Transfusión de espíritu.", pt = "17 / 33 / 50% da sua regeneração de mana continua ao lançar (3/3: 50%). Funciona também sem Transfusão de Espírito.", ru = "17 / 33 / 50% восполнения маны продолжается во время применения (3/3: 50%). Работает и без «Захват духа»." }
    },
    {
      key = "ma",
      tree = 1,
      row = 3,
      col = 1,
      max = 3,
      name = { de = "Mentale Beweglichkeit", en = "Mental Agility", fr = "Sagacité", es = "Agilidad mental", pt = "Agilidade Mental", ru = "Подвижность мысли" },
      spell = 14520,
      note = { de = "-3 / -7 / -10 % Manakosten für Heilige Pein, Heiliges Feuer und alle Spontanzauber (3/3: -10 %): billigere Schattenwort: Schmerz, Schattenwort: Tod und Machtwort: Schild.", en = "-3 / -7 / -10% Mana cost for Smite, Holy Fire and all instant spells (3/3: -10%): cheaper Shadow Word: Pain, Shadow Word: Death and Power Word: Shield.", fr = "-3 / -7 / -10 % de coût en mana pour Châtiment, Flammes sacrées et tous les sorts instantanés (3/3 : -10 %) : Mot de l'ombre : Douleur, Mot de l’ombre : Mort et Mot de pouvoir : Bouclier moins chers.", es = "-3 / -7 / -10 % de coste de maná para Acometida, Fuego Sagrado y todos los instantáneos (3/3: -10 %): Palabra de las Sombras: Dolor, Palabra de las Sombras: muerte y Palabra de poder: escudo más baratos.", pt = "-3 / -7 / -10% de custo de mana para Punição, Fogo Sagrado e todos os instantâneos (3/3: -10%): Palavra Sombria: Dor, Palavra Sombria: Morte e Palavra de Poder: Escudo mais baratos.", ru = "-3 / -7 / -10% к стоимости «Кара», «Священный огонь» и всех мгновенных заклинаний (3/3: -10%): дешевле «Слово Тьмы: Боль», «Слово Тьмы: Смерть» и «Слово силы: Щит»." }
    }
  },
  talentOrder = { "st", "st", "st", "st", "st", "iswp", "iswp", "sf", "sf", "sf", "mf", "imf", "imf", "sr", "sr", "ve", "sw", "sw", "sw", "di", "di", "dc", "dc", "di", "sil", "dark", "dark", "dark", "dark", "dark", "sform", "ws", "ws", "td", "td", "td", "td", "td", "ms", "ms", "ms", "inf", "med", "med", "med", "ma", "ma", "ma", "di", "di", "sf" },
  trainer = {
    {
      level = 1,
      items = {
        {
          ["do"] = "learn",
          spells = { 2050 }
        },
        {
          ["do"] = "learn",
          spells = { 1243 }
        },
        {
          ["do"] = "learn",
          spells = { 585 }
        }
      }
    },
    {
      level = 4,
      items = {
        {
          ["do"] = "learn",
          spells = { 2052 }
        },
        {
          ["do"] = "learn",
          spells = { 589 }
        }
      }
    },
    {
      level = 5,
      items = {
        {
          ["do"] = "info",
          note = { de = "Klassenquest: Der Priesterlehrer im Dorf deines Startgebiets (nicht der im Startlager) bittet dich, einen verletzten Wächter mit Geringes Heilen Rang 2 zu heilen und mit Machtwort: Seelenstärke zu stärken. Belohnung ist eine Robe.", en = "Class quest: the priest trainer in your starting zone’s village (not the one in the starting camp) asks you to heal a wounded guard with Lesser Heal rank 2 and buff him with Power Word: Fortitude. The reward is a robe.", fr = "Quête de classe : le maître prêtre du village de votre zone de départ (pas celui du camp de départ) vous demande de soigner un garde blessé avec Soins inférieurs rang 2 et de lui lancer Mot de pouvoir : Robustesse. Récompense : une robe.", es = "Misión de clase: el instructor de sacerdotes del pueblo de tu zona inicial (no el del campamento inicial) te pide sanar a un guardia herido con Curación inferior rango 2 y reforzarlo con Palabra de poder: entereza. La recompensa es una túnica.", pt = "Missão de classe: o instrutor de sacerdote da vila da sua zona inicial (não o do acampamento inicial) pede que você cure um guarda ferido com Cura Inferior grau 2 e o fortaleça com Palavra de Poder: Fortitude. A recompensa é um manto.", ru = "Классовое задание: учитель жрецов в деревне стартовой зоны (не в стартовом лагере) просит вылечить раненого стражника заклинанием «Малое исцеление» 2-го ранга и наложить «Слово силы: Стойкость». Награда — одеяние." }
        }
      }
    },
    {
      level = 6,
      items = {
        {
          ["do"] = "learn",
          spells = { 17 }
        },
        {
          ["do"] = "learn",
          spells = { 591 }
        }
      }
    },
    {
      level = 8,
      items = {
        {
          ["do"] = "learn",
          spells = { 586 }
        },
        {
          ["do"] = "learn",
          spells = { 139 }
        }
      }
    },
    {
      level = 10,
      items = {
        {
          ["do"] = "info",
          note = { de = "Verwirrender Lichtblitz lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 10 schickt dich dein Priesterlehrer mit einer Volksquest nach Ironforge; bei der Abgabe dort lernst du den Zauber sofort. Höhere Ränge kaufst du danach beim Lehrer.", en = "Confounding Flash is learned from a class quest, not from the trainer. From level 10 your priest trainer sends you to Ironforge on a racial quest; you learn the spell as soon as you hand it in there. Later ranks are bought from the trainer.", fr = "Éclair déconcertant s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 10, votre maître prêtre vous envoie à Forgefer pour une quête raciale ; vous apprenez le sort en la rendant là-bas. Les rangs suivants s’achètent ensuite au maître.", es = "Destello desconcertante se aprende con una misión de clase, no con el instructor. Desde el nivel 10 tu instructor de sacerdotes te envía a Forjaz con una misión racial; aprendes el hechizo al entregarla allí. Los rangos superiores se compran luego al instructor.", pt = "Clarão Desconcertante é aprendido em uma missão de classe, não com o instrutor. A partir do nível 10 seu instrutor de sacerdote envia você a Altaforja numa missão racial; você aprende o feitiço ao entregá-la lá. Os graus seguintes se compram depois com o instrutor.", ru = "Ошарашивающая вспышка изучается в классовом задании, а не у учителя. С 10-го уровня учитель жрецов отправляет вас в Стальгорн с расовым заданием; заклинание изучается сразу при сдаче. Следующие ранги покупаются у учителя." },
          races = { "GNOME" }
        },
        {
          ["do"] = "info",
          note = { de = "Verzweifeltes Gebet lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 10 schickt dich dein Priesterlehrer mit einer Volksquest nach Ironforge; bei der Abgabe dort lernst du den Zauber sofort. Höhere Ränge kaufst du danach beim Lehrer.", en = "Desperate Prayer is learned from a class quest, not from the trainer. From level 10 your priest trainer sends you to Ironforge on a racial quest; you learn the spell as soon as you hand it in there. Later ranks are bought from the trainer.", fr = "Prière du désespoir s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 10, votre maître prêtre vous envoie à Forgefer pour une quête raciale ; vous apprenez le sort en la rendant là-bas. Les rangs suivants s’achètent ensuite au maître.", es = "Rezo desesperado se aprende con una misión de clase, no con el instructor. Desde el nivel 10 tu instructor de sacerdotes te envía a Forjaz con una misión racial; aprendes el hechizo al entregarla allí. Los rangos superiores se compran luego al instructor.", pt = "Prece Desesperada é aprendido em uma missão de classe, não com o instrutor. A partir do nível 10 seu instrutor de sacerdote envia você a Altaforja numa missão racial; você aprende o feitiço ao entregá-la lá. Os graus seguintes se compram depois com o instrutor.", ru = "Молитва отчаяния изучается в классовом задании, а не у учителя. С 10-го уровня учитель жрецов отправляет вас в Стальгорн с расовым заданием; заклинание изучается сразу при сдаче. Следующие ранги покупаются у учителя." },
          races = { "DWARF" }
        },
        {
          ["do"] = "info",
          note = { de = "Göttliche Anmut lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 10 schickt dich dein Priesterlehrer mit einer Volksquest nach Sturmwind; bei der Abgabe dort lernst du den Zauber sofort. Höhere Ränge kaufst du danach beim Lehrer.", en = "Divine Grace is learned from a class quest, not from the trainer. From level 10 your priest trainer sends you to Stormwind City on a racial quest; you learn the spell as soon as you hand it in there. Later ranks are bought from the trainer.", fr = "Grâce divine s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 10, votre maître prêtre vous envoie à Hurlevent pour une quête raciale ; vous apprenez le sort en la rendant là-bas. Les rangs suivants s’achètent ensuite au maître.", es = "Gracia divina se aprende con una misión de clase, no con el instructor. Desde el nivel 10 tu instructor de sacerdotes te envía a Ciudad de Ventormenta con una misión racial; aprendes el hechizo al entregarla allí. Los rangos superiores se compran luego al instructor.", pt = "Graça Divina é aprendido em uma missão de classe, não com o instrutor. A partir do nível 10 seu instrutor de sacerdote envia você a Ventobravo numa missão racial; você aprende o feitiço ao entregá-la lá. Os graus seguintes se compram depois com o instrutor.", ru = "Божественное покровительство изучается в классовом задании, а не у учителя. С 10-го уровня учитель жрецов отправляет вас в Штормград с расовым заданием; заклинание изучается сразу при сдаче. Следующие ранги покупаются у учителя." },
          races = { "HUMAN" }
        },
        {
          ["do"] = "info",
          note = { de = "Verhexung der Schwäche lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 10 schickt dich dein Priesterlehrer mit einer Volksquest nach Orgrimmar; bei der Abgabe dort lernst du den Zauber sofort. Höhere Ränge kaufst du danach beim Lehrer.", en = "Hex of Weakness is learned from a class quest, not from the trainer. From level 10 your priest trainer sends you to Orgrimmar on a racial quest; you learn the spell as soon as you hand it in there. Later ranks are bought from the trainer.", fr = "Maléfice de faiblesse s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 10, votre maître prêtre vous envoie à Orgrimmar pour une quête raciale ; vous apprenez le sort en la rendant là-bas. Les rangs suivants s’achètent ensuite au maître.", es = "Maleficio de debilidad se aprende con una misión de clase, no con el instructor. Desde el nivel 10 tu instructor de sacerdotes te envía a Orgrimmar con una misión racial; aprendes el hechizo al entregarla allí. Los rangos superiores se compran luego al instructor.", pt = "Bagata da Fraqueza é aprendido em uma missão de classe, não com o instrutor. A partir do nível 10 seu instrutor de sacerdote envia você a Orgrimmar numa missão racial; você aprende o feitiço ao entregá-la lá. Os graus seguintes se compram depois com o instrutor.", ru = "Обессиливающий сглаз изучается в классовом задании, а не у учителя. С 10-го уровня учитель жрецов отправляет вас в Оргриммар с расовым заданием; заклинание изучается сразу при сдаче. Следующие ранги покупаются у учителя." },
          races = { "TROLL" }
        },
        {
          ["do"] = "learn",
          spells = { 2053 }
        },
        {
          ["do"] = "learn",
          spells = { 8092 }
        },
        {
          ["do"] = "learn",
          spells = { 2006 }
        },
        {
          ["do"] = "learn",
          spells = { 594 }
        },
        {
          ["do"] = "info",
          note = { de = "Sternensplitter lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 10 schickt dich dein Priesterlehrer mit einer Volksquest nach Darnassus; bei der Abgabe dort lernst du den Zauber sofort. Höhere Ränge kaufst du danach beim Lehrer.", en = "Starshards is learned from a class quest, not from the trainer. From level 10 your priest trainer sends you to Darnassus on a racial quest; you learn the spell as soon as you hand it in there. Later ranks are bought from the trainer.", fr = "Eclats stellaires s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 10, votre maître prêtre vous envoie à Darnassus pour une quête raciale ; vous apprenez le sort en la rendant là-bas. Les rangs suivants s’achètent ensuite au maître.", es = "Fragmentos estelares se aprende con una misión de clase, no con el instructor. Desde el nivel 10 tu instructor de sacerdotes te envía a Darnassus con una misión racial; aprendes el hechizo al entregarla allí. Los rangos superiores se compran luego al instructor.", pt = "Fragmentos Estelares é aprendido em uma missão de classe, não com o instrutor. A partir do nível 10 seu instrutor de sacerdote envia você a Darnassus numa missão racial; você aprende o feitiço ao entregá-la lá. Os graus seguintes se compram depois com o instrutor.", ru = "Звездные осколки изучается в классовом задании, а не у учителя. С 10-го уровня учитель жрецов отправляет вас в Дарнасс с расовым заданием; заклинание изучается сразу при сдаче. Следующие ранги покупаются у учителя." },
          races = { "NIGHTELF" }
        },
        {
          ["do"] = "info",
          note = { de = "Berührung der Schwäche lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 10 schickt dich dein Priesterlehrer mit einer Volksquest nach Undercity; bei der Abgabe dort lernst du den Zauber sofort. Höhere Ränge kaufst du danach beim Lehrer.", en = "Touch of Weakness is learned from a class quest, not from the trainer. From level 10 your priest trainer sends you to Undercity on a racial quest; you learn the spell as soon as you hand it in there. Later ranks are bought from the trainer.", fr = "Toucher de faiblesse s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 10, votre maître prêtre vous envoie à Fossoyeuse pour une quête raciale ; vous apprenez le sort en la rendant là-bas. Les rangs suivants s’achètent ensuite au maître.", es = "Toque de debilidad se aprende con una misión de clase, no con el instructor. Desde el nivel 10 tu instructor de sacerdotes te envía a Entrañas con una misión racial; aprendes el hechizo al entregarla allí. Los rangos superiores se compran luego al instructor.", pt = "Toque de Fraqueza é aprendido em uma missão de classe, não com o instrutor. A partir do nível 10 seu instrutor de sacerdote envia você a Cidade Baixa numa missão racial; você aprende o feitiço ao entregá-la lá. Os graus seguintes se compram depois com o instrutor.", ru = "Прикосновение слабости изучается в классовом задании, а не у учителя. С 10-го уровня учитель жрецов отправляет вас в Подгород с расовым заданием; заклинание изучается сразу при сдаче. Следующие ранги покупаются у учителя." },
          races = { "UNDEAD" }
        },
        {
          ["do"] = "info",
          note = { de = "Einhandstreitkolben und Zauberstäbe kannst du von Anfang an; Stäbe und Dolche lernst du bei den Waffenmeistern der Hauptstädte. Der Zauberstab macht beim Leveln fast immer mehr Schaden als jeder Nahkampfschlag, die Waffe zählt vor allem wegen ihrer Werte.", en = "You know one-handed maces and wands from the start; staves and daggers are taught by the weapon masters in the capitals. While levelling the wand almost always outdamages any melee swing, so the weapon matters mostly for its stats.", fr = "Vous maîtrisez dès le départ les masses à une main et les baguettes ; les bâtons et dagues s’apprennent chez les maîtres d’armes des capitales. En montée de niveau, la baguette fait presque toujours plus de dégâts qu’un coup de mêlée : l’arme compte surtout pour ses caractéristiques.", es = "Las mazas de una mano y las varitas las sabes desde el principio; bastones y dagas los enseñan los maestros de armas de las capitales. Al subir de nivel la varita casi siempre hace más daño que un golpe cuerpo a cuerpo, así que el arma cuenta sobre todo por sus atributos.", pt = "Maças de uma mão e varinhas você já sabe desde o início; cajados e adagas são ensinados pelos mestres de armas das capitais. Ao subir de nível a varinha quase sempre causa mais dano que um golpe corpo a corpo, então a arma vale sobretudo pelos atributos.", ru = "Одноручные булавы и жезлы доступны с самого начала; посохам и кинжалам учат мастера оружия в столицах. При прокачке жезл почти всегда бьет сильнее любого удара в ближнем бою, так что оружие важно в основном характеристиками." }
        }
      }
    },
    {
      level = 12,
      items = {
        {
          ["do"] = "learn",
          spells = { 588 }
        },
        {
          ["do"] = "learn",
          spells = { 1244 }
        },
        {
          ["do"] = "learn",
          spells = { 592 }
        }
      }
    },
    {
      level = 14,
      items = {
        {
          ["do"] = "learn",
          spells = { 528 }
        },
        {
          ["do"] = "learn",
          spells = { 8122 }
        },
        {
          ["do"] = "learn",
          spells = { 6074 }
        },
        {
          ["do"] = "learn",
          spells = { 598 }
        }
      }
    },
    {
      level = 16,
      items = {
        {
          ["do"] = "learn",
          spells = { 2054 }
        },
        {
          ["do"] = "learn",
          spells = { 8102 }
        }
      }
    },
    {
      level = 18,
      items = {
        {
          ["do"] = "learn",
          spells = { 19236 },
          races = { "DWARF" }
        },
        {
          ["do"] = "learn",
          spells = { 527 }
        },
        {
          ["do"] = "learn",
          spells = { 1277371 },
          races = { "HUMAN" }
        },
        {
          ["do"] = "learn",
          spells = { 600 }
        },
        {
          ["do"] = "learn",
          spells = { 970 }
        },
        {
          ["do"] = "learn",
          spells = { 19296 },
          races = { "NIGHTELF" }
        }
      }
    },
    {
      level = 20,
      items = {
        {
          ["do"] = "info",
          note = { de = "Züchtigung lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 20 schickt dich dein Priesterlehrer mit einer Volksquest nach Ironforge; bei der Abgabe dort lernst du den Zauber sofort. Höhere Ränge kaufst du danach beim Lehrer.", en = "Chastise is learned from a class quest, not from the trainer. From level 20 your priest trainer sends you to Ironforge on a racial quest; you learn the spell as soon as you hand it in there. Later ranks are bought from the trainer.", fr = "Châtiment s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 20, votre maître prêtre vous envoie à Forgefer pour une quête raciale ; vous apprenez le sort en la rendant là-bas. Les rangs suivants s’achètent ensuite au maître.", es = "Castigar se aprende con una misión de clase, no con el instructor. Desde el nivel 20 tu instructor de sacerdotes te envía a Forjaz con una misión racial; aprendes el hechizo al entregarla allí. Los rangos superiores se compran luego al instructor.", pt = "Castigar é aprendido em uma missão de classe, não com o instrutor. A partir do nível 20 seu instrutor de sacerdote envia você a Altaforja numa missão racial; você aprende o feitiço ao entregá-la lá. Os graus seguintes se compram depois com o instrutor.", ru = "Воздаяние изучается в классовом задании, а не у учителя. С 20-го уровня учитель жрецов отправляет вас в Стальгорн с расовым заданием; заклинание изучается сразу при сдаче. Следующие ранги покупаются у учителя." },
          races = { "DWARF" }
        },
        {
          ["do"] = "info",
          note = { de = "Notfallplan lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 20 schickt dich dein Priesterlehrer mit einer Volksquest nach Ironforge; bei der Abgabe dort lernst du den Zauber sofort. Höhere Ränge kaufst du danach beim Lehrer.", en = "Contingency Plan is learned from a class quest, not from the trainer. From level 20 your priest trainer sends you to Ironforge on a racial quest; you learn the spell as soon as you hand it in there. Later ranks are bought from the trainer.", fr = "Plan d’urgence s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 20, votre maître prêtre vous envoie à Forgefer pour une quête raciale ; vous apprenez le sort en la rendant là-bas. Les rangs suivants s’achètent ensuite au maître.", es = "Plan de contingencia se aprende con una misión de clase, no con el instructor. Desde el nivel 20 tu instructor de sacerdotes te envía a Forjaz con una misión racial; aprendes el hechizo al entregarla allí. Los rangos superiores se compran luego al instructor.", pt = "Plano de Contingência é aprendido em uma missão de classe, não com o instrutor. A partir do nível 20 seu instrutor de sacerdote envia você a Altaforja numa missão racial; você aprende o feitiço ao entregá-la lá. Os graus seguintes se compram depois com o instrutor.", ru = "Запасной план изучается в классовом задании, а не у учителя. С 20-го уровня учитель жрецов отправляет вас в Стальгорн с расовым заданием; заклинание изучается сразу при сдаче. Следующие ранги покупаются у учителя." },
          races = { "GNOME" }
        },
        {
          ["do"] = "info",
          note = { de = "Dunkles Opfer lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 20 schickt dich dein Priesterlehrer mit einer Volksquest nach Undercity; bei der Abgabe dort lernst du den Zauber sofort. Höhere Ränge kaufst du danach beim Lehrer.", en = "Dark Sacrifice is learned from a class quest, not from the trainer. From level 20 your priest trainer sends you to Undercity on a racial quest; you learn the spell as soon as you hand it in there. Later ranks are bought from the trainer.", fr = "Sombre sacrifice s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 20, votre maître prêtre vous envoie à Fossoyeuse pour une quête raciale ; vous apprenez le sort en la rendant là-bas. Les rangs suivants s’achètent ensuite au maître.", es = "Sacrificio oscuro se aprende con una misión de clase, no con el instructor. Desde el nivel 20 tu instructor de sacerdotes te envía a Entrañas con una misión racial; aprendes el hechizo al entregarla allí. Los rangos superiores se compran luego al instructor.", pt = "Sacrifício Sombrio é aprendido em uma missão de classe, não com o instrutor. A partir do nível 20 seu instrutor de sacerdote envia você a Cidade Baixa numa missão racial; você aprende o feitiço ao entregá-la lá. Os graus seguintes se compram depois com o instrutor.", ru = "Темная жертва изучается в классовом задании, а не у учителя. С 20-го уровня учитель жрецов отправляет вас в Подгород с расовым заданием; заклинание изучается сразу при сдаче. Следующие ранги покупаются у учителя." },
          races = { "UNDEAD" }
        },
        {
          ["do"] = "learn",
          spells = { 2944 }
        },
        {
          ["do"] = "info",
          note = { de = "Elunes Anmut lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 20 schickt dich dein Priesterlehrer mit einer Volksquest nach Darnassus; bei der Abgabe dort lernst du den Zauber sofort. Höhere Ränge kaufst du danach beim Lehrer.", en = "Elune's Grace is learned from a class quest, not from the trainer. From level 20 your priest trainer sends you to Darnassus on a racial quest; you learn the spell as soon as you hand it in there. Later ranks are bought from the trainer.", fr = "Grâce d'Elune s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 20, votre maître prêtre vous envoie à Darnassus pour une quête raciale ; vous apprenez le sort en la rendant là-bas. Les rangs suivants s’achètent ensuite au maître.", es = "Gracia de Elune se aprende con una misión de clase, no con el instructor. Desde el nivel 20 tu instructor de sacerdotes te envía a Darnassus con una misión racial; aprendes el hechizo al entregarla allí. Los rangos superiores se compran luego al instructor.", pt = "A graça de Eluna é aprendido em uma missão de classe, não com o instrutor. A partir do nível 20 seu instrutor de sacerdote envia você a Darnassus numa missão racial; você aprende o feitiço ao entregá-la lá. Os graus seguintes se compram depois com o instrutor.", ru = "Благодать Элуны изучается в классовом задании, а не у учителя. С 20-го уровня учитель жрецов отправляет вас в Дарнасс с расовым заданием; заклинание изучается сразу при сдаче. Следующие ранги покупаются у учителя." },
          races = { "NIGHTELF" }
        },
        {
          ["do"] = "learn",
          spells = { 9578 }
        },
        {
          ["do"] = "learn",
          spells = { 6346 }
        },
        {
          ["do"] = "info",
          note = { de = "Rückkopplung lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 20 schickt dich dein Priesterlehrer mit einer Volksquest nach Sturmwind; bei der Abgabe dort lernst du den Zauber sofort. Höhere Ränge kaufst du danach beim Lehrer.", en = "Feedback is learned from a class quest, not from the trainer. From level 20 your priest trainer sends you to Stormwind City on a racial quest; you learn the spell as soon as you hand it in there. Later ranks are bought from the trainer.", fr = "Réaction s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 20, votre maître prêtre vous envoie à Hurlevent pour une quête raciale ; vous apprenez le sort en la rendant là-bas. Les rangs suivants s’achètent ensuite au maître.", es = "Rebote se aprende con una misión de clase, no con el instructor. Desde el nivel 20 tu instructor de sacerdotes te envía a Ciudad de Ventormenta con una misión racial; aprendes el hechizo al entregarla allí. Los rangos superiores se compran luego al instructor.", pt = "Ciclo Elétrico é aprendido em uma missão de classe, não com o instrutor. A partir do nível 20 seu instrutor de sacerdote envia você a Ventobravo numa missão racial; você aprende o feitiço ao entregá-la lá. Os graus seguintes se compram depois com o instrutor.", ru = "Ответная реакция изучается в классовом задании, а не у учителя. С 20-го уровня учитель жрецов отправляет вас в Штормград с расовым заданием; заклинание изучается сразу при сдаче. Следующие ранги покупаются у учителя." },
          races = { "HUMAN" }
        },
        {
          ["do"] = "learn",
          spells = { 2061 }
        },
        {
          ["do"] = "learn",
          spells = { 19281 },
          races = { "TROLL" }
        },
        {
          ["do"] = "optional",
          spells = { 14914 },
          note = { de = "Kein Teil der Schatten-Rotation; höchstens als Eröffnung aus großer Entfernung (3,5 Sek. Zauberzeit).", en = "Not part of the Shadow rotation; at most an opener from long range (3.5 sec cast).", fr = "Ne fait pas partie de la rotation Ombre ; tout au plus une ouverture à longue portée (incantation de 3,5 s).", es = "No forma parte de la rotación de Sombra; como mucho para abrir desde lejos (3,5 s de lanzamiento).", pt = "Não faz parte da rotação de Sombra; no máximo para abrir de longe (3,5 s de conjuração).", ru = "Не входит в ротацию Тьмы; разве что для начала боя издалека (3,5 сек. применения)." }
        },
        {
          ["do"] = "learn",
          spells = { 7128 }
        },
        {
          ["do"] = "optional",
          spells = { 453 },
          note = { de = "Verringert die Aggro-Reichweite eines Humanoiden um 10 Meter. Hilft beim Vorbeischleichen in Dungeons.", en = "Cuts a humanoid’s aggro range by 10 yards. Helps to sneak past in dungeons.", fr = "Réduit de 10 mètres le rayon d’aggro d’un humanoïde. Utile pour passer discrètement en donjon.", es = "Reduce 10 m el radio de agresión de un humanoide. Ayuda a pasar de largo en mazmorras.", pt = "Reduz em 10 m o alcance de agressão de um humanoide. Ajuda a passar despercebido em masmorras.", ru = "Уменьшает радиус агрессии гуманоида на 10 м. Помогает проходить мимо в подземельях." }
        },
        {
          ["do"] = "learn",
          spells = { 6075 }
        },
        {
          ["do"] = "optional",
          spells = { 9484 },
          note = { de = "Fesselt einen untoten Gegner bis zu 30/40/50 Sek. Nützlich in Dungeons mit vielen Untoten, allein selten.", en = "Shackles an undead enemy for up to 30/40/50 sec. Useful in dungeons full of undead, rarely solo.", fr = "Entrave un mort-vivant jusqu’à 30/40/50 s. Utile dans les donjons pleins de morts-vivants, rarement en solo.", es = "Encadena a un no-muerto hasta 30/40/50 s. Útil en mazmorras llenas de no-muertos, rara vez en solitario.", pt = "Agrilhoa um morto-vivo por até 30/40/50 s. Útil em masmorras cheias de mortos-vivos, raramente sozinho.", ru = "Сковывает нежить до 30/40/50 сек. Полезно в подземельях с нежитью, в одиночку редко." }
        },
        {
          ["do"] = "info",
          note = { de = "Schattenschild lernst du über eine Klassenquest, nicht beim Lehrer. Ab Stufe 20 schickt dich dein Priesterlehrer mit einer Volksquest nach Orgrimmar; bei der Abgabe dort lernst du den Zauber sofort. Höhere Ränge kaufst du danach beim Lehrer.", en = "Shadowguard is learned from a class quest, not from the trainer. From level 20 your priest trainer sends you to Orgrimmar on a racial quest; you learn the spell as soon as you hand it in there. Later ranks are bought from the trainer.", fr = "Garde de l'ombre s’apprend par une quête de classe, pas auprès du maître. Dès le niveau 20, votre maître prêtre vous envoie à Orgrimmar pour une quête raciale ; vous apprenez le sort en la rendant là-bas. Les rangs suivants s’achètent ensuite au maître.", es = "Guardia de las Sombras se aprende con una misión de clase, no con el instructor. Desde el nivel 20 tu instructor de sacerdotes te envía a Orgrimmar con una misión racial; aprendes el hechizo al entregarla allí. Los rangos superiores se compran luego al instructor.", pt = "Guarda Sombrio é aprendido em uma missão de classe, não com o instrutor. A partir do nível 20 seu instrutor de sacerdote envia você a Orgrimmar numa missão racial; você aprende o feitiço ao entregá-la lá. Os graus seguintes se compram depois com o instrutor.", ru = "Страж Тьмы изучается в классовом задании, а не у учителя. С 20-го уровня учитель жрецов отправляет вас в Оргриммар с расовым заданием; заклинание изучается сразу при сдаче. Следующие ранги покупаются у учителя." },
          races = { "TROLL" }
        },
        {
          ["do"] = "learn",
          spells = { 19261 },
          races = { "UNDEAD" }
        }
      }
    },
    {
      level = 22,
      items = {
        {
          ["do"] = "learn",
          spells = { 2055 }
        },
        {
          ["do"] = "learn",
          spells = { 8103 }
        },
        {
          ["do"] = "skip",
          spells = { 2096 },
          note = { de = "Nur zum Auskundschaften durch fremde Augen; beim Leveln ohne Nutzen.", en = "Only for scouting through someone else’s eyes; no use while levelling.", fr = "Sert uniquement à espionner par les yeux d’un autre ; inutile en montée de niveau.", es = "Solo sirve para explorar con ojos ajenos; inútil al subir de nivel.", pt = "Só serve para espiar pelos olhos de outro; inútil ao subir de nível.", ru = "Только для разведки чужими глазами; при прокачке бесполезно." }
        },
        {
          ["do"] = "learn",
          spells = { 2010 }
        },
        {
          ["do"] = "optional",
          spells = { 984 },
          note = { de = "Ab 20 ist Gedankenschinden dein Füller, Heilige Pein nutzt die Schatten-Rotation nicht mehr. Nur lernen, wenn du ihn noch zum Anziehen nutzt.", en = "From 20 Mind Flay is your filler and the Shadow rotation no longer uses Smite. Only learn it if you still pull with it.", fr = "Dès 20, Fouet mental est votre sort de remplissage et la rotation Ombre n’utilise plus Châtiment. À apprendre seulement si vous engagez encore avec.", es = "Desde el 20 Despelleje mental es tu relleno y la rotación de Sombra ya no usa Acometida. Apréndelo solo si aún atraes con él.", pt = "A partir do 20, Açoite Mental é seu preenchimento e a rotação de Sombra não usa mais Punição. Aprenda só se ainda puxar com ele.", ru = "С 20-го «Пытка разума» — основное заклинание, «Кара» в ротации Тьмы больше не нужна. Изучайте, только если начинаете ею бой." }
        }
      }
    },
    {
      level = 24,
      items = {
        {
          ["do"] = "optional",
          spells = { 15262 },
          note = { de = "Kein Teil der Schatten-Rotation; höchstens als Eröffnung aus großer Entfernung (3,5 Sek. Zauberzeit).", en = "Not part of the Shadow rotation; at most an opener from long range (3.5 sec cast).", fr = "Ne fait pas partie de la rotation Ombre ; tout au plus une ouverture à longue portée (incantation de 3,5 s).", es = "No forma parte de la rotación de Sombra; como mucho para abrir desde lejos (3,5 s de lanzamiento).", pt = "Não faz parte da rotação de Sombra; no máximo para abrir de longe (3,5 s de conjuração).", ru = "Не входит в ротацию Тьмы; разве что для начала боя издалека (3,5 сек. применения)." }
        },
        {
          ["do"] = "optional",
          spells = { 8129 },
          note = { de = "Verbrennt Mana und macht dabei nur 0,5 Schaden je Punkt. Lohnt nur gegen Zauberer, denen du das Mana nehmen willst.", en = "Burns Mana and deals only 0.5 damage per point. Only worth it against casters you want to drain.", fr = "Brûle du mana et n’inflige que 0,5 point de dégâts par point. Utile seulement contre les lanceurs de sorts à assécher.", es = "Quema maná y solo hace 0,5 de daño por punto. Solo compensa contra lanzadores a los que quieras dejar sin maná.", pt = "Queima mana e causa só 0,5 de dano por ponto. Só vale contra lançadores que você quer esvaziar.", ru = "Сжигает ману и наносит лишь 0,5 ед. урона за единицу. Имеет смысл только против заклинателей." }
        },
        {
          ["do"] = "learn",
          spells = { 1245 }
        },
        {
          ["do"] = "learn",
          spells = { 3747 }
        }
      }
    },
    {
      level = 26,
      items = {
        {
          ["do"] = "learn",
          spells = { 19238 },
          races = { "DWARF" }
        },
        {
          ["do"] = "learn",
          spells = { 1277372 },
          races = { "HUMAN" }
        },
        {
          ["do"] = "learn",
          spells = { 9472 }
        },
        {
          ["do"] = "learn",
          spells = { 6076 }
        },
        {
          ["do"] = "learn",
          spells = { 992 }
        },
        {
          ["do"] = "learn",
          spells = { 19299 },
          races = { "NIGHTELF" }
        }
      }
    },
    {
      level = 28,
      items = {
        {
          ["do"] = "learn",
          spells = { 19276 }
        },
        {
          ["do"] = "learn",
          spells = { 6063 }
        },
        {
          ["do"] = "learn",
          spells = { 8104 }
        },
        {
          ["do"] = "learn",
          spells = { 17311 }
        },
        {
          ["do"] = "learn",
          spells = { 8124 }
        },
        {
          ["do"] = "learn",
          spells = { 19308 },
          races = { "TROLL" }
        }
      }
    },
    {
      level = 30,
      items = {
        {
          ["do"] = "learn",
          spells = { 1277332 },
          races = { "DWARF" }
        },
        {
          ["do"] = "learn",
          spells = { 1277634 },
          races = { "GNOME" }
        },
        {
          ["do"] = "learn",
          spells = { 1277325 },
          races = { "UNDEAD" }
        },
        {
          ["do"] = "learn",
          spells = { 14752 }
        },
        {
          ["do"] = "learn",
          spells = { 9579 }
        },
        {
          ["do"] = "learn",
          spells = { 19271 },
          races = { "HUMAN" }
        },
        {
          ["do"] = "learn",
          spells = { 19282 },
          races = { "TROLL" }
        },
        {
          ["do"] = "optional",
          spells = { 15263 },
          note = { de = "Kein Teil der Schatten-Rotation; höchstens als Eröffnung aus großer Entfernung (3,5 Sek. Zauberzeit).", en = "Not part of the Shadow rotation; at most an opener from long range (3.5 sec cast).", fr = "Ne fait pas partie de la rotation Ombre ; tout au plus une ouverture à longue portée (incantation de 3,5 s).", es = "No forma parte de la rotación de Sombra; como mucho para abrir desde lejos (3,5 s de lanzamiento).", pt = "Não faz parte da rotação de Sombra; no máximo para abrir de longe (3,5 s de conjuração).", ru = "Не входит в ротацию Тьмы; разве что для начала боя издалека (3,5 сек. применения)." }
        },
        {
          ["do"] = "learn",
          spells = { 602 }
        },
        {
          ["do"] = "optional",
          spells = { 605 },
          note = { de = "Übernimmt einen Humanoiden bis zu einer Stufengrenze (Rang 1: 44, Rang 2: 59, Rang 3: 64). Für Dungeons und Spielereien; teuer und riskant.", en = "Takes control of a humanoid up to a level limit (rank 1: 44, rank 2: 59, rank 3: 64). For dungeons and tricks; costly and risky.", fr = "Contrôle un humanoïde jusqu’à une limite de niveau (rang 1 : 44, rang 2 : 59, rang 3 : 64). Pour les donjons et les astuces ; cher et risqué.", es = "Controla a un humanoide hasta un límite de nivel (rango 1: 44, rango 2: 59, rango 3: 64). Para mazmorras y trucos; caro y arriesgado.", pt = "Controla um humanoide até um limite de nível (grau 1: 44, grau 2: 59, grau 3: 64). Para masmorras e truques; caro e arriscado.", ru = "Подчиняет гуманоида до предела уровня (ранг 1: 44, ранг 2: 59, ранг 3: 64). Для подземелий и хитростей; дорого и рискованно." }
        },
        {
          ["do"] = "learn",
          spells = { 6065 }
        },
        {
          ["do"] = "optional",
          spells = { 596 },
          note = { de = "Nur nötig, wenn du in Dungeons heilst. In Schattengestalt kannst du nicht heilen; allein reichen Blitzheilung, Heilen und Erneuerung.", en = "Only needed if you heal dungeons. You cannot heal in Shadowform; solo, Flash Heal, Heal and Renew are enough.", fr = "Utile seulement si vous soignez en donjon. En Forme d'Ombre, vous ne pouvez pas soigner ; en solo, Soins rapides, Soins et Rénovation suffisent.", es = "Solo hace falta si sanas en mazmorras. En Forma de las Sombras no puedes sanar; en solitario bastan Destello curativo, Curar y Renovar.", pt = "Só é preciso se você curar em masmorras. Em Forma de Sombra você não pode curar; sozinho, Cura Célere, Cura e Renovar bastam.", ru = "Нужно, только если лечите в подземельях. В «Облик Тьмы» лечить нельзя; в одиночку хватает «Быстрое исцеление», «Исцеление» и «Обновление»." }
        },
        {
          ["do"] = "optional",
          spells = { 976 },
          note = { de = "Erhöht den Schattenwiderstand (30/45/60) für 10 Min. Nur gegen Gegner mit viel Schattenschaden.", en = "Raises Shadow resistance (30/45/60) for 10 min. Only against enemies with heavy Shadow damage.", fr = "Augmente la résistance à l’Ombre (30/45/60) pendant 10 min. Seulement contre des ennemis à gros dégâts d’Ombre.", es = "Aumenta la resistencia a las Sombras (30/45/60) durante 10 min. Solo contra enemigos con mucho daño de Sombras.", pt = "Aumenta a resistência a Sombra (30/45/60) por 10 min. Só contra inimigos com muito dano de Sombra.", ru = "Повышает сопротивление тьме (30/45/60) на 10 мин. Только против сильного урона от тьмы." }
        },
        {
          ["do"] = "optional",
          spells = { 1004 },
          note = { de = "Ab 20 ist Gedankenschinden dein Füller, Heilige Pein nutzt die Schatten-Rotation nicht mehr. Nur lernen, wenn du ihn noch zum Anziehen nutzt.", en = "From 20 Mind Flay is your filler and the Shadow rotation no longer uses Smite. Only learn it if you still pull with it.", fr = "Dès 20, Fouet mental est votre sort de remplissage et la rotation Ombre n’utilise plus Châtiment. À apprendre seulement si vous engagez encore avec.", es = "Desde el 20 Despelleje mental es tu relleno y la rotación de Sombra ya no usa Acometida. Apréndelo solo si aún atraes con él.", pt = "A partir do 20, Açoite Mental é seu preenchimento e a rotação de Sombra não usa mais Punição. Aprenda só se ainda puxar com ele.", ru = "С 20-го «Пытка разума» — основное заклинание, «Кара» в ротации Тьмы больше не нужна. Изучайте, только если начинаете ею бой." }
        },
        {
          ["do"] = "learn",
          spells = { 19262 },
          races = { "UNDEAD" }
        }
      }
    },
    {
      level = 32,
      items = {
        {
          ["do"] = "learn",
          spells = { 552 }
        },
        {
          ["do"] = "learn",
          spells = { 9473 }
        },
        {
          ["do"] = "optional",
          spells = { 8131 },
          note = { de = "Verbrennt Mana und macht dabei nur 0,5 Schaden je Punkt. Lohnt nur gegen Zauberer, denen du das Mana nehmen willst.", en = "Burns Mana and deals only 0.5 damage per point. Only worth it against casters you want to drain.", fr = "Brûle du mana et n’inflige que 0,5 point de dégâts par point. Utile seulement contre les lanceurs de sorts à assécher.", es = "Quema maná y solo hace 0,5 de daño por punto. Solo compensa contra lanzadores a los que quieras dejar sin maná.", pt = "Queima mana e causa só 0,5 de dano por ponto. Só vale contra lançadores que você quer esvaziar.", ru = "Сжигает ману и наносит лишь 0,5 ед. урона за единицу. Имеет смысл только против заклинателей." }
        },
        {
          ["do"] = "learn",
          spells = { 6077 }
        },
        {
          ["do"] = "learn",
          spells = { 1309595 }
        }
      }
    },
    {
      level = 34,
      items = {
        {
          ["do"] = "learn",
          spells = { 19240 },
          races = { "DWARF" }
        },
        {
          ["do"] = "learn",
          spells = { 1277374 },
          races = { "HUMAN" }
        },
        {
          ["do"] = "learn",
          spells = { 6064 }
        },
        {
          ["do"] = "optional",
          spells = { 1706 },
          note = { de = "Schweben und über Wasser laufen; verbraucht Leichte Feder. Praktisch, aber nicht nötig.", en = "Float and walk over water; uses up Light Feather. Handy but not needed.", fr = "Flotter et marcher sur l’eau ; consomme Plume légère. Pratique, mais pas indispensable.", es = "Flotar y caminar sobre el agua; consume Pluma ligera. Práctico, pero no necesario.", pt = "Flutuar e andar sobre a água; consome Pluma. Prático, mas não necessário.", ru = "Парение и ходьба по воде; расходует «Легкое перышко». Удобно, но не обязательно." }
        },
        {
          ["do"] = "learn",
          spells = { 8105 }
        },
        {
          ["do"] = "learn",
          spells = { 10880 }
        },
        {
          ["do"] = "learn",
          spells = { 2767 }
        },
        {
          ["do"] = "learn",
          spells = { 19302 },
          races = { "NIGHTELF" }
        }
      }
    },
    {
      level = 36,
      items = {
        {
          ["do"] = "learn",
          spells = { 19277 }
        },
        {
          ["do"] = "learn",
          spells = { 988 }
        },
        {
          ["do"] = "optional",
          spells = { 15264 },
          note = { de = "Kein Teil der Schatten-Rotation; höchstens als Eröffnung aus großer Entfernung (3,5 Sek. Zauberzeit).", en = "Not part of the Shadow rotation; at most an opener from long range (3.5 sec cast).", fr = "Ne fait pas partie de la rotation Ombre ; tout au plus une ouverture à longue portée (incantation de 3,5 s).", es = "No forma parte de la rotación de Sombra; como mucho para abrir desde lejos (3,5 s de lanzamiento).", pt = "Não faz parte da rotação de Sombra; no máximo para abrir de longe (3,5 s de conjuração).", ru = "Не входит в ротацию Тьмы; разве что для начала боя издалека (3,5 сек. применения)." }
        },
        {
          ["do"] = "learn",
          spells = { 17312 }
        },
        {
          ["do"] = "optional",
          spells = { 8192 },
          note = { de = "Verringert die Aggro-Reichweite eines Humanoiden um 10 Meter. Hilft beim Vorbeischleichen in Dungeons.", en = "Cuts a humanoid’s aggro range by 10 yards. Helps to sneak past in dungeons.", fr = "Réduit de 10 mètres le rayon d’aggro d’un humanoïde. Utile pour passer discrètement en donjon.", es = "Reduce 10 m el radio de agresión de un humanoide. Ayuda a pasar de largo en mazmorras.", pt = "Reduz em 10 m o alcance de agressão de um humanoide. Ajuda a passar despercebido em masmorras.", ru = "Уменьшает радиус агрессии гуманоида на 10 м. Помогает проходить мимо в подземельях." }
        },
        {
          ["do"] = "learn",
          spells = { 2791 }
        },
        {
          ["do"] = "learn",
          spells = { 6066 }
        },
        {
          ["do"] = "learn",
          spells = { 19309 },
          races = { "TROLL" }
        }
      }
    },
    {
      level = 38,
      items = {
        {
          ["do"] = "learn",
          spells = { 9474 }
        },
        {
          ["do"] = "learn",
          spells = { 6078 }
        },
        {
          ["do"] = "optional",
          spells = { 6060 },
          note = { de = "Ab 20 ist Gedankenschinden dein Füller, Heilige Pein nutzt die Schatten-Rotation nicht mehr. Nur lernen, wenn du ihn noch zum Anziehen nutzt.", en = "From 20 Mind Flay is your filler and the Shadow rotation no longer uses Smite. Only learn it if you still pull with it.", fr = "Dès 20, Fouet mental est votre sort de remplissage et la rotation Ombre n’utilise plus Châtiment. À apprendre seulement si vous engagez encore avec.", es = "Desde el 20 Despelleje mental es tu relleno y la rotación de Sombra ya no usa Acometida. Apréndelo solo si aún atraes con él.", pt = "A partir do 20, Açoite Mental é seu preenchimento e a rotação de Sombra não usa mais Punição. Aprenda só se ainda puxar com ele.", ru = "С 20-го «Пытка разума» — основное заклинание, «Кара» в ротации Тьмы больше не нужна. Изучайте, только если начинаете ею бой." }
        }
      }
    },
    {
      level = 40,
      items = {
        {
          ["do"] = "learn",
          spells = { 1277333 },
          races = { "DWARF" }
        },
        {
          ["do"] = "learn",
          spells = { 1277638 },
          races = { "GNOME" }
        },
        {
          ["do"] = "learn",
          spells = { 1277326 },
          races = { "UNDEAD" }
        },
        {
          ["do"] = "learn",
          spells = { 14818 }
        },
        {
          ["do"] = "learn",
          spells = { 9592 }
        },
        {
          ["do"] = "learn",
          spells = { 19273 },
          races = { "HUMAN" }
        },
        {
          ["do"] = "optional",
          spells = { 2060 },
          note = { de = "Nur nötig, wenn du in Dungeons heilst. In Schattengestalt kannst du nicht heilen; allein reichen Blitzheilung, Heilen und Erneuerung.", en = "Only needed if you heal dungeons. You cannot heal in Shadowform; solo, Flash Heal, Heal and Renew are enough.", fr = "Utile seulement si vous soignez en donjon. En Forme d'Ombre, vous ne pouvez pas soigner ; en solo, Soins rapides, Soins et Rénovation suffisent.", es = "Solo hace falta si sanas en mazmorras. En Forma de las Sombras no puedes sanar; en solitario bastan Destello curativo, Curar y Renovar.", pt = "Só é preciso se você curar em masmorras. Em Forma de Sombra você não pode curar; sozinho, Cura Célere, Cura e Renovar bastam.", ru = "Нужно, только если лечите в подземельях. В «Облик Тьмы» лечить нельзя; в одиночку хватает «Быстрое исцеление», «Исцеление» и «Обновление»." }
        },
        {
          ["do"] = "learn",
          spells = { 19283 },
          races = { "TROLL" }
        },
        {
          ["do"] = "learn",
          spells = { 1006 }
        },
        {
          ["do"] = "optional",
          spells = { 10874 },
          note = { de = "Verbrennt Mana und macht dabei nur 0,5 Schaden je Punkt. Lohnt nur gegen Zauberer, denen du das Mana nehmen willst.", en = "Burns Mana and deals only 0.5 damage per point. Only worth it against casters you want to drain.", fr = "Brûle du mana et n’inflige que 0,5 point de dégâts par point. Utile seulement contre les lanceurs de sorts à assécher.", es = "Quema maná y solo hace 0,5 de daño por punto. Solo compensa contra lanzadores a los que quieras dejar sin maná.", pt = "Queima mana e causa só 0,5 de dano por ponto. Só vale contra lançadores que você quer esvaziar.", ru = "Сжигает ману и наносит лишь 0,5 ед. урона за единицу. Имеет смысл только против заклинателей." }
        },
        {
          ["do"] = "learn",
          spells = { 8106 }
        },
        {
          ["do"] = "optional",
          spells = { 996 },
          note = { de = "Nur nötig, wenn du in Dungeons heilst. In Schattengestalt kannst du nicht heilen; allein reichen Blitzheilung, Heilen und Erneuerung.", en = "Only needed if you heal dungeons. You cannot heal in Shadowform; solo, Flash Heal, Heal and Renew are enough.", fr = "Utile seulement si vous soignez en donjon. En Forme d'Ombre, vous ne pouvez pas soigner ; en solo, Soins rapides, Soins et Rénovation suffisent.", es = "Solo hace falta si sanas en mazmorras. En Forma de las Sombras no puedes sanar; en solitario bastan Destello curativo, Curar y Renovar.", pt = "Só é preciso se você curar em masmorras. Em Forma de Sombra você não pode curar; sozinho, Cura Célere, Cura e Renovar bastam.", ru = "Нужно, только если лечите в подземельях. В «Облик Тьмы» лечить нельзя; в одиночку хватает «Быстрое исцеление», «Исцеление» и «Обновление»." }
        },
        {
          ["do"] = "optional",
          spells = { 9485 },
          note = { de = "Fesselt einen untoten Gegner bis zu 30/40/50 Sek. Nützlich in Dungeons mit vielen Untoten, allein selten.", en = "Shackles an undead enemy for up to 30/40/50 sec. Useful in dungeons full of undead, rarely solo.", fr = "Entrave un mort-vivant jusqu’à 30/40/50 s. Utile dans les donjons pleins de morts-vivants, rarement en solo.", es = "Encadena a un no-muerto hasta 30/40/50 s. Útil en mazmorras llenas de no-muertos, rara vez en solitario.", pt = "Agrilhoa um morto-vivo por até 30/40/50 s. Útil em masmorras cheias de mortos-vivos, raramente sozinho.", ru = "Сковывает нежить до 30/40/50 сек. Полезно в подземельях с нежитью, в одиночку редко." }
        },
        {
          ["do"] = "learn",
          spells = { 1309633 }
        },
        {
          ["do"] = "learn",
          spells = { 19264 },
          races = { "UNDEAD" }
        },
        {
          ["do"] = "info",
          note = { de = "Ab 40 bietet dir der Klassenlehrer für 50 Gold eine zweite Talentverteilung an. Du wechselst außerhalb des Kampfes frei zwischen beiden, z. B. Schatten zum Questen und Heilig oder Disziplin für Dungeons.", en = "From 40 the class trainer offers a second talent spec for 50 gold. You switch freely between both out of combat, e.g. Shadow for questing and Holy or Discipline for dungeons.", fr = "Dès 40, le maître de classe propose une seconde spécialisation de talents pour 50 pièces d’or. Vous passez librement de l’une à l’autre hors combat, par ex. Ombre pour les quêtes et Sacré ou Discipline pour les donjons.", es = "Desde el 40 el instructor de clase ofrece una segunda especialización de talentos por 50 de oro. Cambias libremente fuera de combate, p. ej. Sombra para misiones y Sagrado o Disciplina para mazmorras.", pt = "A partir do 40 o instrutor de classe oferece uma segunda especialização de talentos por 50 de ouro. Você alterna livremente fora de combate, p. ex. Sombra para missões e Sagrado ou Disciplina para masmorras.", ru = "С 40-го учитель класса предлагает вторую специализацию талантов за 50 золотых. Вне боя между ними можно свободно переключаться, например Тьма для заданий и Свет или Послушание для подземелий." }
        }
      }
    },
    {
      level = 42,
      items = {
        {
          ["do"] = "learn",
          spells = { 19241 },
          races = { "DWARF" }
        },
        {
          ["do"] = "learn",
          spells = { 1277376 },
          races = { "HUMAN" }
        },
        {
          ["do"] = "optional",
          spells = { 15265 },
          note = { de = "Kein Teil der Schatten-Rotation; höchstens als Eröffnung aus großer Entfernung (3,5 Sek. Zauberzeit).", en = "Not part of the Shadow rotation; at most an opener from long range (3.5 sec cast).", fr = "Ne fait pas partie de la rotation Ombre ; tout au plus une ouverture à longue portée (incantation de 3,5 s).", es = "No forma parte de la rotación de Sombra; como mucho para abrir desde lejos (3,5 s de lanzamiento).", pt = "Não faz parte da rotação de Sombra; no máximo para abrir de longe (3,5 s de conjuração).", ru = "Не входит в ротацию Тьмы; разве что для начала боя издалека (3,5 сек. применения)." }
        },
        {
          ["do"] = "learn",
          spells = { 10898 }
        },
        {
          ["do"] = "learn",
          spells = { 10888 }
        },
        {
          ["do"] = "optional",
          spells = { 10957 },
          note = { de = "Erhöht den Schattenwiderstand (30/45/60) für 10 Min. Nur gegen Gegner mit viel Schattenschaden.", en = "Raises Shadow resistance (30/45/60) for 10 min. Only against enemies with heavy Shadow damage.", fr = "Augmente la résistance à l’Ombre (30/45/60) pendant 10 min. Seulement contre des ennemis à gros dégâts d’Ombre.", es = "Aumenta la resistencia a las Sombras (30/45/60) durante 10 min. Solo contra enemigos con mucho daño de Sombras.", pt = "Aumenta a resistência a Sombra (30/45/60) por 10 min. Só contra inimigos com muito dano de Sombra.", ru = "Повышает сопротивление тьме (30/45/60) на 10 мин. Только против сильного урона от тьмы." }
        },
        {
          ["do"] = "learn",
          spells = { 10892 }
        },
        {
          ["do"] = "learn",
          spells = { 19303 },
          races = { "NIGHTELF" }
        }
      }
    },
    {
      level = 44,
      items = {
        {
          ["do"] = "learn",
          spells = { 19278 }
        },
        {
          ["do"] = "learn",
          spells = { 10915 }
        },
        {
          ["do"] = "optional",
          spells = { 10911 },
          note = { de = "Übernimmt einen Humanoiden bis zu einer Stufengrenze (Rang 1: 44, Rang 2: 59, Rang 3: 64). Für Dungeons und Spielereien; teuer und riskant.", en = "Takes control of a humanoid up to a level limit (rank 1: 44, rank 2: 59, rank 3: 64). For dungeons and tricks; costly and risky.", fr = "Contrôle un humanoïde jusqu’à une limite de niveau (rang 1 : 44, rang 2 : 59, rang 3 : 64). Pour les donjons et les astuces ; cher et risqué.", es = "Controla a un humanoide hasta un límite de nivel (rango 1: 44, rango 2: 59, rango 3: 64). Para mazmorras y trucos; caro y arriesgado.", pt = "Controla um humanoide até um limite de nível (grau 1: 44, grau 2: 59, grau 3: 64). Para masmorras e truques; caro e arriscado.", ru = "Подчиняет гуманоида до предела уровня (ранг 1: 44, ранг 2: 59, ранг 3: 64). Для подземелий и хитростей; дорого и рискованно." }
        },
        {
          ["do"] = "learn",
          spells = { 17313 }
        },
        {
          ["do"] = "skip",
          spells = { 10909 },
          note = { de = "Nur zum Auskundschaften durch fremde Augen; beim Leveln ohne Nutzen.", en = "Only for scouting through someone else’s eyes; no use while levelling.", fr = "Sert uniquement à espionner par les yeux d’un autre ; inutile en montée de niveau.", es = "Solo sirve para explorar con ojos ajenos; inútil al subir de nivel.", pt = "Só serve para espiar pelos olhos de outro; inútil ao subir de nível.", ru = "Только для разведки чужими глазами; при прокачке бесполезно." }
        },
        {
          ["do"] = "learn",
          spells = { 10927 }
        },
        {
          ["do"] = "learn",
          spells = { 19310 },
          races = { "TROLL" }
        }
      }
    },
    {
      level = 46,
      items = {
        {
          ["do"] = "optional",
          spells = { 10963 },
          note = { de = "Nur nötig, wenn du in Dungeons heilst. In Schattengestalt kannst du nicht heilen; allein reichen Blitzheilung, Heilen und Erneuerung.", en = "Only needed if you heal dungeons. You cannot heal in Shadowform; solo, Flash Heal, Heal and Renew are enough.", fr = "Utile seulement si vous soignez en donjon. En Forme d'Ombre, vous ne pouvez pas soigner ; en solo, Soins rapides, Soins et Rénovation suffisent.", es = "Solo hace falta si sanas en mazmorras. En Forma de las Sombras no puedes sanar; en solitario bastan Destello curativo, Curar y Renovar.", pt = "Só é preciso se você curar em masmorras. Em Forma de Sombra você não pode curar; sozinho, Cura Célere, Cura e Renovar bastam.", ru = "Нужно, только если лечите в подземельях. В «Облик Тьмы» лечить нельзя; в одиночку хватает «Быстрое исцеление», «Исцеление» и «Обновление»." }
        },
        {
          ["do"] = "learn",
          spells = { 10945 }
        },
        {
          ["do"] = "learn",
          spells = { 10881 }
        },
        {
          ["do"] = "optional",
          spells = { 10933 },
          note = { de = "Ab 20 ist Gedankenschinden dein Füller, Heilige Pein nutzt die Schatten-Rotation nicht mehr. Nur lernen, wenn du ihn noch zum Anziehen nutzt.", en = "From 20 Mind Flay is your filler and the Shadow rotation no longer uses Smite. Only learn it if you still pull with it.", fr = "Dès 20, Fouet mental est votre sort de remplissage et la rotation Ombre n’utilise plus Châtiment. À apprendre seulement si vous engagez encore avec.", es = "Desde el 20 Despelleje mental es tu relleno y la rotación de Sombra ya no usa Acometida. Apréndelo solo si aún atraes con él.", pt = "A partir do 20, Açoite Mental é seu preenchimento e a rotação de Sombra não usa mais Punição. Aprenda só se ainda puxar com ele.", ru = "С 20-го «Пытка разума» — основное заклинание, «Кара» в ротации Тьмы больше не нужна. Изучайте, только если начинаете ею бой." }
        }
      }
    },
    {
      level = 48,
      items = {
        {
          ["do"] = "optional",
          spells = { 15266 },
          note = { de = "Kein Teil der Schatten-Rotation; höchstens als Eröffnung aus großer Entfernung (3,5 Sek. Zauberzeit).", en = "Not part of the Shadow rotation; at most an opener from long range (3.5 sec cast).", fr = "Ne fait pas partie de la rotation Ombre ; tout au plus une ouverture à longue portée (incantation de 3,5 s).", es = "No forma parte de la rotación de Sombra; como mucho para abrir desde lejos (3,5 s de lanzamiento).", pt = "Não faz parte da rotação de Sombra; no máximo para abrir de longe (3,5 s de conjuração).", ru = "Не входит в ротацию Тьмы; разве что для начала боя издалека (3,5 сек. применения)." }
        },
        {
          ["do"] = "optional",
          spells = { 10875 },
          note = { de = "Verbrennt Mana und macht dabei nur 0,5 Schaden je Punkt. Lohnt nur gegen Zauberer, denen du das Mana nehmen willst.", en = "Burns Mana and deals only 0.5 damage per point. Only worth it against casters you want to drain.", fr = "Brûle du mana et n’inflige que 0,5 point de dégâts par point. Utile seulement contre les lanceurs de sorts à assécher.", es = "Quema maná y solo hace 0,5 de daño por punto. Solo compensa contra lanzadores a los que quieras dejar sin maná.", pt = "Queima mana e causa só 0,5 de dano por ponto. Só vale contra lançadores que você quer esvaziar.", ru = "Сжигает ману и наносит лишь 0,5 ед. урона за единицу. Имеет смысл только против заклинателей." }
        },
        {
          ["do"] = "learn",
          spells = { 10937 }
        },
        {
          ["do"] = "learn",
          spells = { 10899 }
        },
        {
          ["do"] = "learn",
          spells = { 21562 }
        },
        {
          ["do"] = "learn",
          spells = { 1309635 }
        }
      }
    },
    {
      level = 50,
      items = {
        {
          ["do"] = "learn",
          spells = { 1277334 },
          races = { "DWARF" }
        },
        {
          ["do"] = "learn",
          spells = { 1277639 },
          races = { "GNOME" }
        },
        {
          ["do"] = "learn",
          spells = { 1277327 },
          races = { "UNDEAD" }
        },
        {
          ["do"] = "learn",
          spells = { 19242 },
          races = { "DWARF" }
        },
        {
          ["do"] = "learn",
          spells = { 1277377 },
          races = { "HUMAN" }
        },
        {
          ["do"] = "learn",
          spells = { 14819 }
        },
        {
          ["do"] = "learn",
          spells = { 10941 }
        },
        {
          ["do"] = "learn",
          spells = { 19274 },
          races = { "HUMAN" }
        },
        {
          ["do"] = "learn",
          spells = { 10916 }
        },
        {
          ["do"] = "learn",
          spells = { 19284 },
          races = { "TROLL" }
        },
        {
          ["do"] = "learn",
          spells = { 10951 }
        },
        {
          ["do"] = "optional",
          spells = { 10960 },
          note = { de = "Nur nötig, wenn du in Dungeons heilst. In Schattengestalt kannst du nicht heilen; allein reichen Blitzheilung, Heilen und Erneuerung.", en = "Only needed if you heal dungeons. You cannot heal in Shadowform; solo, Flash Heal, Heal and Renew are enough.", fr = "Utile seulement si vous soignez en donjon. En Forme d'Ombre, vous ne pouvez pas soigner ; en solo, Soins rapides, Soins et Rénovation suffisent.", es = "Solo hace falta si sanas en mazmorras. En Forma de las Sombras no puedes sanar; en solitario bastan Destello curativo, Curar y Renovar.", pt = "Só é preciso se você curar em masmorras. Em Forma de Sombra você não pode curar; sozinho, Cura Célere, Cura e Renovar bastam.", ru = "Нужно, только если лечите в подземельях. В «Облик Тьмы» лечить нельзя; в одиночку хватает «Быстрое исцеление», «Исцеление» и «Обновление»." }
        },
        {
          ["do"] = "learn",
          spells = { 10928 }
        },
        {
          ["do"] = "learn",
          spells = { 10893 }
        },
        {
          ["do"] = "learn",
          spells = { 19304 },
          races = { "NIGHTELF" }
        },
        {
          ["do"] = "learn",
          spells = { 19265 },
          races = { "UNDEAD" }
        },
        {
          ["do"] = "info",
          note = { de = "Klassenquest ab Stufe 50: Ein Priesterlehrer in der Hauptstadt schickt dich nach Azshara; dort brauchst du Beute von Tieren der Gegend und einen Gegenstand von hochstufigen Untoten, danach Blut vom Drachenboss im Versunkener Tempel. Abgabe in Teufelswald, Belohnung: einer von drei Gegenständen zur Wahl.", en = "Class quest from level 50: a priest trainer in the capital sends you to Azshara; there you need loot from local beasts and an item from high-level undead, then blood from the dragon boss in Sunken Temple. Hand-in in Felwood, reward: one of three items of your choice.", fr = "Quête de classe dès le niveau 50 : un maître prêtre de la capitale vous envoie en Azshara ; il faut du butin des bêtes locales et un objet de morts-vivants de haut niveau, puis le sang du boss dragon du Temple englouti. À rendre en Gangrebois (Felwood), récompense : un objet au choix parmi trois.", es = "Misión de clase desde el nivel 50: un instructor de sacerdotes de la capital te envía a Azshara; allí necesitas botín de bestias de la zona y un objeto de no-muertos de alto nivel, luego la sangre del jefe dragón del Templo Sumergido. Entrega en Frondavil, recompensa: uno de tres objetos a elegir.", pt = "Missão de classe a partir do nível 50: um instrutor de sacerdote da capital envia você a Azshara; lá você precisa de saque de feras locais e de um item de mortos-vivos de nível alto, depois o sangue do chefe dragão do Templo Submerso. Entrega em Selva Maleva, recompensa: um de três itens à escolha.", ru = "Классовое задание с 50-го уровня: учитель жрецов в столице отправляет вас в Азшара; там нужна добыча с местных зверей и предмет с нежити высокого уровня, затем кровь босса-дракона в Затонувший храм. Сдача в Оскверненный лес, награда — один из трех предметов на выбор." }
        }
      }
    },
    {
      level = 52,
      items = {
        {
          ["do"] = "learn",
          spells = { 19279 }
        },
        {
          ["do"] = "optional",
          spells = { 10964 },
          note = { de = "Nur nötig, wenn du in Dungeons heilst. In Schattengestalt kannst du nicht heilen; allein reichen Blitzheilung, Heilen und Erneuerung.", en = "Only needed if you heal dungeons. You cannot heal in Shadowform; solo, Flash Heal, Heal and Renew are enough.", fr = "Utile seulement si vous soignez en donjon. En Forme d'Ombre, vous ne pouvez pas soigner ; en solo, Soins rapides, Soins et Rénovation suffisent.", es = "Solo hace falta si sanas en mazmorras. En Forma de las Sombras no puedes sanar; en solitario bastan Destello curativo, Curar y Renovar.", pt = "Só é preciso se você curar em masmorras. Em Forma de Sombra você não pode curar; sozinho, Cura Célere, Cura e Renovar bastam.", ru = "Нужно, только если лечите в подземельях. В «Облик Тьмы» лечить нельзя; в одиночку хватает «Быстрое исцеление», «Исцеление» и «Обновление»." }
        },
        {
          ["do"] = "learn",
          spells = { 10946 }
        },
        {
          ["do"] = "learn",
          spells = { 17314 }
        },
        {
          ["do"] = "optional",
          spells = { 10953 },
          note = { de = "Verringert die Aggro-Reichweite eines Humanoiden um 10 Meter. Hilft beim Vorbeischleichen in Dungeons.", en = "Cuts a humanoid’s aggro range by 10 yards. Helps to sneak past in dungeons.", fr = "Réduit de 10 mètres le rayon d’aggro d’un humanoïde. Utile pour passer discrètement en donjon.", es = "Reduce 10 m el radio de agresión de un humanoide. Ayuda a pasar de largo en mazmorras.", pt = "Reduz em 10 m o alcance de agressão de um humanoide. Ajuda a passar despercebido em masmorras.", ru = "Уменьшает радиус агрессии гуманоида на 10 м. Помогает проходить мимо в подземельях." }
        },
        {
          ["do"] = "learn",
          spells = { 19311 },
          races = { "TROLL" }
        }
      }
    },
    {
      level = 54,
      items = {
        {
          ["do"] = "optional",
          spells = { 15267 },
          note = { de = "Kein Teil der Schatten-Rotation; höchstens als Eröffnung aus großer Entfernung (3,5 Sek. Zauberzeit).", en = "Not part of the Shadow rotation; at most an opener from long range (3.5 sec cast).", fr = "Ne fait pas partie de la rotation Ombre ; tout au plus une ouverture à longue portée (incantation de 3,5 s).", es = "No forma parte de la rotación de Sombra; como mucho para abrir desde lejos (3,5 s de lanzamiento).", pt = "Não faz parte da rotação de Sombra; no máximo para abrir de longe (3,5 s de conjuração).", ru = "Не входит в ротацию Тьмы; разве что для начала боя издалека (3,5 сек. применения)." }
        },
        {
          ["do"] = "learn",
          spells = { 10900 }
        },
        {
          ["do"] = "optional",
          spells = { 10934 },
          note = { de = "Ab 20 ist Gedankenschinden dein Füller, Heilige Pein nutzt die Schatten-Rotation nicht mehr. Nur lernen, wenn du ihn noch zum Anziehen nutzt.", en = "From 20 Mind Flay is your filler and the Shadow rotation no longer uses Smite. Only learn it if you still pull with it.", fr = "Dès 20, Fouet mental est votre sort de remplissage et la rotation Ombre n’utilise plus Châtiment. À apprendre seulement si vous engagez encore avec.", es = "Desde el 20 Despelleje mental es tu relleno y la rotación de Sombra ya no usa Acometida. Apréndelo solo si aún atraes con él.", pt = "A partir do 20, Açoite Mental é seu preenchimento e a rotação de Sombra não usa mais Punição. Aprenda só se ainda puxar com ele.", ru = "С 20-го «Пытка разума» — основное заклинание, «Кара» в ротации Тьмы больше не нужна. Изучайте, только если начинаете ею бой." }
        }
      }
    },
    {
      level = 56,
      items = {
        {
          ["do"] = "learn",
          spells = { 10917 }
        },
        {
          ["do"] = "optional",
          spells = { 10876 },
          note = { de = "Verbrennt Mana und macht dabei nur 0,5 Schaden je Punkt. Lohnt nur gegen Zauberer, denen du das Mana nehmen willst.", en = "Burns Mana and deals only 0.5 damage per point. Only worth it against casters you want to drain.", fr = "Brûle du mana et n’inflige que 0,5 point de dégâts par point. Utile seulement contre les lanceurs de sorts à assécher.", es = "Quema maná y solo hace 0,5 de daño por punto. Solo compensa contra lanzadores a los que quieras dejar sin maná.", pt = "Queima mana e causa só 0,5 de dano por ponto. Só vale contra lançadores que você quer esvaziar.", ru = "Сжигает ману и наносит лишь 0,5 ед. урона за единицу. Имеет смысл только против заклинателей." }
        },
        {
          ["do"] = "info",
          note = { de = "Gebet des Schattenschutzes gibt es nicht beim Lehrer: es kommt aus einem Buch, einer Quest oder als Beute. Ein Buch, das es im Forever-Client gibt (ab Stufe 60); wo es fällt, ist noch offen (zu prüfen).", en = "Prayer of Shadow Protection is not sold by the trainer: it comes from a book, a quest or a drop. A book that exists in the Forever client (level 60); where it drops is still open (to verify).", fr = "Prière de protection contre l'Ombre n’est pas vendu par le maître : il s’obtient par un livre, une quête ou un butin. Un livre présent dans le client Forever (niveau 60) ; où il tombe reste ouvert (à vérifier).", es = "Rezo de protección de las sombras no lo enseña el instructor: se obtiene de un libro, una misión o un botín. Un libro que existe en el cliente de Forever (nivel 60); dónde cae sigue sin saberse (por comprobar).", pt = "Prece de Proteção Sombria não é ensinado pelo instrutor: vem de um livro, uma missão ou um saque. Um livro que existe no cliente do Forever (nível 60); onde cai ainda está em aberto (a verificar).", ru = "Молитва Защиты от темной магии не продается у учителя: его дает книга, задание или добыча. Книга есть в клиенте Forever (60-й уровень); где она выпадает, пока неясно (требует проверки)." }
        },
        {
          ["do"] = "learn",
          spells = { 10890 }
        },
        {
          ["do"] = "learn",
          spells = { 10929 }
        },
        {
          ["do"] = "optional",
          spells = { 10958 },
          note = { de = "Erhöht den Schattenwiderstand (30/45/60) für 10 Min. Nur gegen Gegner mit viel Schattenschaden.", en = "Raises Shadow resistance (30/45/60) for 10 min. Only against enemies with heavy Shadow damage.", fr = "Augmente la résistance à l’Ombre (30/45/60) pendant 10 min. Seulement contre des ennemis à gros dégâts d’Ombre.", es = "Aumenta la resistencia a las Sombras (30/45/60) durante 10 min. Solo contra enemigos con mucho daño de Sombras.", pt = "Aumenta a resistência a Sombra (30/45/60) por 10 min. Só contra inimigos com muito dano de Sombra.", ru = "Повышает сопротивление тьме (30/45/60) на 10 мин. Только против сильного урона от тьмы." }
        },
        {
          ["do"] = "learn",
          spells = { 1309636 }
        }
      }
    },
    {
      level = 58,
      items = {
        {
          ["do"] = "learn",
          spells = { 19243 },
          races = { "DWARF" }
        },
        {
          ["do"] = "learn",
          spells = { 1277378 },
          races = { "HUMAN" }
        },
        {
          ["do"] = "optional",
          spells = { 10965 },
          note = { de = "Nur nötig, wenn du in Dungeons heilst. In Schattengestalt kannst du nicht heilen; allein reichen Blitzheilung, Heilen und Erneuerung.", en = "Only needed if you heal dungeons. You cannot heal in Shadowform; solo, Flash Heal, Heal and Renew are enough.", fr = "Utile seulement si vous soignez en donjon. En Forme d'Ombre, vous ne pouvez pas soigner ; en solo, Soins rapides, Soins et Rénovation suffisent.", es = "Solo hace falta si sanas en mazmorras. En Forma de las Sombras no puedes sanar; en solitario bastan Destello curativo, Curar y Renovar.", pt = "Só é preciso se você curar em masmorras. Em Forma de Sombra você não pode curar; sozinho, Cura Célere, Cura e Renovar bastam.", ru = "Нужно, только если лечите в подземельях. В «Облик Тьмы» лечить нельзя; в одиночку хватает «Быстрое исцеление», «Исцеление» и «Обновление»." }
        },
        {
          ["do"] = "learn",
          spells = { 10947 }
        },
        {
          ["do"] = "optional",
          spells = { 10912 },
          note = { de = "Übernimmt einen Humanoiden bis zu einer Stufengrenze (Rang 1: 44, Rang 2: 59, Rang 3: 64). Für Dungeons und Spielereien; teuer und riskant.", en = "Takes control of a humanoid up to a level limit (rank 1: 44, rank 2: 59, rank 3: 64). For dungeons and tricks; costly and risky.", fr = "Contrôle un humanoïde jusqu’à une limite de niveau (rang 1 : 44, rang 2 : 59, rang 3 : 64). Pour les donjons et les astuces ; cher et risqué.", es = "Controla a un humanoide hasta un límite de nivel (rango 1: 44, rango 2: 59, rango 3: 64). Para mazmorras y trucos; caro y arriesgado.", pt = "Controla um humanoide até um limite de nível (grau 1: 44, grau 2: 59, grau 3: 64). Para masmorras e truques; caro e arriscado.", ru = "Подчиняет гуманоида до предела уровня (ранг 1: 44, ранг 2: 59, ранг 3: 64). Для подземелий и хитростей; дорого и рискованно." }
        },
        {
          ["do"] = "learn",
          spells = { 20770 }
        },
        {
          ["do"] = "learn",
          spells = { 10894 }
        },
        {
          ["do"] = "learn",
          spells = { 19305 },
          races = { "NIGHTELF" }
        }
      }
    },
    {
      level = 60,
      items = {
        {
          ["do"] = "learn",
          spells = { 1277335 },
          races = { "DWARF" }
        },
        {
          ["do"] = "learn",
          spells = { 1277640 },
          races = { "GNOME" }
        },
        {
          ["do"] = "learn",
          spells = { 1277328 },
          races = { "UNDEAD" }
        },
        {
          ["do"] = "learn",
          spells = { 19280 }
        },
        {
          ["do"] = "learn",
          spells = { 27841 }
        },
        {
          ["do"] = "learn",
          spells = { 10942 }
        },
        {
          ["do"] = "learn",
          spells = { 19275 },
          races = { "HUMAN" }
        },
        {
          ["do"] = "info",
          note = { de = "Große Heilung gibt es nicht beim Lehrer: es kommt aus einem Buch, einer Quest oder als Beute. Ein Buch, das es im Forever-Client gibt (ab Stufe 60); wo es fällt, ist noch offen (zu prüfen).", en = "Greater Heal is not sold by the trainer: it comes from a book, a quest or a drop. A book that exists in the Forever client (level 60); where it drops is still open (to verify).", fr = "Soins supérieurs n’est pas vendu par le maître : il s’obtient par un livre, une quête ou un butin. Un livre présent dans le client Forever (niveau 60) ; où il tombe reste ouvert (à vérifier).", es = "Curación superior no lo enseña el instructor: se obtiene de un libro, una misión o un botín. Un libro que existe en el cliente de Forever (nivel 60); dónde cae sigue sin saberse (por comprobar).", pt = "Cura Maior não é ensinado pelo instrutor: vem de um livro, uma missão ou um saque. Um livro que existe no cliente do Forever (nível 60); onde cai ainda está em aberto (a verificar).", ru = "Великое исцеление не продается у учителя: его дает книга, задание или добыча. Книга есть в клиенте Forever (60-й уровень); где она выпадает, пока неясно (требует проверки)." }
        },
        {
          ["do"] = "learn",
          spells = { 19285 },
          races = { "TROLL" }
        },
        {
          ["do"] = "optional",
          spells = { 15261 },
          note = { de = "Kein Teil der Schatten-Rotation; höchstens als Eröffnung aus großer Entfernung (3,5 Sek. Zauberzeit).", en = "Not part of the Shadow rotation; at most an opener from long range (3.5 sec cast).", fr = "Ne fait pas partie de la rotation Ombre ; tout au plus une ouverture à longue portée (incantation de 3,5 s).", es = "No forma parte de la rotación de Sombra; como mucho para abrir desde lejos (3,5 s de lanzamiento).", pt = "Não faz parte da rotação de Sombra; no máximo para abrir de longe (3,5 s de conjuração).", ru = "Не входит в ротацию Тьмы; разве что для начала боя издалека (3,5 сек. применения)." }
        },
        {
          ["do"] = "learn",
          spells = { 10952 }
        },
        {
          ["do"] = "learn",
          spells = { 18807 }
        },
        {
          ["do"] = "learn",
          spells = { 10938 }
        },
        {
          ["do"] = "learn",
          spells = { 10901 }
        },
        {
          ["do"] = "learn",
          spells = { 21564 }
        },
        {
          ["do"] = "optional",
          spells = { 10961 },
          note = { de = "Nur nötig, wenn du in Dungeons heilst. In Schattengestalt kannst du nicht heilen; allein reichen Blitzheilung, Heilen und Erneuerung.", en = "Only needed if you heal dungeons. You cannot heal in Shadowform; solo, Flash Heal, Heal and Renew are enough.", fr = "Utile seulement si vous soignez en donjon. En Forme d'Ombre, vous ne pouvez pas soigner ; en solo, Soins rapides, Soins et Rénovation suffisent.", es = "Solo hace falta si sanas en mazmorras. En Forma de las Sombras no puedes sanar; en solitario bastan Destello curativo, Curar y Renovar.", pt = "Só é preciso se você curar em masmorras. Em Forma de Sombra você não pode curar; sozinho, Cura Célere, Cura e Renovar bastam.", ru = "Нужно, только если лечите в подземельях. В «Облик Тьмы» лечить нельзя; в одиночку хватает «Быстрое исцеление», «Исцеление» и «Обновление»." }
        },
        {
          ["do"] = "info",
          note = { de = "Gebet der Heilung gibt es nicht beim Lehrer: es kommt aus einem Buch, einer Quest oder als Beute. Ein Buch, das es im Forever-Client gibt (ab Stufe 60); wo es fällt, ist noch offen (zu prüfen).", en = "Prayer of Healing is not sold by the trainer: it comes from a book, a quest or a drop. A book that exists in the Forever client (level 60); where it drops is still open (to verify).", fr = "Prière de soins n’est pas vendu par le maître : il s’obtient par un livre, une quête ou un butin. Un livre présent dans le client Forever (niveau 60) ; où il tombe reste ouvert (à vérifier).", es = "Rezo de curación no lo enseña el instructor: se obtiene de un libro, una misión o un botín. Un libro que existe en el cliente de Forever (nivel 60); dónde cae sigue sin saberse (por comprobar).", pt = "Prece de Cura não é ensinado pelo instrutor: vem de um livro, uma missão ou um saque. Um livro que existe no cliente do Forever (nível 60); onde cai ainda está em aberto (a verificar).", ru = "Молитва исцеления не продается у учителя: его дает книга, задание или добыча. Книга есть в клиенте Forever (60-й уровень); где она выпадает, пока неясно (требует проверки)." }
        },
        {
          ["do"] = "learn",
          spells = { 27681 }
        },
        {
          ["do"] = "info",
          note = { de = "Erneuerung gibt es nicht beim Lehrer: es kommt aus einem Buch, einer Quest oder als Beute. Ein Buch, das es im Forever-Client gibt (ab Stufe 60); wo es fällt, ist noch offen (zu prüfen).", en = "Renew is not sold by the trainer: it comes from a book, a quest or a drop. A book that exists in the Forever client (level 60); where it drops is still open (to verify).", fr = "Rénovation n’est pas vendu par le maître : il s’obtient par un livre, une quête ou un butin. Un livre présent dans le client Forever (niveau 60) ; où il tombe reste ouvert (à vérifier).", es = "Renovar no lo enseña el instructor: se obtiene de un libro, una misión o un botín. Un libro que existe en el cliente de Forever (nivel 60); dónde cae sigue sin saberse (por comprobar).", pt = "Renovar não é ensinado pelo instrutor: vem de um livro, uma missão ou um saque. Um livro que existe no cliente do Forever (nível 60); onde cai ainda está em aberto (a verificar).", ru = "Обновление не продается у учителя: его дает книга, задание или добыча. Книга есть в клиенте Forever (60-й уровень); где она выпадает, пока неясно (требует проверки)." }
        },
        {
          ["do"] = "optional",
          spells = { 10955 },
          note = { de = "Fesselt einen untoten Gegner bis zu 30/40/50 Sek. Nützlich in Dungeons mit vielen Untoten, allein selten.", en = "Shackles an undead enemy for up to 30/40/50 sec. Useful in dungeons full of undead, rarely solo.", fr = "Entrave un mort-vivant jusqu’à 30/40/50 s. Utile dans les donjons pleins de morts-vivants, rarement en solo.", es = "Encadena a un no-muerto hasta 30/40/50 s. Útil en mazmorras llenas de no-muertos, rara vez en solitario.", pt = "Agrilhoa um morto-vivo por até 30/40/50 s. Útil em masmorras cheias de mortos-vivos, raramente sozinho.", ru = "Сковывает нежить до 30/40/50 сек. Полезно в подземельях с нежитью, в одиночку редко." }
        },
        {
          ["do"] = "learn",
          spells = { 19312 },
          races = { "TROLL" }
        },
        {
          ["do"] = "learn",
          spells = { 19266 },
          races = { "UNDEAD" }
        }
      }
    }
  },
  macros = {
    {
      key = "M01",
      level = 6,
      name = { de = "Selbstschild", en = "Self Shield", fr = "Bouclier perso", es = "Escudo propio", pt = "Escudo próprio", ru = "Щит себе" },
      body = "#showtooltip\n/cast [@player] {spell:17}",
      icon = 135940,
      note = { de = "Machtwort: Schild immer auf dich, egal wen du im Ziel hast. Vor jedem Zug drücken, damit Treffer deine Zauber nicht verzögern.", en = "Power Word: Shield always on yourself, whoever you are targeting. Press it before every pull so hits do not delay your casts.", fr = "Mot de pouvoir : Bouclier toujours sur vous, quelle que soit votre cible. À lancer avant chaque engagement pour que les coups ne retardent pas vos sorts.", es = "Palabra de poder: escudo siempre sobre ti, tengas a quien tengas de objetivo. Púlsalo antes de cada combate para que los golpes no retrasen tus hechizos.", pt = "Palavra de Poder: Escudo sempre em você, seja quem for o alvo. Use antes de cada combate para que golpes não atrasem seus feitiços.", ru = "«Слово силы: Щит» всегда на себя, кто бы ни был в цели. Нажимайте перед каждым боем, чтобы удары не задерживали заклинания." }
    },
    {
      key = "M02",
      level = 20,
      name = { de = "Heilen", en = "Heal", fr = "Soin", es = "Sanar", pt = "Curar", ru = "Лечение" },
      body = "#showtooltip\n/cast [mod:alt,@player][] {spell:2061}",
      icon = 135907,
      note = { de = "Blitzheilung auf dein Ziel, mit gedrückter ALT-Taste auf dich selbst, ohne das Ziel zu wechseln. Geht nicht in Schattengestalt.", en = "Flash Heal on your target, on yourself while holding ALT, without changing target. Does not work in Shadowform.", fr = "Soins rapides sur votre cible, sur vous avec la touche ALT, sans changer de cible. Ne fonctionne pas en Forme d'Ombre.", es = "Destello curativo sobre tu objetivo y sobre ti con Alt pulsado, sin cambiar de objetivo. No funciona en Forma de las Sombras.", pt = "Cura Célere no seu alvo e em você segurando ALT, sem trocar de alvo. Não funciona em Forma de Sombra.", ru = "«Быстрое исцеление» на цель, с зажатой ALT — на себя, не меняя цели. В «Облик Тьмы» не работает." }
    }
  },
  tips = {
    {
      level = 1,
      text = { de = "Zaubere Heilige Pein, bis der Gegner fast tot ist, und halte Machtwort: Seelenstärke immer aktiv. Besorg dir so früh wie möglich einen Zauberstab: er ist dein wichtigstes Ausrüstungsteil bis 40.", en = "Cast Smite until the enemy is nearly dead and keep Power Word: Fortitude up at all times. Get a wand as early as you can: it is your most important item until 40.", fr = "Lancez Châtiment jusqu’à ce que l’ennemi soit presque mort et gardez Mot de pouvoir : Robustesse actif. Procurez-vous une baguette au plus tôt : c’est votre pièce d’équipement la plus importante jusqu’à 40.", es = "Lanza Acometida hasta que el enemigo esté casi muerto y mantén siempre Palabra de poder: entereza. Consigue una varita cuanto antes: es tu pieza más importante hasta el 40.", pt = "Lance Punição até o inimigo estar quase morto e mantenha Palavra de Poder: Fortitude sempre ativo. Arrume uma varinha o quanto antes: é seu item mais importante até o 40.", ru = "Применяйте «Кара», пока враг почти не умрет, и всегда держите «Слово силы: Стойкость». Как можно раньше раздобудьте жезл: до 40-го это ваш главный предмет." }
    },
    {
      level = 4,
      text = { de = "Schattenwort: Schmerz wirkt sofort und markiert den Gegner für dich: Damit eröffnest du, wenn andere Spieler dieselben Gegner jagen.", en = "Shadow Word: Pain is instant and tags the enemy for you: open with it when other players hunt the same enemies.", fr = "Mot de l'ombre : Douleur est instantané et marque l’ennemi pour vous : ouvrez avec quand d’autres joueurs chassent les mêmes cibles.", es = "Palabra de las Sombras: Dolor es instantáneo y marca al enemigo para ti: abre con él cuando otros jugadores cazan los mismos enemigos.", pt = "Palavra Sombria: Dor é instantâneo e marca o inimigo para você: abra com ele quando outros jogadores caçam os mesmos inimigos.", ru = "«Слово Тьмы: Боль» мгновенно и закрепляет врага за вами: начинайте с него, когда за теми же целями охотятся другие." }
    },
    {
      level = 5,
      text = { de = "Ab 5 kannst du Geringer Magiezauberstab tragen (Verzauberkunst oder Auktionshaus). Vor jedem Schuss musst du 0,5 Sek. stillstehen.", en = "From 5 you can use Lesser Magic Wand (Enchanting or the auction house). You must stand still for 0.5 sec before each shot.", fr = "Dès 5, vous pouvez utiliser Baguette magique inférieure (Enchantement ou hôtel des ventes). Il faut rester immobile 0,5 s avant chaque tir.", es = "Desde el 5 puedes usar Varita mágica inferior (Encantamiento o casa de subastas). Debes quedarte quieto 0,5 s antes de cada disparo.", pt = "A partir do 5 você pode usar Varinha Mágica Inferior (Encantamento ou casa de leilões). É preciso ficar parado 0,5 s antes de cada disparo.", ru = "С 5-го можно носить «Малый магический жезл» (наложение чар или аукцион). Перед каждым выстрелом нужно 0,5 сек. стоять на месте." }
    },
    {
      level = 6,
      text = { de = "Machtwort: Schild vor dem Zug auf dich: Solange der Schild hält, verzögert Schaden deine Zauber nicht. Danach kann dich 15 Sek. lang kein neuer Schild schützen.", en = "Power Word: Shield on yourself before the pull: while it holds, damage does not delay your casts. Afterwards you cannot be shielded again for 15 sec.", fr = "Mot de pouvoir : Bouclier sur vous avant l’engagement : tant qu’il tient, les dégâts ne retardent pas vos sorts. Ensuite, aucun nouveau bouclier pendant 15 s.", es = "Palabra de poder: escudo sobre ti antes del combate: mientras aguante, el daño no retrasa tus hechizos. Después no puedes recibir otro escudo durante 15 s.", pt = "Palavra de Poder: Escudo em você antes do combate: enquanto durar, o dano não atrasa seus feitiços. Depois você não pode receber outro escudo por 15 s.", ru = "«Слово силы: Щит» на себя перед боем: пока щит держится, урон не задерживает заклинания. Потом 15 сек. нового щита не будет." }
    },
    {
      level = 10,
      text = { de = "Mit Willensentzug: Bring den Gegner mit Zaubern fast um und erledige ihn mit dem Zauberstab, dann regenerierst du 15 Sek. lang viel Mana. Ablauf: Gedankenschlag, Schattenwort: Schmerz, Zauberstab.", en = "With Spirit Tap: bring the enemy close to death with spells and finish it with the wand, then you regenerate lots of Mana for 15 sec. Sequence: Mind Blast, Shadow Word: Pain, wand.", fr = "Avec Connexion spirituelle : amenez l’ennemi au bord de la mort avec vos sorts et achevez-le à la baguette, puis vous régénérez beaucoup de mana pendant 15 s. Ordre : Attaque mentale, Mot de l'ombre : Douleur, baguette.", es = "Con Transfusión de espíritu: deja al enemigo casi muerto con hechizos y remátalo con la varita; luego regeneras mucho maná durante 15 s. Orden: Explosión mental, Palabra de las Sombras: Dolor, varita.", pt = "Com Transfusão de Espírito: deixe o inimigo quase morto com feitiços e finalize com a varinha; depois você regenera muita mana por 15 s. Ordem: Impacto Mental, Palavra Sombria: Dor, varinha.", ru = "С «Захват духа»: доведите врага заклинаниями почти до смерти и добейте жезлом — 15 сек. мана будет быстро восполняться. Порядок: «Взрыв разума», «Слово Тьмы: Боль», жезл." }
    },
    {
      level = 10,
      text = { de = "Sternensplitter hat 30 Sek. Abklingzeit: zu Kampfbeginn kanalisieren, solange der Gegner auf dich zuläuft.", en = "Starshards has a 30 sec cooldown: channel it at the start of a fight while the enemy runs towards you.", fr = "Eclats stellaires a 30 s de recharge : canalisez-le en début de combat pendant que l’ennemi court vers vous.", es = "Fragmentos estelares tiene 30 s de reutilización: canalízalo al inicio del combate mientras el enemigo corre hacia ti.", pt = "Fragmentos Estelares tem recarga de 30 s: canalize no início do combate enquanto o inimigo corre até você.", ru = "У «Звездные осколки» восстановление 30 сек.: поддерживайте в начале боя, пока враг бежит к вам." },
      races = { "NIGHTELF" }
    },
    {
      level = 10,
      text = { de = "Verwirrender Lichtblitz verwirrt bis zu 5 Gegner im Umkreis von 8 Metern für 3 Sek.: Zeit für einen Schild oder Abstand. Schaden bricht die Wirkung.", en = "Confounding Flash confuses up to 5 enemies within 8 yards for 3 sec: time for a shield or some distance. Damage breaks it.", fr = "Éclair déconcertant désoriente jusqu’à 5 ennemis à 8 mètres pendant 3 s : le temps d’un bouclier ou de prendre du champ. Les dégâts rompent l’effet.", es = "Destello desconcertante desorienta hasta 5 enemigos a 8 m durante 3 s: tiempo para un escudo o para alejarte. El daño rompe el efecto.", pt = "Clarão Desconcertante confunde até 5 inimigos a 8 m por 3 s: tempo para um escudo ou para se afastar. Dano quebra o efeito.", ru = "«Ошарашивающая вспышка» дезориентирует до 5 врагов в 8 м на 3 сек.: время для щита или отступления. Урон снимает эффект." },
      races = { "GNOME" }
    },
    {
      level = 12,
      text = { de = "Inneres Feuer vor jedem Kampf aktiv halten: viel Rüstung für wenig Mana. Jeder Treffer gegen dich verbraucht eine Aufladung.", en = "Keep Inner Fire up before every fight: lots of Armor for little Mana. Every hit against you uses up a charge.", fr = "Gardez Feu intérieur actif avant chaque combat : beaucoup d’armure pour peu de mana. Chaque coup reçu consomme une charge.", es = "Mantén Fuego interno antes de cada combate: mucha armadura por poco maná. Cada golpe recibido gasta una carga.", pt = "Mantenha Fogo Interior antes de cada combate: muita armadura por pouca mana. Cada golpe recebido gasta uma carga.", ru = "Держите «Внутренний огонь» перед каждым боем: много брони за мало маны. Каждый удар по вам тратит один заряд." }
    },
    {
      level = 13,
      text = { de = "Ab 13 gibt es Großer Magiezauberstab aus der Verzauberkunst, deutlich stärker als der kleine Stab.", en = "From 13 Enchanting offers Greater Magic Wand, clearly stronger than the small wand.", fr = "Dès 13, l’Enchantement propose Baguette magique supérieure, nettement plus forte que la petite baguette.", es = "Desde el 13 Encantamiento ofrece Varita mágica superior, bastante más fuerte que la varita pequeña.", pt = "A partir do 13 o Encantamento oferece Varinha Mágica Maior, bem mais forte que a varinha pequena.", ru = "С 13-го наложение чар дает «Большой магический жезл» — заметно сильнее малого жезла." }
    },
    {
      level = 14,
      text = { de = "Psychischer Schrei nur im Notfall und am besten auf freier Fläche: Fliehende Gegner holen leicht weitere dazu.", en = "Use Psychic Scream only in emergencies and preferably in open ground: fleeing enemies easily pull others.", fr = "Cri psychique seulement en urgence et de préférence à découvert : les ennemis en fuite en attirent facilement d’autres.", es = "Usa Alarido psíquico solo en emergencias y mejor en campo abierto: los enemigos que huyen atraen a otros con facilidad.", pt = "Use Grito Psíquico só em emergências e de preferência em campo aberto: inimigos em fuga puxam outros com facilidade.", ru = "«Ментальный крик» только в крайнем случае и лучше на открытом месте: бегущие враги легко приводят других." }
    },
    {
      level = 20,
      text = { de = "Ab jetzt ersetzt Gedankenschinden Heilige Pein als Füller; lass ihn voll durchlaufen. Neu für alle Priester: Verschlingende Seuche (heilt dich) und Furchtzauberschutz.", en = "From now on Mind Flay replaces Smite as your filler; let it run in full. New for every priest: Devouring Plague (heals you) and Fear Ward.", fr = "Désormais, Fouet mental remplace Châtiment comme sort de remplissage ; laissez-le aller au bout. Nouveau pour tous les prêtres : Peste dévorante (vous soigne) et Gardien de peur.", es = "A partir de ahora Despelleje mental sustituye a Acometida como relleno; deja que termine. Nuevo para todos los sacerdotes: Peste devoradora (te sana) y Custodia de miedo.", pt = "A partir de agora Açoite Mental substitui Punição como preenchimento; deixe ir até o fim. Novo para todos os sacerdotes: Peste Devoradora (cura você) e Proteção contra Medo.", ru = "Теперь «Пытка разума» заменяет «Кара»; доводите его до конца. Новое для всех жрецов: «Всепожирающая чума» (лечит вас) и «Защита от страха»." }
    },
    {
      level = 20,
      text = { de = "Schattenschild hält 10 Min. und hat 3 Aufladungen: vor jedem Kampf aktiv halten, die Rückschläge verursachen keine Bedrohung.", en = "Shadowguard lasts 10 min with 3 charges: keep it up before every fight; its strikes cause no threat.", fr = "Garde de l'ombre dure 10 min avec 3 charges : gardez-le actif avant chaque combat ; ses ripostes ne génèrent pas de menace.", es = "Guardia de las Sombras dura 10 min con 3 cargas: mantenlo antes de cada combate; sus golpes no generan amenaza.", pt = "Guarda Sombrio dura 10 min com 3 cargas: mantenha antes de cada combate; seus golpes não geram ameaça.", ru = "«Страж Тьмы» действует 10 мин. и имеет 3 заряда: держите перед каждым боем, ответные удары не создают угрозы." },
      races = { "TROLL" }
    },
    {
      level = 20,
      text = { de = "Dunkles Opfer tauscht über 15 Sek. Gesundheit gegen Mana (plus deine Willenskraft), 10 Min. Abklingzeit: danach heilen statt trinken.", en = "Dark Sacrifice trades Health for Mana (plus your Spirit) over 15 sec, 10 min cooldown: heal up afterwards instead of drinking.", fr = "Sombre sacrifice échange de la vie contre du mana (plus votre Esprit) en 15 s, recharge de 10 min : soignez-vous ensuite au lieu de boire.", es = "Sacrificio oscuro cambia salud por maná (más tu Espíritu) en 15 s, 10 min de reutilización: después sánate en vez de beber.", pt = "Sacrifício Sombrio troca vida por mana (mais seu Espírito) em 15 s, recarga de 10 min: depois cure-se em vez de beber.", ru = "«Темная жертва» за 15 сек. меняет здоровье на ману (плюс ваш дух), восстановление 10 мин.: потом лечитесь вместо питья." },
      races = { "UNDEAD" }
    },
    {
      level = 24,
      text = { de = "Eine Quest in Blackfathom-Tiefe belohnt dich mit einem der besten Zauberstäbe für die 20er- und 30er-Stufen. Lass den Dungeon nicht aus.", en = "A quest in Blackfathom Deeps rewards one of the best wands for your 20s and 30s. Do not skip the dungeon.", fr = "Une quête des Profondeurs de Brassenoire offre l’une des meilleures baguettes pour les niveaux 20 et 30. Ne sautez pas ce donjon.", es = "Una misión de Cavernas de Brazanegra recompensa con una de las mejores varitas para los niveles 20 y 30. No te saltes la mazmorra.", pt = "Uma missão de Profundezas Negras dá uma das melhores varinhas para os níveis 20 e 30. Não pule a masmorra.", ru = "Задание в Непроглядная Пучина дает один из лучших жезлов для 20–30-х уровней. Не пропускайте подземелье." }
    },
    {
      level = 25,
      text = { de = "Vampirumarmung auf jeden Gegner: Es heilt dich und die Gruppe aus deinem Schattenschaden, und stirbt das Ziel, löst es Willensentzug auch ohne deinen Todesstoß aus. In Gruppen ist das besonders wertvoll.", en = "Vampiric Embrace on every enemy: it heals you and the party from your Shadow damage, and when the target dies it triggers Spirit Tap even without your killing blow. Especially valuable in groups.", fr = "Etreinte vampirique sur chaque ennemi : il vous soigne avec le groupe grâce à vos dégâts d’Ombre et, à la mort de la cible, déclenche Connexion spirituelle même sans votre coup fatal. Très utile en groupe.", es = "Unirse a vampírica en cada enemigo: os sana a ti y al grupo con tu daño de Sombras y, al morir el objetivo, activa Transfusión de espíritu aunque no des el golpe final. Muy valioso en grupo.", pt = "Abraço Vampírico em cada inimigo: cura você e o grupo com seu dano de Sombra e, quando o alvo morre, ativa Transfusão de Espírito mesmo sem seu golpe final. Muito valioso em grupo.", ru = "«Объятия вампира» на каждого врага: лечит вас и группу от вашего урона от тьмы, а смерть цели запускает «Захват духа» даже без вашего добивания. Особенно ценно в группе." }
    },
    {
      level = 30,
      text = { de = "Göttlicher Willen gibt es jetzt für alle Priester beim Lehrer: Willenskraft-Buff für dich und die Gruppe. Stille unterbricht Heiler und Zauberer unter den Gegnern.", en = "Divine Spirit is now trained by every priest: a Spirit buff for you and your party. Silence interrupts enemy healers and casters.", fr = "Esprit divin s’apprend désormais pour tous les prêtres : un bonus d’Esprit pour vous et le groupe. Silence interrompt soigneurs et lanceurs ennemis.", es = "Espíritu divino ya lo aprenden todos los sacerdotes: un beneficio de Espíritu para ti y el grupo. Silencio interrumpe a sanadores y lanzadores enemigos.", pt = "Espírito Divino agora é ensinado a todo sacerdote: um bônus de Espírito para você e o grupo. Silêncio interrompe curadores e lançadores inimigos.", ru = "«Божественный дух» теперь изучают все жрецы: усиление духа для вас и группы. «Молчание» прерывает вражеских лекарей и заклинателей." }
    },
    {
      level = 32,
      text = { de = "Schattenwort: Tod nur als Todesstoß: Überlebt das Ziel, verlierst du 30 % deiner maximalen Gesundheit (bei einem Fehlschlag nichts). 18 Sek. Abklingzeit.", en = "Use Shadow Word: Death only as a finisher: if the target survives you lose 30% of your maximum Health (nothing on a miss). 18 sec cooldown.", fr = "Mot de l’ombre : Mort uniquement pour achever : si la cible survit, vous perdez 30 % de votre vie maximale (rien en cas d’échec). Recharge de 18 s.", es = "Usa Palabra de las Sombras: muerte solo para rematar: si el objetivo sobrevive pierdes el 30 % de tu salud máxima (nada si fallas). 18 s de reutilización.", pt = "Use Palavra Sombria: Morte só para finalizar: se o alvo sobreviver, você perde 30% da vida máxima (nada se errar). Recarga de 18 s.", ru = "«Слово Тьмы: Смерть» только для добивания: если цель выживет, вы теряете 30% максимального здоровья (при промахе — ничего). Восстановление 18 сек." }
    },
    {
      level = 40,
      text = { de = "Schattengestalt: Ab jetzt Schattenwort: Schmerz, Gedankenschlag und Schattenwort: Tod wenn verfügbar, dazwischen Gedankenschinden. Zum Heilen musst du die Form verlassen.", en = "Shadowform: from now on Shadow Word: Pain, Mind Blast and Shadow Word: Death when ready, Mind Flay in between. To heal you must leave the form.", fr = "Forme d'Ombre : désormais Mot de l'ombre : Douleur, Attaque mentale et Mot de l’ombre : Mort dès qu’ils sont prêts, Fouet mental entre-temps. Pour soigner, quittez la forme.", es = "Forma de las Sombras: a partir de ahora Palabra de las Sombras: Dolor, Explosión mental y Palabra de las Sombras: muerte cuando estén listos, Despelleje mental entre medias. Para sanar debes salir de la forma.", pt = "Forma de Sombra: a partir de agora Palavra Sombria: Dor, Impacto Mental e Palavra Sombria: Morte quando prontos, Açoite Mental entre eles. Para curar, saia da forma.", ru = "«Облик Тьмы»: теперь «Слово Тьмы: Боль», «Взрыв разума» и «Слово Тьмы: Смерть» по готовности, между ними «Пытка разума». Чтобы лечить, выйдите из облика." }
    },
    {
      level = 41,
      text = { de = "Die nächsten Punkte gehen in Disziplin: zuerst Zauberstab-Spezialisierung, dann Zwillingsdisziplinen. Der Zauberstab bleibt dein Mittel, um Gegner ohne Mana zu erledigen.", en = "Your next points go into Discipline: Wand Specialization first, then Twin Disciplines. The wand stays your way to finish enemies without spending Mana.", fr = "Les points suivants vont en Discipline : d’abord Spécialisation Baguette, puis Disciplines jumelles. La baguette reste votre moyen d’achever sans dépenser de mana.", es = "Los siguientes puntos van a Disciplina: primero Especialización en varitas, luego Disciplinas gemelas. La varita sigue siendo tu forma de rematar sin gastar maná.", pt = "Os próximos pontos vão para Disciplina: primeiro Especialização em Varinha, depois Disciplinas Gêmeas. A varinha continua sendo seu jeito de finalizar sem gastar mana.", ru = "Следующие очки идут в Послушание: сначала «Специализация на жезлах», затем «Две дисциплины». Жезл по-прежнему добивает врагов без траты маны." }
    },
    {
      level = 48,
      text = { de = "Gebet der Seelenstärke bufft die ganze Gruppe auf einmal, verbraucht aber Hochheilige Kerze. Allein reicht Machtwort: Seelenstärke.", en = "Prayer of Fortitude buffs the whole party at once but uses Sacred Candle. Solo, Power Word: Fortitude is enough.", fr = "Prière de robustesse renforce tout le groupe d’un coup mais consomme Bougie sacrée. En solo, Mot de pouvoir : Robustesse suffit.", es = "Rezo de entereza refuerza a todo el grupo a la vez, pero gasta Vela sacra. En solitario basta Palabra de poder: entereza.", pt = "Prece da Fortitude fortalece o grupo todo de uma vez, mas gasta Vela Sacra. Sozinho, Palavra de Poder: Fortitude basta.", ru = "«Молитва стойкости» усиливает всю группу сразу, но тратит «Священная свеча». В одиночку хватает «Слово силы: Стойкость»." }
    },
    {
      level = 55,
      text = { de = "Die Schwarzschlundfeste in Azshara (55–60) ist einer der beiden neuen Dungeons für die Höchststufe.", en = "Blackmaw Hold in Azshara (55–60) is one of the two new dungeons for the level cap.", fr = "Repaire des Noiregueules en Azshara (55–60) est l’un des deux nouveaux donjons pour le niveau maximum.", es = "Bastión Faucenegra en Azshara (55–60) es una de las dos mazmorras nuevas para el nivel máximo.", pt = "Gruta Bocanera em Azshara (55–60) é uma das duas masmorras novas para o nível máximo.", ru = "Крепость Черночревов в Азшара (55–60) — одно из двух новых подземелий для максимального уровня." }
    },
    {
      level = 58,
      text = { de = "Die Terrasse des Formers im Un'Goro-Krater (58–60) ist der zweite neue Dungeon. Für Onyxias Hort brauchst du eine lange Questreihe durch Blackrocktiefen und Blackrockspitze: früh anfangen.", en = "The Shaper's Terrace in Un'Goro Crater (58–60) is the second new dungeon. Onyxia's Lair needs a long quest chain through Blackrock Depths and Blackrock Spire: start early.", fr = "La terrasse du Façonneur dans Cratère d'Un'Goro (58–60) est le second nouveau donjon. Repaire d'Onyxia exige une longue suite de quêtes via Profondeurs de Rochenoire et Pic Rochenoire : commencez tôt.", es = "El Bancal del Creador en Cráter de Un'Goro (58–60) es la segunda mazmorra nueva. Guarida de Onyxia exige una larga cadena por Profundidades de Roca Negra y Cumbre de Roca Negra: empieza pronto.", pt = "O Terraço do Moldador em Cratera Un'Goro (58–60) é a segunda masmorra nova. Covil de Onyxia exige uma longa série de missões por Abismo Rocha Negra e Pico da Rocha Negra: comece cedo.", ru = "Терраса Создателя в Кратер Ун'Горо (58–60) — второе новое подземелье. Для Логово Ониксии нужна длинная цепочка через Глубины Черной горы и Вершина Черной горы: начинайте заранее." }
    },
    {
      level = 60,
      text = { de = "Auf 60 heilen die meisten Priester im Schlachtzug. Lern die Heilig-Verteilung aus den Endgame-Notizen als zweite Talentverteilung und behalte Schatten zum Farmen.", en = "At 60 most priests heal in raids. Learn the Holy build from the Endgame notes as your second spec and keep Shadow for farming.", fr = "Au niveau 60, la plupart des prêtres soignent en raid. Prenez la répartition Sacré des notes Endgame en seconde spécialisation et gardez Ombre pour farmer.", es = "En el 60 la mayoría de sacerdotes sana en banda. Aprende la distribución Sagrado de las notas de Endgame como segunda especialización y guarda Sombra para farmear.", pt = "No 60 a maioria dos sacerdotes cura em raides. Use a distribuição Sagrado das notas de Endgame como segunda especialização e mantenha Sombra para farmar.", ru = "На 60-м большинство жрецов лечит в рейдах. Возьмите распределение Света из заметок Endgame второй специализацией, а Тьму оставьте для фарма." }
    }
  },
  notes = {
    {
      title = { de = "Spielweise", en = "Play style", fr = "Style de jeu", es = "Estilo de juego", pt = "Estilo de jogo", ru = "Стиль игры" },
      text = { de = "Allein levelt ein Priester am schnellsten mit Schattentalenten: Schaden über Zeit, Gedankenschlag, ab 20 Gedankenschinden und ab 40 Schattengestalt. Bis 40 macht der Zauberstab einen großen Teil deines Schadens, Willensentzug hält dein Mana oben. Ab 25 heilt dich Vampirumarmung nebenbei, in Dungeons auch die Gruppe.", en = "Solo, a priest levels fastest with Shadow talents: damage over time, Mind Blast, Mind Flay from 20 and Shadowform from 40. Until 40 the wand does a large share of your damage and Spirit Tap keeps your Mana up. From 25 Vampiric Embrace heals you on the side, and your party in dungeons.", fr = "En solo, un prêtre monte le plus vite avec les talents Ombre : dégâts sur la durée, Attaque mentale, Fouet mental dès 20 et Forme d'Ombre dès 40. Jusqu’à 40, la baguette fait une grande part des dégâts et Connexion spirituelle entretient votre mana. Dès 25, Etreinte vampirique vous soigne en passant, et le groupe en donjon.", es = "En solitario, un sacerdote sube más rápido con talentos de Sombra: daño en el tiempo, Explosión mental, Despelleje mental desde el 20 y Forma de las Sombras desde el 40. Hasta el 40 la varita hace gran parte del daño y Transfusión de espíritu mantiene tu maná. Desde el 25 Unirse a vampírica te sana de paso, y al grupo en mazmorras.", pt = "Sozinho, um sacerdote sobe mais rápido com talentos de Sombra: dano ao longo do tempo, Impacto Mental, Açoite Mental a partir do 20 e Forma de Sombra a partir do 40. Até o 40 a varinha faz boa parte do dano e Transfusão de Espírito mantém sua mana. A partir do 25 Abraço Vampírico cura você de quebra, e o grupo em masmorras.", ru = "В одиночку жрец быстрее всего качается с талантами Тьмы: периодический урон, «Взрыв разума», с 20-го «Пытка разума», с 40-го «Облик Тьмы». До 40-го жезл дает большую часть урона, а «Захват духа» поддерживает ману. С 25-го «Объятия вампира» попутно лечит вас, а в подземельях и группу." }
    },
    {
      title = { de = "Mana und Willenskraft", en = "Mana and Spirit", fr = "Mana et Esprit", es = "Maná y Espíritu", pt = "Mana e Espírito", ru = "Мана и дух" },
      text = { de = "Dein Mana kommt beim Leveln aus Willenskraft: Willensentzug verdoppelt sie nach jedem Kill, Dunkle Inspiration legt nach Gedankenschlag und Gedankenschinden etwas drauf, Meditation lässt die Regeneration beim Zaubern weiterlaufen. Hör rechtzeitig auf zu zaubern und erledige Gegner mit dem Zauberstab.", en = "While levelling your Mana comes from Spirit: Spirit Tap doubles it after every kill, Dark Inspiration adds some after Mind Blast and Mind Flay, and Meditation keeps regeneration going while casting. Stop casting in time and finish enemies with the wand.", fr = "En montée de niveau, votre mana vient de l’Esprit : Connexion spirituelle le double après chaque victime, Sombre inspiration en ajoute après Attaque mentale et Fouet mental, Méditation maintient la régénération pendant les incantations. Arrêtez les sorts à temps et achevez à la baguette.", es = "Al subir de nivel tu maná viene del Espíritu: Transfusión de espíritu lo duplica tras cada muerte, Inspiración macabra añade algo tras Explosión mental y Despelleje mental, y Meditación mantiene la regeneración al lanzar. Deja de lanzar a tiempo y remata con la varita.", pt = "Ao subir de nível sua mana vem do Espírito: Transfusão de Espírito o dobra após cada abate, Inspiração Sombria soma um pouco após Impacto Mental e Açoite Mental, e Meditação mantém a regeneração ao lançar. Pare de lançar na hora certa e finalize com a varinha.", ru = "При прокачке мана идет от духа: «Захват духа» удваивает его после каждого убийства, «Темное воодушевление» добавляет после «Взрыв разума» и «Пытка разума», «Медитация» сохраняет восполнение во время применения. Вовремя прекращайте применять заклинания и добивайте жезлом." }
    },
    {
      title = { de = "Was in Forever anders ist", en = "What is different in Forever", fr = "Ce qui change dans Forever", es = "Qué cambia en Forever", pt = "O que muda no Forever", ru = "Что изменилось в Forever" },
      text = { de = "Alle Völker lernen Furchtzauberschutz und Verschlingende Seuche auf Stufe 20, Göttlicher Willen auf 30 und Schattenwort: Tod auf 32. Jedes Volk hat zwei eigene Priesterzauber aus Quests auf 10 und 20. Neu sind Sühne und Gebet der Besserung (Talente), Erneuerung mehrerer Priester wirkt gleichzeitig, Gebet der Heilung heilt die Gruppe des Ziels. Zauberstäbe profitieren nicht mehr von Zauberschaden.", en = "Every race learns Fear Ward and Devouring Plague at level 20, Divine Spirit at 30 and Shadow Word: Death at 32. Each race has two priest spells of its own from quests at 10 and 20. Penance and Prayer of Mending are new talents, Renew from several priests stacks on one target, and Prayer of Healing heals the target’s party. Wands no longer benefit from Spell Damage.", fr = "Tous les peuples apprennent Gardien de peur et Peste dévorante au niveau 20, Esprit divin à 30 et Mot de l’ombre : Mort à 32. Chaque peuple a deux sorts de prêtre propres, obtenus par quête à 10 et 20. Pénitence et Prière de guérison sont de nouveaux talents, Rénovation de plusieurs prêtres se cumule et Prière de soins soigne le groupe de la cible. Les baguettes ne profitent plus des dégâts des sorts.", es = "Todas las razas aprenden Custodia de miedo y Peste devoradora al nivel 20, Espíritu divino al 30 y Palabra de las Sombras: muerte al 32. Cada raza tiene dos hechizos de sacerdote propios por misión al 10 y al 20. Penitencia y Rezo de alivio son talentos nuevos, Renovar de varios sacerdotes se acumula y Rezo de curación sana al grupo del objetivo. Las varitas ya no se benefician del daño con hechizos.", pt = "Todas as raças aprendem Proteção contra Medo e Peste Devoradora no nível 20, Espírito Divino no 30 e Palavra Sombria: Morte no 32. Cada raça tem dois feitiços de sacerdote próprios por missão no 10 e no 20. Penitência e Prece da Recomposição são talentos novos, Renovar de vários sacerdotes se acumula e Prece de Cura cura o grupo do alvo. Varinhas não se beneficiam mais de dano mágico.", ru = "Все расы изучают «Защита от страха» и «Всепожирающая чума» на 20-м уровне, «Божественный дух» на 30-м и «Слово Тьмы: Смерть» на 32-м. У каждой расы два собственных заклинания жреца из заданий на 10-м и 20-м. «Исповедь» и «Молитва восстановления» — новые таланты, «Обновление» нескольких жрецов действует одновременно, «Молитва исцеления» лечит группу цели. Жезлы больше не усиливаются уроном от заклинаний." }
    },
    {
      title = { de = "Talentpfad und Alternative", en = "Talent path and alternative", fr = "Voie de talents et variante", es = "Ruta de talentos y alternativa", pt = "Rota de talentos e alternativa", ru = "Путь талантов и вариант" },
      text = { de = "Bis 40 gehen alle Punkte in Schatten, damit Schattengestalt auf 40 kommt; danach Disziplin für Zauberstab, Spontanzauber und Mana. Manche Guides nehmen Zauberstab-Spezialisierung gleich auf 10 und 11: dann trifft der Zauberstab früher stärker, Schattengestalt kommt aber erst auf 42.", en = "Until 40 every point goes into Shadow so Shadowform arrives at 40; after that Discipline for wand, instant spells and Mana. Some guides take Wand Specialization right at 10 and 11: the wand hits harder earlier, but Shadowform only comes at 42.", fr = "Jusqu’à 40, tous les points vont en Ombre pour obtenir Forme d'Ombre à 40 ; ensuite Discipline pour la baguette, les sorts instantanés et le mana. Certains guides prennent Spécialisation Baguette dès 10 et 11 : la baguette frappe plus fort plus tôt, mais Forme d'Ombre n’arrive qu’à 42.", es = "Hasta el 40 todos los puntos van a Sombra para tener Forma de las Sombras en el 40; después Disciplina para varita, instantáneos y maná. Algunas guías toman Especialización en varitas ya en el 10 y 11: la varita pega más antes, pero Forma de las Sombras llega en el 42.", pt = "Até o 40 todos os pontos vão para Sombra para ter Forma de Sombra no 40; depois Disciplina para varinha, instantâneos e mana. Alguns guias pegam Especialização em Varinha já no 10 e 11: a varinha bate mais forte antes, mas Forma de Sombra só vem no 42.", ru = "До 40-го все очки идут в Тьму, чтобы получить «Облик Тьмы» на 40-м; затем Послушание для жезла, мгновенных заклинаний и маны. Некоторые гайды берут «Специализация на жезлах» сразу на 10-м и 11-м: жезл раньше бьет сильнее, но «Облик Тьмы» придет лишь на 42-м." }
    },
    {
      title = { de = "Heilen als Schattenpriester", en = "Healing as a Shadow priest", fr = "Soigner en prêtre Ombre", es = "Sanar como sacerdote de Sombra", pt = "Curar como sacerdote de Sombra", ru = "Лечение в облике Тьмы" },
      text = { de = "Mit Schattentalenten kannst du bis 60 Dungeons heilen, nur weniger sparsam als mit Heiltalenten. Verlass dafür Schattengestalt, nimm genug Wasser mit und setz auf Machtwort: Schild, Erneuerung, Heilen und Blitzheilung. Ab 40 lohnt eine zweite Talentverteilung für Heilig oder Disziplin.", en = "With Shadow talents you can heal dungeons up to 60, just less efficiently than with healing talents. Leave Shadowform for it, bring enough water and rely on Power Word: Shield, Renew, Heal and Flash Heal. From 40 a second Holy or Discipline spec pays off.", fr = "Avec les talents Ombre, vous pouvez soigner en donjon jusqu’à 60, mais moins économiquement qu’avec des talents de soins. Quittez Forme d'Ombre, prenez assez d’eau et misez sur Mot de pouvoir : Bouclier, Rénovation, Soins et Soins rapides. Dès 40, une seconde spécialisation Sacré ou Discipline est rentable.", es = "Con talentos de Sombra puedes sanar mazmorras hasta el 60, solo que gastando más maná que con talentos de sanación. Sal de Forma de las Sombras, lleva agua suficiente y usa Palabra de poder: escudo, Renovar, Curar y Destello curativo. Desde el 40 compensa una segunda especialización Sagrado o Disciplina.", pt = "Com talentos de Sombra você pode curar masmorras até o 60, só que com menos eficiência que com talentos de cura. Saia de Forma de Sombra, leve água suficiente e use Palavra de Poder: Escudo, Renovar, Cura e Cura Célere. A partir do 40 vale uma segunda especialização Sagrado ou Disciplina.", ru = "С талантами Тьмы можно лечить подземелья до 60-го, лишь менее экономно, чем с талантами лечения. Выйдите из «Облик Тьмы», возьмите достаточно воды и используйте «Слово силы: Щит», «Обновление», «Исцеление» и «Быстрое исцеление». С 40-го окупается вторая специализация Света или Послушания." }
    },
    {
      title = { de = "Volk: Mensch", en = "Race: Human", fr = "Race : Humain", es = "Raza: Humano", pt = "Raça: Humano", ru = "Раса: Человек" },
      text = { de = "Unbeugsamkeit gibt +10 % Willenskraft, die Willensentzug noch einmal verdoppelt; Gnadenlos +1 % kritische Chance. Priesterzauber: Göttliche Anmut (Stufe 10) heilt sofort einen Verbündeten unter 50 % Gesundheit und hebt die 15-Sek.-Sperre nach Machtwort: Schild auf, 10 Min. Abklingzeit; Rückkopplung (Stufe 20) verbrennt Angreifern, die dich mit Zaubern treffen, Mana.", en = "The Human Spirit gives +10% Spirit, which Spirit Tap doubles again; Ruthless +1% critical chance. Priest spells: Divine Grace (level 10) instantly heals an ally below 50% Health and lifts the 15 sec block after Power Word: Shield, 10 min cooldown; Feedback (level 20) burns Mana of attackers whose spells hit you.", fr = "L'esprit humain donne +10 % d’Esprit, que Connexion spirituelle double encore ; Impitoyabilité +1 % de chances de critique. Sorts de prêtre : Grâce divine (niveau 10) soigne instantanément un allié sous 50 % de vie et lève le blocage de 15 s après Mot de pouvoir : Bouclier, recharge de 10 min ; Réaction (niveau 20) brûle le mana des attaquants dont les sorts vous touchent.", es = "El espíritu humano da +10 % de Espíritu, que Transfusión de espíritu vuelve a duplicar; Crueldad +1 % de prob. de crítico. Hechizos de sacerdote: Gracia divina (nivel 10) sana al instante a un aliado por debajo del 50 % de salud y levanta el bloqueo de 15 s tras Palabra de poder: escudo, 10 min de reutilización; Rebote (nivel 20) quema maná de los atacantes cuyos hechizos te alcanzan.", pt = "O Espírito Humano dá +10% de Espírito, que Transfusão de Espírito dobra de novo; Impiedoso +1% de chance de crítico. Feitiços de sacerdote: Graça Divina (nível 10) cura na hora um aliado abaixo de 50% de vida e remove o bloqueio de 15 s após Palavra de Poder: Escudo, recarga de 10 min; Ciclo Elétrico (nível 20) queima mana de atacantes cujos feitiços atingem você.", ru = "«Человеческий дух» дает +10% к духу, который «Захват духа» еще удваивает; «Беспощадность» +1% к шансу крита. Заклинания жреца: «Божественное покровительство» (10-й уровень) мгновенно лечит союзника ниже 50% здоровья и снимает 15-секундный запрет после «Слово силы: Щит», восстановление 10 мин.; «Ответная реакция» (20-й уровень) сжигает ману атакующих, чьи заклинания попадают по вам." },
      races = { "HUMAN" }
    },
    {
      title = { de = "Volk: Zwerg", en = "Race: Dwarf", fr = "Race : Nain", es = "Raza: Enano", pt = "Raça: Anão", ru = "Раса: Дворф" },
      text = { de = "Präzision des Handwerkers gibt +1 % Trefferchance, Steingestalt entfernt Gift, Krankheit und Blutung und senkt körperlichen Schaden 8 Sek. um 10 %. Priesterzauber: Verzweifeltes Gebet (Stufe 10) heilt dich sofort, 10 Min. Abklingzeit; Züchtigung (Stufe 20) macht Heiligschaden und wurzelt einen Humanoiden bis zu 2 Sek. fest, 2 Min. Abklingzeit.", en = "Artisan's Precision gives +1% hit chance, Stoneform removes poisons, diseases and bleeds and cuts Physical damage by 10% for 8 sec. Priest spells: Desperate Prayer (level 10) heals you instantly, 10 min cooldown; Chastise (level 20) deals Holy damage and roots a humanoid for up to 2 sec, 2 min cooldown.", fr = "Précision artisanale donne +1 % de chances de toucher, Forme de pierre retire poisons, maladies et saignements et réduit les dégâts physiques de 10 % pendant 8 s. Sorts de prêtre : Prière du désespoir (niveau 10) vous soigne instantanément, recharge de 10 min ; Châtiment (niveau 20) inflige des dégâts du Sacré et immobilise un humanoïde jusqu’à 2 s, recharge de 2 min.", es = "Precisión de artesano da +1 % de prob. de golpe, Petraforma quita venenos, enfermedades y sangrados y reduce el daño físico un 10 % durante 8 s. Hechizos de sacerdote: Rezo desesperado (nivel 10) te sana al instante, 10 min de reutilización; Castigar (nivel 20) hace daño Sagrado e inmoviliza a un humanoide hasta 2 s, 2 min de reutilización.", pt = "Precisão do Artífice dá +1% de chance de acerto, Forma de Pedra remove veneno, doença e sangramento e reduz o dano físico em 10% por 8 s. Feitiços de sacerdote: Prece Desesperada (nível 10) cura você na hora, recarga de 10 min; Castigar (nível 20) causa dano Sagrado e enraíza um humanoide por até 2 s, recarga de 2 min.", ru = "«Точность мастера» дает +1% к меткости, «Каменная форма» снимает яды, болезни и кровотечения и на 8 сек. снижает физический урон на 10%. Заклинания жреца: «Молитва отчаяния» (10-й уровень) мгновенно лечит вас, восстановление 10 мин.; «Воздаяние» (20-й уровень) наносит урон от света и обездвиживает гуманоида до 2 сек., восстановление 2 мин." },
      races = { "DWARF" }
    },
    {
      title = { de = "Volk: Nachtelf", en = "Race: Night Elf", fr = "Race : Elfe de la nuit", es = "Raza: Elfo de la noche", pt = "Raça: Elfo Noturno", ru = "Раса: Ночной эльф" },
      text = { de = "Elunes Licht gibt 15 Sek. lang +10 % kritische Chance (3 Min.): mit Gedankenschlag und Schattenwort: Tod nutzen. Schattenmimik zum ungestörten Ausruhen. Priesterzauber: Sternensplitter (Stufe 10) kanalisiert Arkanschaden über 6 Sek., 30 Sek. Abklingzeit; Elunes Anmut (Stufe 20) halbiert 15 Sek. lang die Chance, von Nah- und Fernkampf getroffen zu werden.", en = "Elune's Light gives +10% critical chance for 15 sec (3 min): use it with Mind Blast and Shadow Word: Death. Shadowmeld lets you rest undisturbed. Priest spells: Starshards (level 10) channels Arcane damage over 6 sec, 30 sec cooldown; Elune's Grace (level 20) halves the chance to be hit by melee and ranged attacks for 15 sec.", fr = "Lumière d’Élune donne +10 % de chances de critique pendant 15 s (3 min) : avec Attaque mentale et Mot de l’ombre : Mort. Camouflage dans l'ombre pour vous reposer tranquille. Sorts de prêtre : Eclats stellaires (niveau 10) canalise des dégâts des Arcanes sur 6 s, recharge de 30 s ; Grâce d'Elune (niveau 20) réduit de moitié les chances d’être touché en mêlée et à distance pendant 15 s.", es = "Luz de Elune da +10 % de prob. de crítico durante 15 s (3 min): úsalo con Explosión mental y Palabra de las Sombras: muerte. Fusión de las Sombras para descansar sin molestias. Hechizos de sacerdote: Fragmentos estelares (nivel 10) canaliza daño Arcano durante 6 s, 30 s de reutilización; Gracia de Elune (nivel 20) reduce a la mitad la prob. de recibir golpes cuerpo a cuerpo y a distancia durante 15 s.", pt = "Luz de Eluna dá +10% de chance de crítico por 15 s (3 min): use com Impacto Mental e Palavra Sombria: Morte. Fusão Sombria para descansar sem ser incomodado. Feitiços de sacerdote: Fragmentos Estelares (nível 10) canaliza dano Arcano por 6 s, recarga de 30 s; A graça de Eluna (nível 20) reduz pela metade a chance de ser atingido corpo a corpo e à distância por 15 s.", ru = "«Свет Элуны» дает +10% к шансу крита на 15 сек. (3 мин.): вместе с «Взрыв разума» и «Слово Тьмы: Смерть». «Слиться с тенью» — отдых без помех. Заклинания жреца: «Звездные осколки» (10-й уровень) — поддерживаемый урон от тайной магии за 6 сек., восстановление 30 сек.; «Благодать Элуны» (20-й уровень) на 15 сек. вдвое снижает шанс попадания по вам в ближнем и дальнем бою." },
      races = { "NIGHTELF" }
    },
    {
      title = { de = "Volk: Gnom", en = "Race: Gnome", fr = "Race : Gnome", es = "Raza: Gnomo", pt = "Raça: Gnomo", ru = "Раса: Гном" },
      text = { de = "Heureka! macht 8 Sek. lang direkte Schadens- und Heilzauber 10 % billiger und 10 % stärker; kanalisierte Zauber wie Gedankenschinden zählen, Schaden über Zeit nicht. Wacher Geist gibt +5 % Mana, Entfesselungskünstler löst Verlangsamungen. Priesterzauber: Verwirrender Lichtblitz (Stufe 10) verwirrt bis zu 5 Gegner; Notfallplan (Stufe 20) schützt einen Verbündeten, der unter 35 % Gesundheit fällt, mit Schild und Heilung über Zeit.", en = "Eureka! makes direct damage and healing spells 10% cheaper and 10% stronger for 8 sec; channelled spells such as Mind Flay count, damage over time does not. Expansive Mind gives +5% Mana, Escape Artist breaks slows. Priest spells: Confounding Flash (level 10) confuses up to 5 enemies; Contingency Plan (level 20) protects an ally who drops below 35% Health with a shield and a heal over time.", fr = "Eurêka ! rend les sorts directs de dégâts et de soins 10 % moins chers et 10 % plus forts pendant 8 s ; les sorts canalisés comme Fouet mental comptent, pas les dégâts sur la durée. Pensée expansive donne +5 % de mana, Maître de l'évasion libère des ralentissements. Sorts de prêtre : Éclair déconcertant (niveau 10) désoriente jusqu’à 5 ennemis ; Plan d’urgence (niveau 20) protège un allié qui passe sous 35 % de vie avec un bouclier et des soins sur la durée.", es = "¡Eureka! hace los hechizos directos de daño y sanación un 10 % más baratos y un 10 % más fuertes durante 8 s; los canalizados como Despelleje mental cuentan, el daño en el tiempo no. Mente expansiva da +5 % de maná, Artista del escape rompe ralentizaciones. Hechizos de sacerdote: Destello desconcertante (nivel 10) desorienta hasta 5 enemigos; Plan de contingencia (nivel 20) protege a un aliado que baja del 35 % de salud con un escudo y sanación en el tiempo.", pt = "Eureca! deixa feitiços diretos de dano e cura 10% mais baratos e 10% mais fortes por 8 s; canalizados como Açoite Mental contam, dano ao longo do tempo não. Mente Expansiva dá +5% de mana, Artista da Fuga quebra lentidão. Feitiços de sacerdote: Clarão Desconcertante (nível 10) confunde até 5 inimigos; Plano de Contingência (nível 20) protege um aliado que cai abaixo de 35% de vida com escudo e cura ao longo do tempo.", ru = "«Эврика!» на 8 сек. удешевляет прямые заклинания урона и лечения на 10% и усиливает на 10%; поддерживаемые, как «Пытка разума», считаются, периодический урон — нет. «Пытливый ум» дает +5% маны, «Мастер побега» снимает замедления. Заклинания жреца: «Ошарашивающая вспышка» (10-й уровень) дезориентирует до 5 врагов; «Запасной план» (20-й уровень) защищает союзника, упавшего ниже 35% здоровья, щитом и исцелением со временем." },
      races = { "GNOME" }
    },
    {
      title = { de = "Volk: Untoter", en = "Race: Undead", fr = "Race : Mort-vivant", es = "Raza: No-muerto", pt = "Raça: Morto-vivo", ru = "Раса: Нежить" },
      text = { de = "Wille der Verlassenen bricht Furcht, Bezauberung und Schlaf; Kannibalismus an Leichen füllt Gesundheit und Mana; Berührung des Grabes entzieht nebenbei Gesundheit. Priesterzauber: Berührung der Schwäche (Stufe 10) trifft den nächsten Nahkämpfer mit Schattenschaden und senkt seine Angriffskraft; Dunkles Opfer (Stufe 20) tauscht Gesundheit gegen Mana.", en = "Will of the Forsaken breaks fear, charm and sleep; Cannibalize on corpses restores Health and Mana; Touch of the Grave drains Health on the side. Priest spells: Touch of Weakness (level 10) hits the next melee attacker with Shadow damage and lowers its Attack Power; Dark Sacrifice (level 20) trades Health for Mana.", fr = "Volonté des Réprouvés rompt peur, charme et sommeil ; Cannibalisme sur les cadavres rend vie et mana ; Toucher du tombeau draine de la vie au passage. Sorts de prêtre : Toucher de faiblesse (niveau 10) inflige des dégâts d’Ombre au prochain attaquant en mêlée et réduit sa puissance d’attaque ; Sombre sacrifice (niveau 20) échange de la vie contre du mana.", es = "Voluntad de los Renegados rompe miedo, hechizo y sueño; Canibalizar sobre cadáveres recupera salud y maná; Toque de la tumba drena salud de paso. Hechizos de sacerdote: Toque de debilidad (nivel 10) hace daño de Sombras al siguiente atacante cuerpo a cuerpo y le baja el poder de ataque; Sacrificio oscuro (nivel 20) cambia salud por maná.", pt = "Determinação dos Renegados quebra medo, encanto e sono; Canibalizar em cadáveres recupera vida e mana; Toque do Túmulo drena vida de quebra. Feitiços de sacerdote: Toque de Fraqueza (nível 10) causa dano de Sombra ao próximo atacante corpo a corpo e reduz seu Poder de Ataque; Sacrifício Sombrio (nível 20) troca vida por mana.", ru = "«Воля Отрекшихся» снимает страх, подчинение и сон; «Каннибализм» на трупах восполняет здоровье и ману; «Могильное касание» попутно похищает здоровье. Заклинания жреца: «Прикосновение слабости» (10-й уровень) наносит урон от тьмы следующему атакующему в ближнем бою и снижает его силу атаки; «Темная жертва» (20-й уровень) меняет здоровье на ману." },
      races = { "UNDEAD" }
    },
    {
      title = { de = "Volk: Troll", en = "Race: Troll", fr = "Race : Troll", es = "Raza: Trol", pt = "Raça: Troll", ru = "Раса: Тролль" },
      text = { de = "Berserker gibt 15 Sek. lang +10 % Zaubertempo (3 Min.); Rasche Regeneration heilt außerhalb des Kampfes 50 % Gesundheit in 6 Sek. Priesterzauber: Verhexung der Schwäche (Stufe 10) senkt die Angriffskraft des Ziels und die Heilung, die es erhält, um 20 %; Schattenschild (Stufe 20) trifft bis zu drei Angreifer mit Schattenschaden.", en = "Berserking gives +10% casting speed for 15 sec (3 min); Rapid Regeneration heals 50% Health in 6 sec out of combat. Priest spells: Hex of Weakness (level 10) lowers the target’s Attack Power and the healing it receives by 20%; Shadowguard (level 20) strikes up to three attackers with Shadow damage.", fr = "Berserker donne +10 % de vitesse d’incantation pendant 15 s (3 min) ; Régénération rapide rend 50 % de la vie en 6 s hors combat. Sorts de prêtre : Maléfice de faiblesse (niveau 10) réduit la puissance d’attaque de la cible et les soins qu’elle reçoit de 20 % ; Garde de l'ombre (niveau 20) frappe jusqu’à trois attaquants de dégâts d’Ombre.", es = "Iracundia da +10 % de velocidad de lanzamiento durante 15 s (3 min); Regeneración rápida recupera un 50 % de salud en 6 s fuera de combate. Hechizos de sacerdote: Maleficio de debilidad (nivel 10) reduce el poder de ataque del objetivo y la sanación que recibe un 20 %; Guardia de las Sombras (nivel 20) golpea hasta a tres atacantes con daño de Sombras.", pt = "Berserk dá +10% de velocidade de lançamento por 15 s (3 min); Regeneração Rápida recupera 50% da vida em 6 s fora de combate. Feitiços de sacerdote: Bagata da Fraqueza (nível 10) reduz o Poder de Ataque do alvo e a cura que ele recebe em 20%; Guarda Sombrio (nível 20) atinge até três atacantes com dano de Sombra.", ru = "«Боевое исступление» на 15 сек. дает +10% к скорости применения (3 мин.); «Быстрая регенерация» вне боя восполняет 50% здоровья за 6 сек. Заклинания жреца: «Обессиливающий сглаз» (10-й уровень) снижает силу атаки цели и получаемое ею исцеление на 20%; «Страж Тьмы» (20-й уровень) поражает до трех атакующих уроном от тьмы." },
      races = { "TROLL" }
    },
    {
      title = { de = "Endgame: Schlachtzüge in Forever", en = "Endgame: raids in Forever", fr = "Endgame : raids dans Forever", es = "Endgame: bandas en Forever", pt = "Endgame: raides no Forever", ru = "Endgame: рейды в Forever" },
      text = { de = "Ab 9. Dezember öffnen drei Schlachtzüge der Stufe 60, alle mit wöchentlicher Sperre: „Barrow Deeps“ (10 Spieler, 8 Bosse) im Hyjal, „Hyjal Summit“ (20 Spieler, 13 Bosse) auf dem Gipfel und Onyxias Hort (40 Spieler) in Marschen von Dustwallow; die beiden neuen Namen stehen noch nicht im Client (zu prüfen). Für Onyxia braucht jeder Drachenfeueramulett im Inventar und sollte Feuerwiderstand sammeln. Weitere klassische Schlachtzüge sind zum Start nicht angekündigt.", en = "From 9 December three level 60 raids open, all with a weekly lockout: “Barrow Deeps” (10 players, 8 bosses) inside Mount Hyjal, “Hyjal Summit” (20 players, 13 bosses) on the summit and Onyxia's Lair (40 players) in Dustwallow Marsh; the two new names are not in the client yet (to verify). For Onyxia everyone needs Drakefire Amulet in their bags and should build Fire resistance. No other classic raids are announced for the start.", fr = "Dès le 9 décembre, trois raids de niveau 60 ouvrent, tous avec verrouillage hebdomadaire : « Barrow Deeps » (10 joueurs, 8 boss) dans Mont Hyjal, « Hyjal Summit » (20 joueurs, 13 boss) au sommet et Repaire d'Onyxia (40 joueurs) dans Marécage d'Âprefange ; les deux nouveaux noms ne sont pas encore dans le client (à vérifier). Pour Onyxia, chacun doit avoir Amulette drakefeu dans ses sacs et accumuler de la résistance au Feu. Aucun autre raid classique n’est annoncé pour le lancement.", es = "Desde el 9 de diciembre abren tres bandas de nivel 60, todas con bloqueo semanal: «Barrow Deeps» (10 jugadores, 8 jefes) en Monte Hyjal, «Hyjal Summit» (20 jugadores, 13 jefes) en la cima y Guarida de Onyxia (40 jugadores) en Marjal Revolcafango; los dos nombres nuevos aún no están en el cliente (por comprobar). Para Onyxia todos necesitan Amuleto Pirodraco en las bolsas y conviene reunir resistencia al Fuego. No se anuncian otras bandas clásicas para el inicio.", pt = "A partir de 9 de dezembro abrem três raides de nível 60, todas com bloqueio semanal: “Barrow Deeps” (10 jogadores, 8 chefes) em Monte Hyjal, “Hyjal Summit” (20 jogadores, 13 chefes) no cume e Covil de Onyxia (40 jogadores) em Pântano Vadeoso; os dois nomes novos ainda não estão no cliente (a verificar). Para Onyxia todos precisam de Amuleto da Chama Dracônica na bolsa e devem juntar resistência a Fogo. Nenhuma outra raide clássica foi anunciada para o início.", ru = "С 9 декабря открываются три рейда 60-го уровня, все с еженедельным сохранением: «Barrow Deeps» (10 игроков, 8 боссов) внутри Гора Хиджал, «Hyjal Summit» (20 игроков, 13 боссов) на вершине и Логово Ониксии (40 игроков) в Пылевые топи; двух новых названий еще нет в клиенте (требует проверки). Для Ониксии каждому нужен «Амулет Пламени дракона» в сумке и сопротивление огню. Других классических рейдов к старту не объявлено." }
    },
    {
      title = { de = "Endgame: Aufgabe des Priesters", en = "Endgame: the priest’s job", fr = "Endgame : rôle du prêtre", es = "Endgame: tarea del sacerdote", pt = "Endgame: papel do sacerdote", ru = "Endgame: задача жреца" },
      text = { de = "Priester sind im Schlachtzug vor allem Heiler: Heilung über Zeit, direkte Heilung und Schilde. Dazu kommen Gruppenbuffs (Gebet der Seelenstärke, Gebet der Willenskraft, Gebet des Schattenschutzes), Furchtzauberschutz gegen Furcht, Magiebannung und Krankheit aufheben. Disziplin bringt Seele der Macht für einen Zauberer, Schatten heilt über Vampirumarmung die eigene Gruppe mit.", en = "In raids priests are mainly healers: heals over time, direct heals and shields. On top come group buffs (Prayer of Fortitude, Prayer of Spirit, Prayer of Shadow Protection), Fear Ward against fear, Dispel Magic and Abolish Disease. Discipline brings Power Infusion for a caster, Shadow heals its own party through Vampiric Embrace.", fr = "En raid, les prêtres sont surtout soigneurs : soins sur la durée, soins directs et boucliers. S’y ajoutent les bonus de groupe (Prière de robustesse, Prière d'Esprit, Prière de protection contre l'Ombre), Gardien de peur contre la peur, Dissipation de la magie et Abolir maladie. Discipline apporte Infusion de puissance pour un lanceur de sorts, Ombre soigne son groupe via Etreinte vampirique.", es = "En banda los sacerdotes son sobre todo sanadores: sanación en el tiempo, sanación directa y escudos. Se suman los beneficios de grupo (Rezo de entereza, Rezo de espíritu, Rezo de protección de las sombras), Custodia de miedo contra el miedo, Disipar magia y Suprimir enfermedad. Disciplina aporta Infusión de poder para un lanzador, Sombra sana a su grupo con Unirse a vampírica.", pt = "Em raides os sacerdotes são principalmente curadores: cura ao longo do tempo, cura direta e escudos. Somam-se os bônus de grupo (Prece da Fortitude, Prece do Espírito, Prece de Proteção Sombria), Proteção contra Medo contra medo, Dissipar Magia e Abolir Doença. Disciplina traz Infusão de Poder para um lançador, Sombra cura o próprio grupo com Abraço Vampírico.", ru = "В рейде жрецы прежде всего лекари: периодическое и прямое исцеление и щиты. Плюс групповые усиления («Молитва стойкости», «Молитва духа», «Молитва Защиты от темной магии»), «Защита от страха» против страха, «Рассеивание заклинаний» и «Снятие болезни». Послушание дает «Придание сил» для заклинателя, Тьма лечит свою группу через «Объятия вампира»." }
    },
    {
      title = { de = "Endgame: Heilig-Talente für Schlachtzüge (18/33/0)", en = "Endgame: Holy raid talents (18/33/0)", fr = "Endgame : talents Sacré pour les raids (18/33/0)", es = "Endgame: talentos Sagrado para bandas (18/33/0)", pt = "Endgame: talentos Sagrado para raides (18/33/0)", ru = "Endgame: таланты Света для рейдов (18/33/0)" },
      text = { de = "Disziplin 18: Zwillingsdisziplinen 5, Mentale Stärke 5, Verbessertes Machtwort: Schild 3, Meditation 3, Innerer Fokus 1, Seelenwehr 1. Heilig 33: Verbesserte Erneuerung 3, Heiligspezialisierung 5, Göttlicher Furor 5, Inspiration 3, Heilige Nova 1, Verbesserte Heilung 3, Heilige Bindung 1, Litanei des Lichts 2, Geist der Erlösung 1, Geistige Führung 5, Spirituelle Heilung 3, Gebet der Besserung 1. Den Kern (Gebet der Besserung, Spirituelle Heilung, Geistige Führung, Litanei des Lichts, Verbesserte Heilung, Verbesserte Erneuerung, Heilige Bindung, Meditation) nennen die Guides übereinstimmend; die übrigen Punkte füllen die Reihen und sind austauschbar, z. B. Zwielichtfokus statt Heiligspezialisierung.", en = "Discipline 18: Twin Disciplines 5, Mental Strength 5, Improved Power Word: Shield 3, Meditation 3, Inner Focus 1, Soul Warding 1. Holy 33: Improved Renew 3, Holy Specialization 5, Divine Fury 5, Inspiration 3, Holy Nova 1, Improved Healing 3, Holy Binding 1, Litany of Light 2, Spirit of Redemption 1, Spiritual Guidance 5, Spiritual Healing 3, Prayer of Mending 1. The guides agree on the core (Prayer of Mending, Spiritual Healing, Spiritual Guidance, Litany of Light, Improved Healing, Improved Renew, Holy Binding, Meditation); the other points fill the rows and can be swapped, e.g. Twilight Focus instead of Holy Specialization.", fr = "Discipline 18 : Disciplines jumelles 5, Force mentale 5, Mot de pouvoir : Bouclier amélioré 3, Méditation 3, Focalisation améliorée 1, Protection de l’âme 1. Sacré 33 : Rénovation améliorée 3, Spécialisation (Sacré) 5, Fureur divine 5, Inspiration 3, Nova sacrée 1, Soin amélioré 3, Lien sacré 1, Litanie de Lumière 2, Esprit de rédemption 1, Direction spirituelle 5, Soins spirituels 3, Prière de guérison 1. Les guides s’accordent sur le cœur (Prière de guérison, Soins spirituels, Direction spirituelle, Litanie de Lumière, Soin amélioré, Rénovation améliorée, Lien sacré, Méditation) ; les autres points remplissent les rangées et sont interchangeables, par ex. Concentration crépusculaire au lieu de Spécialisation (Sacré).", es = "Disciplina 18: Disciplinas gemelas 5, Fuerza mental 5, Poder de la palabra mejorado: escudo 3, Meditación 3, Enfoque interno 1, Amparo de alma 1. Sagrado 33: Renovar mejorado 3, Especialización Sagrada 5, Furia divina 5, Inspiración 3, Nova Sagrada 1, Curación mejorada 3, Vinculación sagrada 1, Letanía de la Luz 2, Espíritu de redencción 1, Guía espiritual 5, Curación espiritual 3, Rezo de alivio 1. Las guías coinciden en el núcleo (Rezo de alivio, Curación espiritual, Guía espiritual, Letanía de la Luz, Curación mejorada, Renovar mejorado, Vinculación sagrada, Meditación); el resto rellena filas y es intercambiable, p. ej. Enfoque crepuscular en vez de Especialización Sagrada.", pt = "Disciplina 18: Disciplinas Gêmeas 5, Força Mental 5, Palavra de Poder Aprimorada: Escudo 3, Meditação 3, Concentração Interior 1, Proteção Anímica 1. Sagrado 33: Renovar Aprimorado 3, Especialização Sagrada 5, Fúria Divina 5, Inspiração 3, Nova Sagrada 1, Cura Aprimorada 3, Vínculo Sagrado 1, Litania da Luz 2, Espírito da Redenção 1, Orientação Espiritual 5, Cura Espiritual 3, Prece da Recomposição 1. Os guias concordam no núcleo (Prece da Recomposição, Cura Espiritual, Orientação Espiritual, Litania da Luz, Cura Aprimorada, Renovar Aprimorado, Vínculo Sagrado, Meditação); o resto preenche as linhas e é trocável, p. ex. Foco do Crepúsculo no lugar de Especialização Sagrada.", ru = "Послушание 18: «Две дисциплины» 5, «Сила мысли» 5, «Улучшенное Слово силы: Щит» 3, «Медитация» 3, «Внутреннее сосредоточение» 1, «Оберег души» 1. Свет 33: «Улучшенное обновление» 3, «Cпециализация на магии Света» 5, «Божественное неистовство» 5, «Вдохновение» 3, «Кольцо Света» 1, «Улучшенное исцеление» 3, «Священная связь» 1, «Литания Света» 2, «Дух воздаяния» 1, «Духовное направление» 5, «Духовное исцеление» 3, «Молитва восстановления» 1. В ядре гайды сходятся («Молитва восстановления», «Духовное исцеление», «Духовное направление», «Литания Света», «Улучшенное исцеление», «Улучшенное обновление», «Священная связь», «Медитация»); остальные очки заполняют ряды и взаимозаменяемы, например «Сумеречная концентрация» вместо «Cпециализация на магии Света»." }
    },
    {
      title = { de = "Endgame: Disziplin und Schatten im Schlachtzug", en = "Endgame: Discipline and Shadow in raids", fr = "Endgame : Discipline et Ombre en raid", es = "Endgame: Disciplina y Sombra en banda", pt = "Endgame: Disciplina e Sombra em raides", ru = "Endgame: Послушание и Тьма в рейде" },
      text = { de = "Disziplin (31/20/0) ist ein starker Tankheiler: Schlüsseltalente Meditation, Seelenwehr, Sühne, Erneuerte Hoffnung, Göttliche Aegis, Seele der Macht und aus Heilig Inspiration. Schatten (14/3/34) macht Schaden und heilt über Vampirumarmung die eigene Gruppe: Pflicht sind Gedankenschinden, Verbessertes Gedankenschinden, Vampirumarmung, Schattenwirken, Schattengestalt; Willensentzug bringt im Schlachtzug kaum etwas.", en = "Discipline (31/20/0) is a strong tank healer: key talents Meditation, Soul Warding, Penance, Renewed Hope, Divine Aegis, Power Infusion and Inspiration from Holy. Shadow (14/3/34) deals damage and heals its own party through Vampiric Embrace: Mind Flay, Improved Mind Flay, Vampiric Embrace, Shadow Weaving and Shadowform are a must; Spirit Tap does little in raids.", fr = "Discipline (31/20/0) est un excellent soigneur de tank : talents clés Méditation, Protection de l’âme, Pénitence, Regain d’espoir, Égide divine, Infusion de puissance et Inspiration en Sacré. Ombre (14/3/34) inflige des dégâts et soigne son groupe via Etreinte vampirique : Fouet mental, Fouet mental amélioré, Etreinte vampirique, Tissage de l'ombre et Forme d'Ombre sont indispensables ; Connexion spirituelle sert peu en raid.", es = "Disciplina (31/20/0) es un gran sanador de tanques: talentos clave Meditación, Amparo de alma, Penitencia, Esperanza renovada, Égida divina, Infusión de poder e Inspiración de Sagrado. Sombra (14/3/34) hace daño y sana a su grupo con Unirse a vampírica: Despelleje mental, Tortura mental mejorada, Unirse a vampírica, Tejido de las Sombras y Forma de las Sombras son obligatorios; Transfusión de espíritu aporta poco en banda.", pt = "Disciplina (31/20/0) é um ótimo curador de tanque: talentos-chave Meditação, Proteção Anímica, Penitência, Esperança Renovada, Égide Divina, Infusão de Poder e Inspiração de Sagrado. Sombra (14/3/34) causa dano e cura o próprio grupo com Abraço Vampírico: Açoite Mental, Açoite Mental Aprimorado, Abraço Vampírico, Trama Sombria e Forma de Sombra são obrigatórios; Transfusão de Espírito rende pouco em raide.", ru = "Послушание (31/20/0) — сильный лекарь танка: ключевые таланты «Медитация», «Оберег души», «Исповедь», «Новая надежда», «Божественное покровительство», «Придание сил» и «Вдохновение» из Света. Тьма (14/3/34) наносит урон и лечит свою группу через «Объятия вампира»: обязательны «Пытка разума», «Улучшенная пытка разума», «Объятия вампира», «Плетение Тьмы» и «Облик Тьмы»; «Захват духа» в рейде почти бесполезен." }
    },
    {
      title = { de = "Endgame: Vorbereitung", en = "Endgame: preparation", fr = "Endgame : préparation", es = "Endgame: preparación", pt = "Endgame: preparação", ru = "Endgame: подготовка" },
      text = { de = "Farme Die Schwarzschlundfeste und Die Terrasse des Formers, die beiden Dungeons für die Höchststufe. Starte früh die Onyxia-Questreihe (Brennende Steppe für die Allianz, Ödland für die Horde, Ende in Blackrockspitze); einige Schritte sind Elitequests. Halte Manatränke bereit (gleiche Abklingzeit wie Heiltränke), Essen und Wasser, für Onyxia Feuerwiderstand. Die höchsten Ränge von Große Heilung, Erneuerung und Gebet der Heilung kommen aus Büchern (Fundort zu prüfen). Ausrüstungssets der neuen Schlachtzüge sind noch nicht bekannt.", en = "Farm Blackmaw Hold and The Shaper's Terrace, the two dungeons for the level cap. Start the Onyxia quest chain early (Burning Steppes for the Alliance, Badlands for the Horde, ending in Blackrock Spire); some steps are elite quests. Keep Mana potions ready (same cooldown as healing potions), food and water, and Fire resistance for Onyxia. The top ranks of Greater Heal, Renew and Prayer of Healing come from books (source to verify). Gear sets of the new raids are not known yet.", fr = "Farmez Repaire des Noiregueules et La terrasse du Façonneur, les deux donjons du niveau maximum. Commencez tôt la suite de quêtes d’Onyxia (Steppes ardentes pour l’Alliance, Terres ingrates (Badlands) pour la Horde, fin à Pic Rochenoire) ; certaines étapes sont élites. Prévoyez des potions de mana (même recharge que les potions de soins), nourriture et eau, et de la résistance au Feu pour Onyxia. Les rangs les plus élevés de Soins supérieurs, Rénovation et Prière de soins viennent de livres (source à vérifier). Les ensembles des nouveaux raids ne sont pas encore connus.", es = "Farmea Bastión Faucenegra y El Bancal del Creador, las dos mazmorras de nivel máximo. Empieza pronto la cadena de Onyxia (Las Estepas Ardientes para la Alianza, Tierras Inhóspitas para la Horda, final en Cumbre de Roca Negra); algunos pasos son élite. Ten pociones de maná (misma reutilización que las de sanación), comida y agua, y resistencia al Fuego para Onyxia. Los rangos más altos de Curación superior, Renovar y Rezo de curación vienen de libros (origen por comprobar). Los conjuntos de las bandas nuevas aún no se conocen.", pt = "Farme Gruta Bocanera e O Terraço do Moldador, as duas masmorras do nível máximo. Comece cedo a série de Onyxia (Estepes Ardentes para a Aliança, Ermos para a Horda, fim em Pico da Rocha Negra); algumas etapas são de elite. Tenha poções de mana (mesma recarga das de cura), comida e água, e resistência a Fogo para Onyxia. Os graus mais altos de Cura Maior, Renovar e Prece de Cura vêm de livros (origem a verificar). Os conjuntos das raides novas ainda não são conhecidos.", ru = "Фармите Крепость Черночревов и Терраса Создателя — два подземелья максимального уровня. Заранее начните цепочку Ониксии (Пылающие степи для Альянса, Бесплодные земли для Орды, финал в Вершина Черной горы); часть шагов — элитные задания. Держите зелья маны (общее восстановление с зельями лечения), еду и воду, для Ониксии — сопротивление огню. Высшие ранги «Великое исцеление», «Обновление» и «Молитва исцеления» дают книги (источник требует проверки). Комплекты новых рейдов пока неизвестны." }
    },
    {
      title = { de = "Endgame: Umskillen", en = "Endgame: respeccing", fr = "Endgame : changer de talents", es = "Endgame: reasignar talentos", pt = "Endgame: redistribuir talentos", ru = "Endgame: смена талантов" },
      text = { de = "Talente setzt du beim Klassenlehrer einer Hauptstadt zurück; die Gebühr sinkt mit der Zeit langsam auf 1 Gold. Mit der zweiten Talentverteilung (ab 40, 50 Gold) hast du Heilig für den Schlachtzug und Schatten zum Questen und Farmen und wechselst außerhalb des Kampfes.", en = "You reset talents at a class trainer in a capital; the fee slowly drops back to 1 gold over time. With the second spec (from 40, 50 gold) you keep Holy for raids and Shadow for questing and farming and switch out of combat.", fr = "Vous réinitialisez vos talents chez un maître de classe d’une capitale ; le tarif redescend lentement à 1 pièce d’or. Avec la seconde spécialisation (dès 40, 50 pièces d’or), vous gardez Sacré pour les raids et Ombre pour les quêtes et le farm, et changez hors combat.", es = "Reasignas talentos con un instructor de clase de una capital; el precio baja poco a poco hasta 1 de oro. Con la segunda especialización (desde el 40, 50 de oro) tienes Sagrado para bandas y Sombra para misiones y farmeo, y cambias fuera de combate.", pt = "Você redistribui talentos com um instrutor de classe de uma capital; a taxa cai aos poucos até 1 de ouro. Com a segunda especialização (a partir do 40, 50 de ouro) você fica com Sagrado para raides e Sombra para missões e farm, trocando fora de combate.", ru = "Таланты сбрасываются у учителя класса в столице; плата со временем снижается до 1 золотого. Со второй специализацией (с 40-го, 50 золотых) у вас Свет для рейдов и Тьма для заданий и фарма, переключение вне боя." }
    }
  },
  playstyle = {
    about = { de = "Dieser Guide levelt dich als Schattenpriester: Schaden über Zeit mit Schattenwort: Schmerz, dazu Gedankenschlag, ab 20 Gedankenschinden und ab 40 Schattengestalt. Bis 40 trägt der Zauberstab einen großen Teil deines Schadens. Bring Gegner mit Zaubern fast um und erledige sie selbst, am besten mit dem Stab: Dann füllt Willensentzug dein Mana über Willenskraft schnell wieder auf. Machtwort: Schild vor dem Zug schützt deine Zauber vor Verzögerung, ab 25 heilt dich Vampirumarmung nebenbei, in Gruppen auch die anderen. Schatten hat keine eigenen Abklingzeiten zum Zünden und wird gegen mehr als vier Ziele schwach. Auf 60 heilen die meisten Priester im Schlachtzug: Mit der zweiten Talentverteilung (ab 40) nimmst du Heilig dafür und behältst Schatten zum Farmen oder als Schadensrolle.", en = "This guide levels you as a Shadow priest: damage over time with Shadow Word: Pain, plus Mind Blast, Mind Flay from 20 and Shadowform from 40. Until 40 the wand does a large share of your damage. Bring enemies close to death with spells and finish them yourself, ideally with the wand: Spirit Tap then refills your Mana quickly through Spirit. Power Word: Shield before the pull keeps damage from delaying your casts, and from 25 Vampiric Embrace heals you on the side, and your party in groups. Shadow has no damage cooldowns of its own and gets weak against more than four targets. At 60 most priests heal in raids: with the second spec (from 40) you take Holy for that and keep Shadow for farming or as a damage role.", fr = "Ce guide vous fait monter en prêtre Ombre : dégâts sur la durée avec Mot de l'ombre : Douleur, plus Attaque mentale, Fouet mental dès 20 et Forme d'Ombre dès 40. Jusqu’à 40, la baguette fait une grande part de vos dégâts. Amenez les ennemis presque à la mort avec vos sorts et achevez-les vous-même, idéalement à la baguette : Connexion spirituelle recharge alors vite votre mana grâce à l’Esprit. Mot de pouvoir : Bouclier avant l’engagement empêche les dégâts de retarder vos sorts, et dès 25 Etreinte vampirique vous soigne au passage, ainsi que votre groupe. Ombre n’a pas de techniques de dégâts à déclencher et faiblit au-delà de quatre cibles. Au niveau 60, la plupart des prêtres soignent en raid : avec la seconde spécialisation (dès 40), prenez Sacré pour cela et gardez Ombre pour farmer ou comme rôle de dégâts.", es = "Esta guía te sube como sacerdote de Sombra: daño en el tiempo con Palabra de las Sombras: Dolor, además de Explosión mental, Despelleje mental desde el 20 y Forma de las Sombras desde el 40. Hasta el 40 la varita hace gran parte de tu daño. Deja a los enemigos casi muertos con hechizos y remátalos tú, mejor con la varita: así Transfusión de espíritu recarga rápido tu maná a través del Espíritu. Palabra de poder: escudo antes del pull evita que el daño retrase tus hechizos, y desde el 25 Unirse a vampírica te sana de paso, y a tu grupo en mazmorras. Sombra no tiene reutilizaciones de daño propias y flojea contra más de cuatro objetivos. En el 60 la mayoría de sacerdotes sana en banda: con la segunda especialización (desde el 40) tomas Sagrado para eso y guardas Sombra para farmear o como rol de daño.", pt = "Este guia leva você ao 60 como sacerdote de Sombra: dano ao longo do tempo com Palavra Sombria: Dor, mais Impacto Mental, Açoite Mental a partir do 20 e Forma de Sombra a partir do 40. Até o 40 a varinha faz boa parte do seu dano. Deixe os inimigos quase mortos com feitiços e finalize você mesmo, de preferência com a varinha: assim Transfusão de Espírito recarrega rápido sua mana pelo Espírito. Palavra de Poder: Escudo antes do pull impede que o dano atrase seus feitiços, e a partir do 25 Abraço Vampírico cura você de quebra, e o grupo em masmorras. Sombra não tem recargas de dano próprias e fica fraca contra mais de quatro alvos. No 60 a maioria dos sacerdotes cura em raides: com a segunda especialização (a partir do 40) você usa Sagrado para isso e mantém Sombra para farmar ou como função de dano.", ru = "Этот гайд ведет вас до 60-го жрецом Тьмы: периодический урон с «Слово Тьмы: Боль», плюс «Взрыв разума», с 20-го «Пытка разума» и с 40-го «Облик Тьмы». До 40-го большую часть урона наносит жезл. Доводите врагов заклинаниями почти до смерти и добивайте сами, лучше жезлом: тогда «Захват духа» быстро восполняет ману через дух. «Слово силы: Щит» перед боем не дает урону задерживать заклинания, а с 25-го «Объятия вампира» попутно лечит вас, а в группе и остальных. У Тьмы нет собственных боевых восстановлений, и против более чем четырех целей она слабеет. На 60-м большинство жрецов лечит в рейдах: второй специализацией (с 40-го) возьмите Свет, а Тьму оставьте для фарма или как роль бойца." },
    phases = {
      {
        level = 1,
        title = { de = "Stufe 1–9", en = "Levels 1–9", fr = "Niveaux 1–9", es = "Niveles 1–9", pt = "Níveis 1–9", ru = "Уровни 1–9" },
        text = { de = "1. Machtwort: Seelenstärke immer aktiv halten.\n2. Heilige Pein vorzaubern, ab 4 dann Schattenwort: Schmerz, danach weiter Heilige Pein.\n3. Ist der Gegner fast tot oder das Mana leer: ab 5 Zauberstab, vorher Nahkampf.\n4. Ab 6 Machtwort: Schild vor dem Zug, wenn das Mana reicht.", en = "1. Keep Power Word: Fortitude up at all times.\n2. Pre-cast Smite, from 4 follow with Shadow Word: Pain, then more Smite.\n3. Enemy nearly dead or Mana empty: wand from 5, melee before that.\n4. From 6 Power Word: Shield before the pull when Mana allows.", fr = "1. Gardez toujours Mot de pouvoir : Robustesse.\n2. Pré-incantez Châtiment, dès 4 enchaînez Mot de l'ombre : Douleur, puis encore Châtiment.\n3. Ennemi presque mort ou mana vide : baguette dès 5, mêlée avant.\n4. Dès 6, Mot de pouvoir : Bouclier avant l’engagement si le mana le permet.", es = "1. Mantén siempre Palabra de poder: entereza.\n2. Precanaliza Acometida, desde el 4 sigue con Palabra de las Sombras: Dolor y luego más Acometida.\n3. Enemigo casi muerto o sin maná: varita desde el 5, cuerpo a cuerpo antes.\n4. Desde el 6, Palabra de poder: escudo antes del pull si el maná alcanza.", pt = "1. Mantenha sempre Palavra de Poder: Fortitude.\n2. Pré-lance Punição, a partir do 4 siga com Palavra Sombria: Dor e depois mais Punição.\n3. Inimigo quase morto ou sem mana: varinha a partir do 5, corpo a corpo antes.\n4. A partir do 6, Palavra de Poder: Escudo antes do pull se a mana permitir.", ru = "1. Всегда держите «Слово силы: Стойкость».\n2. Начинайте с «Кара», с 4-го затем «Слово Тьмы: Боль», дальше снова «Кара».\n3. Враг почти мертв или мана кончилась: с 5-го жезл, до того ближний бой.\n4. С 6-го «Слово силы: Щит» перед боем, если хватает маны." },
        spells = { 1243, 585, 589, 17 }
      },
      {
        level = 10,
        title = { de = "Stufe 10–19", en = "Levels 10–19", fr = "Niveaux 10–19", es = "Niveles 10–19", pt = "Níveis 10–19", ru = "Уровни 10–19" },
        text = { de = "1. Machtwort: Seelenstärke und ab 12 Inneres Feuer vor dem Kampf.\n2. Machtwort: Schild auf dich vor dem Zug.\n3. Gedankenschlag vorzaubern.\n4. Schattenwort: Schmerz.\n5. Zauberstab bis zum Tod: Dein eigener Todesstoß löst Willensentzug aus.\nBei zähen Gegnern Schattenwort: Schmerz und den Schild erneuern.", en = "1. Power Word: Fortitude and from 12 Inner Fire before the fight.\n2. Power Word: Shield on yourself before the pull.\n3. Pre-cast Mind Blast.\n4. Shadow Word: Pain.\n5. Wand until it dies: your own killing blow triggers Spirit Tap.\nOn tough enemies refresh Shadow Word: Pain and the shield.", fr = "1. Mot de pouvoir : Robustesse et dès 12 Feu intérieur avant le combat.\n2. Mot de pouvoir : Bouclier sur vous avant l’engagement.\n3. Pré-incantez Attaque mentale.\n4. Mot de l'ombre : Douleur.\n5. Baguette jusqu’à la mort : votre propre coup fatal déclenche Connexion spirituelle.\nContre les ennemis coriaces, renouvelez Mot de l'ombre : Douleur et le bouclier.", es = "1. Palabra de poder: entereza y desde el 12 Fuego interno antes del combate.\n2. Palabra de poder: escudo sobre ti antes del pull.\n3. Precanaliza Explosión mental.\n4. Palabra de las Sombras: Dolor.\n5. Varita hasta que muera: tu propio golpe de gracia activa Transfusión de espíritu.\nContra enemigos duros renueva Palabra de las Sombras: Dolor y el escudo.", pt = "1. Palavra de Poder: Fortitude e a partir do 12 Fogo Interior antes do combate.\n2. Palavra de Poder: Escudo em você antes do pull.\n3. Pré-lance Impacto Mental.\n4. Palavra Sombria: Dor.\n5. Varinha até morrer: seu próprio golpe final ativa Transfusão de Espírito.\nContra inimigos resistentes, renove Palavra Sombria: Dor e o escudo.", ru = "1. «Слово силы: Стойкость» и с 12-го «Внутренний огонь» перед боем.\n2. «Слово силы: Щит» на себя перед боем.\n3. Начинайте с «Взрыв разума».\n4. «Слово Тьмы: Боль».\n5. Жезл до смерти цели: ваш собственный добивающий удар запускает «Захват духа».\nНа живучих врагах обновляйте «Слово Тьмы: Боль» и щит." },
        spells = { 1243, 588, 17, 8092, 589, 15270 }
      },
      {
        level = 20,
        title = { de = "Stufe 20–39", en = "Levels 20–39", fr = "Niveaux 20–39", es = "Niveles 20–39", pt = "Níveis 20–39", ru = "Уровни 20–39" },
        text = { de = "1. Buffs und Machtwort: Schild wie bisher.\n2. Gedankenschlag vorzaubern, dann Schattenwort: Schmerz.\n3. Gedankenschinden, solange der Gegner auf dich zuläuft; voll durchlaufen lassen.\n4. Verschlingende Seuche gegen zähe Gegner (teuer).\n5. Ab 25 Vampirumarmung aufs Ziel.\n6. Zum Schluss Zauberstab; ab 32 Schattenwort: Tod nur als Todesstoß.\nWird das Mana knapp, lass Verschlingende Seuche und Gedankenschinden weg.", en = "1. Buffs and Power Word: Shield as before.\n2. Pre-cast Mind Blast, then Shadow Word: Pain.\n3. Mind Flay while the enemy runs at you; let it run in full.\n4. Devouring Plague on tough enemies (expensive).\n5. From 25 Vampiric Embrace on the target.\n6. Wand to finish; from 32 Shadow Word: Death only as a finisher.\nShort on Mana: drop Devouring Plague and Mind Flay.", fr = "1. Buffs et Mot de pouvoir : Bouclier comme avant.\n2. Pré-incantez Attaque mentale, puis Mot de l'ombre : Douleur.\n3. Fouet mental pendant que l’ennemi court vers vous ; laissez-le aller au bout.\n4. Peste dévorante contre les ennemis coriaces (coûteux).\n5. Dès 25, Etreinte vampirique sur la cible.\n6. Baguette pour finir ; dès 32, Mot de l’ombre : Mort seulement pour achever.\nÀ court de mana : laissez Peste dévorante et Fouet mental.", es = "1. Bufos y Palabra de poder: escudo como antes.\n2. Precanaliza Explosión mental, luego Palabra de las Sombras: Dolor.\n3. Despelleje mental mientras el enemigo corre hacia ti; déjalo completo.\n4. Peste devoradora contra enemigos duros (caro).\n5. Desde el 25, Unirse a vampírica en el objetivo.\n6. Varita para rematar; desde el 32, Palabra de las Sombras: muerte solo como remate.\nCon poco maná: quita Peste devoradora y Despelleje mental.", pt = "1. Bônus e Palavra de Poder: Escudo como antes.\n2. Pré-lance Impacto Mental, depois Palavra Sombria: Dor.\n3. Açoite Mental enquanto o inimigo corre até você; deixe completar.\n4. Peste Devoradora contra inimigos resistentes (caro).\n5. A partir do 25, Abraço Vampírico no alvo.\n6. Varinha para finalizar; a partir do 32, Palavra Sombria: Morte só para finalizar.\nCom pouca mana: deixe de lado Peste Devoradora e Açoite Mental.", ru = "1. Баффы и «Слово силы: Щит», как раньше.\n2. Начинайте с «Взрыв разума», затем «Слово Тьмы: Боль».\n3. «Пытка разума», пока враг бежит к вам; не прерывайте.\n4. «Всепожирающая чума» на живучих врагах (дорого).\n5. С 25-го «Объятия вампира» на цель.\n6. Добивайте жезлом; с 32-го «Слово Тьмы: Смерть» только как добивание.\nМало маны: пропускайте «Всепожирающая чума» и «Пытка разума»." },
        spells = { 17, 8092, 589, 15407, 2944, 15286, 1309595 }
      },
      {
        level = 40,
        title = { de = "Stufe 40–59 (Schattengestalt)", en = "Levels 40–59 (Shadowform)", fr = "Niveaux 40–59 (Forme d’Ombre)", es = "Niveles 40–59 (Forma de las Sombras)", pt = "Níveis 40–59 (Forma de Sombra)", ru = "Уровни 40–59 (облик Тьмы)" },
        text = { de = "In Schattengestalt:\n1. Machtwort: Schild vor dem Zug.\n2. Gedankenschlag vorzaubern.\n3. Schattenwort: Schmerz.\n4. Schattenwort: Tod und Gedankenschlag, sobald bereit.\n5. Gedankenschinden als Füller.\nSchild und Schattenwort: Schmerz bei Bedarf erneuern, der Zauberstab spart weiter Mana. Zum Heilen musst du die Form verlassen.", en = "In Shadowform:\n1. Power Word: Shield before the pull.\n2. Pre-cast Mind Blast.\n3. Shadow Word: Pain.\n4. Shadow Word: Death and Mind Blast as soon as ready.\n5. Mind Flay as filler.\nRefresh the shield and Shadow Word: Pain as needed; the wand still saves Mana. To heal you must leave the form.", fr = "En Forme d'Ombre :\n1. Mot de pouvoir : Bouclier avant l’engagement.\n2. Pré-incantez Attaque mentale.\n3. Mot de l'ombre : Douleur.\n4. Mot de l’ombre : Mort et Attaque mentale dès qu’ils sont prêts.\n5. Fouet mental pour combler.\nRenouvelez le bouclier et Mot de l'ombre : Douleur au besoin ; la baguette économise toujours du mana. Pour soigner, quittez la forme.", es = "En Forma de las Sombras:\n1. Palabra de poder: escudo antes del pull.\n2. Precanaliza Explosión mental.\n3. Palabra de las Sombras: Dolor.\n4. Palabra de las Sombras: muerte y Explosión mental en cuanto estén listos.\n5. Despelleje mental como relleno.\nRenueva el escudo y Palabra de las Sombras: Dolor cuando haga falta; la varita sigue ahorrando maná. Para sanar debes salir de la forma.", pt = "Em Forma de Sombra:\n1. Palavra de Poder: Escudo antes do pull.\n2. Pré-lance Impacto Mental.\n3. Palavra Sombria: Dor.\n4. Palavra Sombria: Morte e Impacto Mental assim que prontos.\n5. Açoite Mental como preenchimento.\nRenove o escudo e Palavra Sombria: Dor quando preciso; a varinha continua poupando mana. Para curar, saia da forma.", ru = "В «Облик Тьмы»:\n1. «Слово силы: Щит» перед боем.\n2. Начинайте с «Взрыв разума».\n3. «Слово Тьмы: Боль».\n4. «Слово Тьмы: Смерть» и «Взрыв разума» по готовности.\n5. «Пытка разума» как заполнитель.\nОбновляйте щит и «Слово Тьмы: Боль» по необходимости; жезл по-прежнему экономит ману. Чтобы лечить, выйдите из облика." },
        spells = { 15473, 17, 8092, 589, 1309595, 15407 }
      },
      {
        level = 60,
        title = { de = "Stufe 60: Schlachtzug heilen (Heilig)", en = "Level 60: raid healing (Holy)", fr = "Niveau 60 : soins en raid (Sacré)", es = "Nivel 60: sanar en banda (Sagrado)", pt = "Nível 60: cura em raide (Sagrado)", ru = "Уровень 60: лечение в рейде (Свет)" },
        text = { de = "Kein fester Ablauf, du reagierst auf Schaden:\n1. Erneuerung auf alle, die dauerhaft Schaden nehmen.\n2. Machtwort: Schild auf Tank und gegen harte Treffer.\n3. Gebet der Besserung immer unterwegs halten.\n4. Blitzheilung für schnelle Hilfe.\n5. Große Heilung mit Innerer Fokus für große, absehbare Treffer.\n6. Heilige Nova oder Gebet der Heilung gegen Gruppenschaden.\nMagiebannung und Krankheit aufheben nach Bedarf, Verblassen, bevor du Bedrohung ziehst.", en = "No fixed sequence, you react to damage:\n1. Renew on everyone taking steady damage.\n2. Power Word: Shield on the tank and against hard hits.\n3. Keep Prayer of Mending bouncing.\n4. Flash Heal for quick help.\n5. Greater Heal with Inner Focus for big, expected hits.\n6. Holy Nova or Prayer of Healing for group damage.\nDispel Magic and Abolish Disease as needed, Fade before you pull threat.", fr = "Pas d’ordre fixe, vous réagissez aux dégâts :\n1. Rénovation sur tous ceux qui subissent des dégâts constants.\n2. Mot de pouvoir : Bouclier sur le tank et contre les gros coups.\n3. Gardez Prière de guérison en circulation.\n4. Soins rapides pour l’aide rapide.\n5. Soins supérieurs avec Focalisation améliorée pour les gros coups prévisibles.\n6. Nova sacrée ou Prière de soins contre les dégâts de groupe.\nDissipation de la magie et Abolir maladie au besoin, Oubli avant de prendre la menace.", es = "Sin orden fijo, reaccionas al daño:\n1. Renovar en todos los que reciben daño constante.\n2. Palabra de poder: escudo en el tanque y contra golpes duros.\n3. Mantén Rezo de alivio saltando.\n4. Destello curativo para ayuda rápida.\n5. Curación superior con Enfoque interno para golpes grandes y previsibles.\n6. Nova Sagrada o Rezo de curación contra daño de grupo.\nDisipar magia y Suprimir enfermedad cuando haga falta, Desvanecer antes de robar la amenaza.", pt = "Sem ordem fixa, você reage ao dano:\n1. Renovar em todos que sofrem dano constante.\n2. Palavra de Poder: Escudo no tanque e contra golpes fortes.\n3. Mantenha Prece da Recomposição saltando.\n4. Cura Célere para ajuda rápida.\n5. Cura Maior com Concentração Interior para golpes grandes e previsíveis.\n6. Nova Sagrada ou Prece de Cura contra dano em grupo.\nDissipar Magia e Abolir Doença quando preciso, Desvanecer antes de puxar a ameaça.", ru = "Жесткого порядка нет, вы реагируете на урон:\n1. «Обновление» на всех, кто постоянно получает урон.\n2. «Слово силы: Щит» на танка и против сильных ударов.\n3. Держите «Молитва восстановления» в движении.\n4. «Быстрое исцеление» для быстрой помощи.\n5. «Великое исцеление» с «Внутреннее сосредоточение» для больших предсказуемых ударов.\n6. «Кольцо Света» или «Молитва исцеления» против урона по группе.\n«Рассеивание заклинаний» и «Снятие болезни» по необходимости, «Уход в тень» до того, как сорвете угрозу." },
        spells = { 139, 17, 401859, 2061, 2060, 14751, 15237, 596 }
      },
      {
        level = 60,
        title = { de = "Stufe 60: Schaden und Farmen (Schatten)", en = "Level 60: damage and farming (Shadow)", fr = "Niveau 60 : dégâts et farm (Ombre)", es = "Nivel 60: daño y farmeo (Sombra)", pt = "Nível 60: dano e farm (Sombra)", ru = "Уровень 60: урон и фарм (Тьма)" },
        text = { de = "Eröffnung: Verblassen, Gedankenschlag vorzaubern, Schattenwort: Schmerz, Verschlingende Seuche, Schattenwort: Tod, Vampirumarmung, Gedankenschlag, Gedankenschinden.\nDanach:\n1. Schattenwort: Schmerz erneuern.\n2. Verschlingende Seuche erneuern.\n3. Gedankenschlag sobald bereit.\n4. Schattenwort: Tod sobald bereit.\n5. Vampirumarmung aktiv halten.\n6. Gedankenschinden als Füller, nicht abbrechen.\nAb vier Zielen: Schattenwort: Schmerz auf alle, Gedankenschlag und Schattenwort: Tod weglassen.", en = "Opener: Fade, pre-cast Mind Blast, Shadow Word: Pain, Devouring Plague, Shadow Word: Death, Vampiric Embrace, Mind Blast, Mind Flay.\nThen:\n1. Refresh Shadow Word: Pain.\n2. Refresh Devouring Plague.\n3. Mind Blast when ready.\n4. Shadow Word: Death when ready.\n5. Keep Vampiric Embrace active.\n6. Mind Flay as filler, do not clip it.\nFrom four targets: Shadow Word: Pain on all, drop Mind Blast and Shadow Word: Death.", fr = "Ouverture : Oubli, pré-incantez Attaque mentale, Mot de l'ombre : Douleur, Peste dévorante, Mot de l’ombre : Mort, Etreinte vampirique, Attaque mentale, Fouet mental.\nEnsuite :\n1. Renouvelez Mot de l'ombre : Douleur.\n2. Renouvelez Peste dévorante.\n3. Attaque mentale dès qu’il est prêt.\n4. Mot de l’ombre : Mort dès qu’il est prêt.\n5. Gardez Etreinte vampirique actif.\n6. Fouet mental pour combler, sans l’interrompre.\nÀ partir de quatre cibles : Mot de l'ombre : Douleur sur toutes, laissez Attaque mentale et Mot de l’ombre : Mort.", es = "Apertura: Desvanecer, precanaliza Explosión mental, Palabra de las Sombras: Dolor, Peste devoradora, Palabra de las Sombras: muerte, Unirse a vampírica, Explosión mental, Despelleje mental.\nDespués:\n1. Renueva Palabra de las Sombras: Dolor.\n2. Renueva Peste devoradora.\n3. Explosión mental en cuanto esté listo.\n4. Palabra de las Sombras: muerte en cuanto esté listo.\n5. Mantén Unirse a vampírica activo.\n6. Despelleje mental como relleno, sin cortarlo.\nDesde cuatro objetivos: Palabra de las Sombras: Dolor en todos, quita Explosión mental y Palabra de las Sombras: muerte.", pt = "Abertura: Desvanecer, pré-lance Impacto Mental, Palavra Sombria: Dor, Peste Devoradora, Palavra Sombria: Morte, Abraço Vampírico, Impacto Mental, Açoite Mental.\nDepois:\n1. Renove Palavra Sombria: Dor.\n2. Renove Peste Devoradora.\n3. Impacto Mental assim que pronto.\n4. Palavra Sombria: Morte assim que pronto.\n5. Mantenha Abraço Vampírico ativo.\n6. Açoite Mental como preenchimento, sem interromper.\nA partir de quatro alvos: Palavra Sombria: Dor em todos, deixe de lado Impacto Mental e Palavra Sombria: Morte.", ru = "Начало: «Уход в тень», заранее «Взрыв разума», «Слово Тьмы: Боль», «Всепожирающая чума», «Слово Тьмы: Смерть», «Объятия вампира», «Взрыв разума», «Пытка разума».\nДалее:\n1. Обновляйте «Слово Тьмы: Боль».\n2. Обновляйте «Всепожирающая чума».\n3. «Взрыв разума» по готовности.\n4. «Слово Тьмы: Смерть» по готовности.\n5. Держите «Объятия вампира».\n6. «Пытка разума» как заполнитель, не прерывайте.\nС четырех целей: «Слово Тьмы: Боль» на всех, «Взрыв разума» и «Слово Тьмы: Смерть» пропускайте." },
        spells = { 586, 8092, 589, 2944, 1309595, 15286, 15407 }
      }
    },
    stats = {
      {
        level = 1,
        order = { "SPELLDMG", "INT", "SPI", "STA" },
        note = { de = "Wichtigstes Teil ist der Zauberstab. Willenskraft lohnt beim Leveln, weil Willensentzug sie nach jedem Kill verdoppelt; Stärke und Beweglichkeit bringen dir nichts.", en = "Your most important item is the wand. Spirit pays off while levelling because Spirit Tap doubles it after every kill; Strength and Agility do nothing for you.", fr = "Votre pièce la plus importante est la baguette. L’Esprit est rentable en montée de niveau, car Connexion spirituelle le double après chaque victime ; la Force et l’Agilité ne vous servent à rien.", es = "Tu pieza más importante es la varita. El Espíritu compensa al subir de nivel porque Transfusión de espíritu lo duplica tras cada muerte; Fuerza y Agilidad no te sirven.", pt = "Seu item mais importante é a varinha. Espírito compensa ao subir de nível porque Transfusão de Espírito o dobra após cada abate; Força e Agilidade não servem para você.", ru = "Главный предмет — жезл. Дух при прокачке полезен, потому что «Захват духа» удваивает его после каждого убийства; сила и ловкость вам ничего не дают." }
      },
      {
        level = 60,
        order = { "HEAL", "INT", "SPI", "MP5", "SPELLCRIT" },
        note = { de = "Heilungen verfehlen nie, es gibt also keine Trefferobergrenze. Willenskraft wird über Geistige Führung zu Heilung; Manaregeneration pro 5 Sek. zählt vor allem in langen Kämpfen, in denen du nicht trinken kannst (ein Guide stellt sie vor Willenskraft). Kritische Treffer zuletzt.", en = "Heals never miss, so there is no hit cap. Spirit turns into healing through Spiritual Guidance; Mana regeneration per 5 sec matters most in long fights where you cannot drink (one guide ranks it above Spirit). Critical strikes last.", fr = "Les soins ne ratent jamais, il n’y a donc pas de plafond de toucher. L’Esprit devient des soins grâce à Direction spirituelle ; la régénération de mana toutes les 5 s compte surtout dans les longs combats où vous ne pouvez pas boire (un guide la place avant l’Esprit). Le crit. en dernier.", es = "Las sanaciones nunca fallan, así que no hay tope de golpe. El Espíritu se convierte en sanación con Guía espiritual; la regeneración de maná cada 5 s cuenta sobre todo en combates largos en los que no puedes beber (una guía la pone por delante del Espíritu). El golpe crítico, al final.", pt = "Curas nunca erram, então não há limite de acerto. Espírito vira cura por meio de Orientação Espiritual; a regeneração de mana a cada 5 s conta sobretudo em lutas longas em que você não pode beber (um guia a coloca à frente do Espírito). Acerto crítico por último.", ru = "Исцеления не промахиваются, так что предела меткости нет. Дух превращается в лечение через «Духовное направление»; восполнение маны раз в 5 сек. важнее всего в долгих боях, где нельзя пить (один гайд ставит его выше духа). Критический удар — в последнюю очередь." },
        title = { de = "Heilig (Schlachtzug)", en = "Holy (raid)", fr = "Sacré (raid)", es = "Sagrado (banda)", pt = "Sagrado (raide)", ru = "Свет (рейд)" }
      },
      {
        level = 60,
        order = { "SPELLHIT", "SPELLDMG", "SPELLCRIT", "INT", "SPI" },
        note = { de = "Trefferchance gegen Bosse laut Guides bis 17 %, mit der jetzigen Ausrüstung kaum erreichbar; Schattenfokus gibt bis zu 5 %. Ein Guide setzt Zauberschaden vor Trefferchance, solange die Obergrenze fern ist. Kritische Treffer sind in Schattengestalt besonders wertvoll. Willenskraft hilft im Schlachtzug kaum.", en = "Guides put hit against bosses at up to 17%, hardly reachable with current gear; Shadow Focus gives up to 5%. One guide ranks Spell Damage above hit while the cap is far away. Critical strikes are especially valuable in Shadowform. Spirit does little in raids.", fr = "Les guides fixent le toucher contre les boss jusqu’à 17 %, à peine atteignable avec l’équipement actuel ; Focalisation de l'ombre donne jusqu’à 5 %. Un guide place les dégâts des sorts avant le toucher tant que le plafond est loin. Le crit. est particulièrement précieux en Forme d'Ombre. L’Esprit sert peu en raid.", es = "Las guías sitúan el golpe contra jefes hasta el 17 %, difícil de alcanzar con el equipo actual; Enfoque de las Sombras da hasta un 5 %. Una guía pone el daño con hechizos por delante del golpe mientras el tope quede lejos. El golpe crítico vale especialmente en Forma de las Sombras. El Espíritu apenas ayuda en banda.", pt = "Os guias colocam o acerto contra chefes em até 17%, difícil de alcançar com o equipamento atual; Concentração Sombria dá até 5%. Um guia põe dano mágico à frente do acerto enquanto o limite estiver longe. Acerto crítico vale muito em Forma de Sombra. Espírito ajuda pouco em raides.", ru = "Гайды называют меткость против боссов до 17%, с нынешней экипировкой это почти недостижимо; «Средоточие Тьмы» дает до 5%. Один гайд ставит урон от заклинаний выше меткости, пока до предела далеко. Критический удар особенно ценен в «Облик Тьмы». Дух в рейде почти бесполезен." },
        title = { de = "Schatten (Schaden)", en = "Shadow (damage)", fr = "Ombre (dégâts)", es = "Sombra (daño)", pt = "Sombra (dano)", ru = "Тьма (урон)" }
      }
    },
    gear = {
      {
        level = 10,
        title = { de = "Leveln ab Stufe 10", en = "Levelling from level 10", fr = "Montée de niveau dès le niveau 10", es = "Subida desde el nivel 10", pt = "Subida a partir do nível 10", ru = "Прокачка с 10-го уровня" },
        items = {
          {
            slot = "WAIST",
            item = 253885,
            how = "craft"
          },
          {
            slot = "CHEST",
            item = 2582,
            how = "craft"
          },
          {
            slot = "HANDS",
            item = 4310,
            how = "craft"
          },
          {
            slot = "BACK",
            item = 5542,
            how = "craft"
          },
          {
            slot = "FEET",
            item = 2583,
            how = "craft"
          },
          {
            slot = "SHOULDER",
            item = 4314,
            how = "craft"
          },
          {
            slot = "FINGER",
            item = 281635,
            how = "quest",
            note = { de = "Für 20 Bibliotheksbücher aus aller Welt; ohne Stufenanforderung.", en = "For 20 library books from around the world; no level requirement.", fr = "Contre 20 livres de bibliothèque trouvés dans le monde ; sans niveau requis.", es = "A cambio de 20 libros de biblioteca de todo el mundo; sin nivel requerido.", pt = "Em troca de 20 livros de biblioteca do mundo todo; sem nível exigido.", ru = "За 20 библиотечных книг со всего мира; без требования к уровню." }
          },
          {
            slot = "RANGED",
            item = 11288,
            how = "craft",
            note = { de = "Verzauberkunst oder Auktionshaus, ab Stufe 13.", en = "Enchanting or the auction house, from level 13.", fr = "Enchantement ou hôtel des ventes, dès le niveau 13.", es = "Encantamiento o casa de subastas, desde el nivel 13.", pt = "Encantamento ou casa de leilões, a partir do nível 13.", ru = "Наложение чар или аукцион, с 13-го уровня." }
          }
        }
      },
      {
        level = 20,
        title = { de = "Leveln ab Stufe 20", en = "Levelling from level 20", fr = "Montée de niveau dès le niveau 20", es = "Subida desde el nivel 20", pt = "Subida a partir do nível 20", ru = "Прокачка с 20-го уровня" },
        items = {
          {
            slot = "HANDS",
            item = 253919,
            how = "craft"
          },
          {
            slot = "WAIST",
            item = 253931,
            how = "craft"
          },
          {
            slot = "CHEST",
            item = 253967,
            how = "craft"
          },
          {
            slot = "FEET",
            item = 4320,
            how = "craft"
          },
          {
            slot = "WRIST",
            item = 251486,
            place = { de = "Ruinen von Lordaeron", en = "Ruins of Lordaeron", fr = "Ruines de Lordaeron", es = "Ruinas de Lordaeron", pt = "Ruínas de Lordaeron", ru = "Руины Лордерона" },
            how = "quest"
          },
          {
            slot = "RANGED",
            item = 7001,
            place = { de = "Blackfathom-Tiefe", en = "Blackfathom Deeps", fr = "Profondeurs de Brassenoire", es = "Cavernas de Brazanegra", pt = "Profundezas Negras", ru = "Непроглядная Пучина" },
            how = "quest",
            note = { de = "Questbelohnung. Bis dahin Verkohlter Zauberstab aus einer Quest im Vorgebirge von Hillsbrad (um Stufe 19).", en = "Quest reward. Until then Charred Wand from a quest in Hillsbrad Foothills (around level 19).", fr = "Récompense de quête. D’ici là, Baguette carbonisée d’une quête à Contreforts de Hautebrande (vers le niveau 19).", es = "Recompensa de misión. Hasta entonces, Varita carbonizada de una misión en Laderas de Trabalomas (hacia el nivel 19).", pt = "Recompensa de missão. Até lá, Varinha Carbonizada de uma missão em Contraforte de Eira dos Montes (por volta do nível 19).", ru = "Награда за задание. До того — «Обгоревший жезл» за задание в «Предгорья Хилсбрада» (около 19-го уровня)." }
          }
        }
      },
      {
        level = 25,
        title = { de = "Leveln ab Stufe 25", en = "Levelling from level 25", fr = "Montée de niveau dès le niveau 25", es = "Subida desde el nivel 25", pt = "Subida a partir do nível 25", ru = "Прокачка с 25-го уровня" },
        items = {
          {
            slot = "HEAD",
            item = 253981,
            how = "craft"
          },
          {
            slot = "LEGS",
            item = 253993,
            how = "craft"
          },
          {
            slot = "FEET",
            item = 254007,
            how = "craft",
            note = { de = "Ab Stufe 30.", en = "From level 30.", fr = "Dès le niveau 30.", es = "Desde el nivel 30.", pt = "A partir do nível 30.", ru = "С 30-го уровня." }
          },
          {
            slot = "BACK",
            item = 3719,
            how = "craft"
          },
          {
            slot = "WRIST",
            item = 271740,
            place = { de = "Sumpfland", en = "Wetlands", fr = "Les Paluns", es = "Los Humedales", pt = "Pantanal", ru = "Болотина" },
            how = "quest"
          },
          {
            slot = "WAIST",
            item = 271769,
            place = { de = "Sumpfland", en = "Wetlands", fr = "Les Paluns", es = "Los Humedales", pt = "Pantanal", ru = "Болотина" },
            how = "quest"
          },
          {
            slot = "FINGER",
            item = 271670,
            place = { de = "Sumpfland", en = "Wetlands", fr = "Les Paluns", es = "Los Humedales", pt = "Pantanal", ru = "Болотина" },
            how = "quest"
          },
          {
            slot = "SHOULDER",
            item = 6685,
            place = { de = "Kral von Razorfen", en = "Razorfen Kraul", fr = "Kraal de Tranchebauge", es = "Horado Rajacieno", pt = "Urzal dos Tuscos", ru = "Лабиринты Иглошкурых" },
            how = "drop"
          },
          {
            slot = "MAINHAND",
            item = 2816,
            place = { de = "Kral von Razorfen", en = "Razorfen Kraul", fr = "Kraal de Tranchebauge", es = "Horado Rajacieno", pt = "Urzal dos Tuscos", ru = "Лабиринты Иглошкурых" },
            how = "drop"
          },
          {
            slot = "TWOHAND",
            item = 249392,
            how = "craft",
            note = { de = "Statt Waffe und Nebenhand.", en = "Instead of weapon and off-hand.", fr = "À la place de l’arme et de la main gauche.", es = "En lugar de arma y mano izquierda.", pt = "No lugar de arma e mão secundária.", ru = "Вместо оружия и левой руки." }
          },
          {
            slot = "RANGED",
            item = 11289,
            alt = { 217287 },
            how = "craft",
            note = { de = "Verzauberkunst, ab Stufe 26 (die Alternative ab 30).", en = "Enchanting, from level 26 (the alternative from 30).", fr = "Enchantement, dès le niveau 26 (l’alternative dès 30).", es = "Encantamiento, desde el nivel 26 (la alternativa desde el 30).", pt = "Encantamento, a partir do nível 26 (a alternativa a partir do 30).", ru = "Наложение чар, с 26-го уровня (альтернатива с 30-го)." }
          }
        }
      },
      {
        level = 60,
        title = { de = "Vor dem Schlachtzug: Schatten (Stufe 60)", en = "Pre-raid: Shadow (level 60)", fr = "Avant le raid : Ombre (niveau 60)", es = "Antes de la banda: Sombra (nivel 60)", pt = "Antes da raide: Sombra (nível 60)", ru = "До рейда: Тьма (уровень 60)" },
        items = {
          {
            slot = "HEAD",
            item = 22267,
            alt = { 226957 },
            place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
            how = "drop",
            note = { de = "Ein Guide nennt dafür die Kappe der Tier-0,5-Reihe (Alternative).", en = "One guide names the Tier 0.5 cap instead (alternative).", fr = "Un guide cite à la place la coiffe de la série Tier 0.5 (alternative).", es = "Una guía cita en su lugar la pieza de cabeza de la serie Tier 0.5 (alternativa).", pt = "Um guia cita em vez disso a peça de cabeça da linha Tier 0.5 (alternativa).", ru = "Один гайд называет вместо этого головной убор линейки Tier 0.5 (альтернатива)." }
          },
          {
            slot = "NECK",
            item = 22403,
            alt = { 19426 },
            place = { de = "Stratholme", en = "Stratholme", fr = "Stratholme", es = "Stratholme", pt = "Stratholme", ru = "Стратхольм" },
            how = "drop"
          },
          {
            slot = "SHOULDER",
            item = 226955,
            alt = { 19050 },
            how = "quest",
            note = { de = "Teil 3 der Tier-0,5-Questreihe: wertet Schultern, Rock und Sandalen des Dungeon-Sets 1 auf (Teile aus Dungeons ab Stufe 55).", en = "Part 3 of the Tier 0.5 quest chain: upgrades the mantle, skirt and sandals of dungeon set 1 (pieces from level 55+ dungeons).", fr = "Partie 3 de la suite de quêtes Tier 0.5 : améliore le mantelet, la jupe et les sandales de l’ensemble de donjon 1 (pièces des donjons de niveau 55+).", es = "Parte 3 de la cadena Tier 0.5: mejora el manto, la falda y las sandalias del conjunto de mazmorra 1 (piezas de mazmorras de nivel 55+).", pt = "Parte 3 da série de missões Tier 0.5: melhora o manto, a saia e as sandálias do conjunto de masmorra 1 (peças de masmorras de nível 55+).", ru = "Часть 3 цепочки Tier 0.5: улучшает мантию, юбку и сандалии подземельного комплекта 1 (вещи из подземелий от 55-го уровня)." }
          },
          {
            slot = "BACK",
            item = 272411,
            alt = { 10249 },
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "Für 75 Angelaufener Real aus Undermine.", en = "For 75 Tarnished Undermine Real.", fr = "Contre 75 Réal de Terremine terni.", es = "A cambio de 75 Real deslustrado de Minahonda.", pt = "Por 75 Real da Inframina Desgastado.", ru = "За 75 шт. «Потускневший реал Нижней шахты»." }
          },
          {
            slot = "CHEST",
            item = 14136,
            alt = { 280057 },
            how = "craft",
            note = { de = "Schneiderei. Alternative aus Die Schwarzschlundfeste.", en = "Tailoring. Alternative from Blackmaw Hold.", fr = "Couture. Alternative : Repaire des Noiregueules.", es = "Sastrería. Alternativa de Bastión Faucenegra.", pt = "Alfaiataria. Alternativa de Gruta Bocanera.", ru = "Портняжное дело. Альтернатива из «Крепость Черночревов»." }
          },
          {
            slot = "WRIST",
            item = 13409,
            alt = { 226953, 19596 },
            place = { de = "Stratholme", en = "Stratholme", fr = "Stratholme", es = "Stratholme", pt = "Stratholme", ru = "Стратхольм" },
            how = "drop",
            note = { de = "Mit Zufallswerten: nimm die Variante mit bis zu +22 Schattenschaden.", en = "Random stats: take the variant with up to +22 Shadow damage.", fr = "Caractéristiques aléatoires : prenez la variante avec jusqu’à +22 aux dégâts d’Ombre.", es = "Atributos aleatorios: elige la variante con hasta +22 de daño de Sombras.", pt = "Atributos aleatórios: escolha a variante com até +22 de dano de Sombra.", ru = "Случайные характеристики: берите вариант с уроном от тьмы до +22." }
          },
          {
            slot = "HANDS",
            item = 14146,
            alt = { 226958, 18407 },
            how = "craft"
          },
          {
            slot = "WAIST",
            item = 18405,
            how = "craft"
          },
          {
            slot = "LEGS",
            item = 10252,
            alt = { 226956, 22342 },
            how = "world",
            note = { de = "Mit Zufallswerten: nimm die Variante mit bis zu +40 Schattenschaden.", en = "Random stats: take the variant with up to +40 Shadow damage.", fr = "Caractéristiques aléatoires : prenez la variante avec jusqu’à +40 aux dégâts d’Ombre.", es = "Atributos aleatorios: elige la variante con hasta +40 de daño de Sombras.", pt = "Atributos aleatórios: escolha a variante com até +40 de dano de Sombra.", ru = "Случайные характеристики: берите вариант с уроном от тьмы до +40." }
          },
          {
            slot = "FEET",
            item = 10247,
            alt = { 226959 },
            how = "world",
            note = { de = "Mit Zufallswerten: nimm die Variante mit bis zu +30 Schattenschaden.", en = "Random stats: take the variant with up to +30 Shadow damage.", fr = "Caractéristiques aléatoires : prenez la variante avec jusqu’à +30 aux dégâts d’Ombre.", es = "Atributos aleatorios: elige la variante con hasta +30 de daño de Sombras.", pt = "Atributos aleatórios: escolha a variante com até +30 de dano de Sombra.", ru = "Случайные характеристики: берите вариант с уроном от тьмы до +30." }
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
            slot = "FINGER",
            item = 22339,
            alt = { 22433 },
            place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
            how = "drop",
            note = { de = "Alternative aus Scholomance.", en = "Alternative from Scholomance.", fr = "Alternative : Scholomance.", es = "Alternativa de Scholomance.", pt = "Alternativa de Scolomântia.", ru = "Альтернатива из «Некроситет»." }
          },
          {
            slot = "TRINKET",
            item = 272438,
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "Für 125 Angelaufener Real aus Undermine.", en = "For 125 Tarnished Undermine Real.", fr = "Contre 125 Réal de Terremine terni.", es = "A cambio de 125 Real deslustrado de Minahonda.", pt = "Por 125 Real da Inframina Desgastado.", ru = "За 125 шт. «Потускневший реал Нижней шахты»." }
          },
          {
            slot = "TRINKET",
            item = 13968,
            place = { de = "Blackrockspitze", en = "Blackrock Spire", fr = "Pic Rochenoire", es = "Cumbre de Roca Negra", pt = "Pico da Rocha Negra", ru = "Вершина Черной горы" },
            how = "quest"
          },
          {
            slot = "MAINHAND",
            item = 20214,
            alt = { 20070 },
            how = "pvp",
            note = { de = "Ruf „Ehrfürchtig“ im Arathibecken.", en = "Exalted in Arathi Basin.", fr = "Exalté au Bassin d’Arathi.", es = "Exaltado en la Cuenca de Arathi.", pt = "Exaltado na Bacia Arathi.", ru = "Превознесение в Низине Арати." }
          },
          {
            slot = "HOLDABLE",
            item = 19309,
            how = "pvp",
            note = { de = "Ruf „Ehrfürchtig“ im Alteractal.", en = "Exalted in Alterac Valley.", fr = "Exalté dans la Vallée d’Alterac.", es = "Exaltado en el Valle de Alterac.", pt = "Exaltado no Vale Alterac.", ru = "Превознесение в Альтеракской долине." }
          },
          {
            slot = "TWOHAND",
            item = 20069,
            how = "pvp",
            note = { de = "Statt Waffe und Nebenhand; Ruf „Ehrfürchtig“ im Arathibecken.", en = "Instead of weapon and off-hand; exalted in Arathi Basin.", fr = "À la place de l’arme et de la main gauche ; exalté au Bassin d’Arathi.", es = "En lugar de arma y mano izquierda; exaltado en la Cuenca de Arathi.", pt = "No lugar de arma e mão secundária; exaltado na Bacia Arathi.", ru = "Вместо оружия и левой руки; превознесение в Низине Арати." }
          },
          {
            slot = "RANGED",
            item = 13396,
            alt = { 275837 },
            place = { de = "Stratholme", en = "Stratholme", fr = "Stratholme", es = "Stratholme", pt = "Stratholme", ru = "Стратхольм" },
            how = "drop"
          }
        }
      },
      {
        level = 60,
        title = { de = "Vor dem Schlachtzug: Heilig (Stufe 60)", en = "Pre-raid: Holy (level 60)", fr = "Avant le raid : Sacré (niveau 60)", es = "Antes de la banda: Sagrado (nivel 60)", pt = "Antes da raide: Sagrado (nível 60)", ru = "До рейда: Свет (уровень 60)" },
        items = {
          {
            slot = "HEAD",
            item = 226947,
            alt = { 260212, 14140 },
            how = "quest",
            note = { de = "Teil 4 der Tier-0,5-Questreihe: wertet Kopfteil und Robe des Dungeon-Sets 1 auf (Teile aus Dungeons ab Stufe 55).", en = "Part 4 of the Tier 0.5 quest chain: upgrades the crown and robe of dungeon set 1 (pieces from level 55+ dungeons).", fr = "Partie 4 de la suite de quêtes Tier 0.5 : améliore la couronne et la robe de l’ensemble de donjon 1 (pièces des donjons de niveau 55+).", es = "Parte 4 de la cadena Tier 0.5: mejora la corona y la toga del conjunto de mazmorra 1 (piezas de mazmorras de nivel 55+).", pt = "Parte 4 da série de missões Tier 0.5: melhora a coroa e o manto longo do conjunto de masmorra 1 (peças de masmorras de nível 55+).", ru = "Часть 4 цепочки Tier 0.5: улучшает венец и одеяние подземельного комплекта 1 (вещи из подземелий от 55-го уровня)." }
          },
          {
            slot = "NECK",
            item = 1443,
            alt = { 18723 },
            how = "drop",
            note = { de = "Bindet beim Anlegen, ist also handelbar; wo es fällt, ist offen (zu prüfen). Alternative aus Stratholme.", en = "Binds when equipped, so it can be traded; where it drops is still open (to verify). Alternative from Stratholme.", fr = "Lié quand équipé, donc échangeable ; sa provenance reste ouverte (à vérifier). Alternative : Stratholme.", es = "Se liga al equiparlo, así que se puede comerciar; dónde cae sigue sin saberse (por comprobar). Alternativa de Stratholme.", pt = "Vincula ao equipar, então pode ser negociado; onde cai ainda está em aberto (a verificar). Alternativa de Stratholme.", ru = "Становится персональным при надевании, поэтому его можно передавать; где выпадает, пока неясно (требует проверки). Альтернатива из «Стратхольм»." }
          },
          {
            slot = "SHOULDER",
            item = 226951,
            alt = { 14139 },
            how = "quest",
            note = { de = "Teil 3 der Tier-0,5-Questreihe: wertet Schultern, Rock und Sandalen des Dungeon-Sets 1 auf (Teile aus Dungeons ab Stufe 55).", en = "Part 3 of the Tier 0.5 quest chain: upgrades the mantle, skirt and sandals of dungeon set 1 (pieces from level 55+ dungeons).", fr = "Partie 3 de la suite de quêtes Tier 0.5 : améliore le mantelet, la jupe et les sandales de l’ensemble de donjon 1 (pièces des donjons de niveau 55+).", es = "Parte 3 de la cadena Tier 0.5: mejora el manto, la falda y las sandalias del conjunto de mazmorra 1 (piezas de mazmorras de nivel 55+).", pt = "Parte 3 da série de missões Tier 0.5: melhora o manto, a saia e as sandálias do conjunto de masmorra 1 (peças de masmorras de nível 55+).", ru = "Часть 3 цепочки Tier 0.5: улучшает мантию, юбку и сандалии подземельного комплекта 1 (вещи из подземелий от 55-го уровня)." }
          },
          {
            slot = "BACK",
            item = 18510,
            alt = { 272413 },
            how = "craft",
            note = { de = "Lederverarbeitung. Alternative für 75 Angelaufener Real aus Undermine im Schlingendorntal.", en = "Leatherworking. Alternative for 75 Tarnished Undermine Real in Stranglethorn Vale.", fr = "Travail du cuir. Alternative contre 75 Réal de Terremine terni à Vallée de Strangleronce.", es = "Peletería. Alternativa por 75 Real deslustrado de Minahonda en Vega de Tuercespina.", pt = "Couraria. Alternativa por 75 Real da Inframina Desgastado em Selva do Espinhaço.", ru = "Кожевничество. Альтернатива за 75 шт. «Потускневший реал Нижней шахты» в «Тернистая долина»." }
          },
          {
            slot = "CHEST",
            item = 14154,
            alt = { 13346, 226945 },
            how = "craft"
          },
          {
            slot = "WRIST",
            item = 226949,
            alt = { 22313 },
            how = "quest",
            note = { de = "Teil 1 der Tier-0,5-Questreihe: wertet die Armschienen des Dungeon-Sets 1 auf (Teile aus Dungeons ab Stufe 55).", en = "Part 1 of the Tier 0.5 quest chain: upgrades the bracers of dungeon set 1 (pieces from level 55+ dungeons).", fr = "Partie 1 de la suite de quêtes Tier 0.5 : améliore les brassards de l’ensemble de donjon 1 (pièces des donjons de niveau 55+).", es = "Parte 1 de la cadena Tier 0.5: mejora los brazales del conjunto de mazmorra 1 (piezas de mazmorras de nivel 55+).", pt = "Parte 1 da série de missões Tier 0.5: melhora as braçadeiras do conjunto de masmorra 1 (peças de masmorras de nível 55+).", ru = "Часть 1 цепочки Tier 0.5: улучшает наручи подземельного комплекта 1 (вещи из подземелий от 55-го уровня)." }
          },
          {
            slot = "HANDS",
            item = 226950,
            alt = { 12554 },
            how = "quest",
            note = { de = "Teil 2 der Tier-0,5-Questreihe: wertet Gürtel und Handschuhe des Dungeon-Sets 1 auf (Teile aus Dungeons ab Stufe 55).", en = "Part 2 of the Tier 0.5 quest chain: upgrades the belt and gloves of dungeon set 1 (pieces from level 55+ dungeons).", fr = "Partie 2 de la suite de quêtes Tier 0.5 : améliore la ceinture et les gants de l’ensemble de donjon 1 (pièces des donjons de niveau 55+).", es = "Parte 2 de la cadena Tier 0.5: mejora el cinturón y los guantes del conjunto de mazmorra 1 (piezas de mazmorras de nivel 55+).", pt = "Parte 2 da série de missões Tier 0.5: melhora o cinto e as luvas do conjunto de masmorra 1 (peças de masmorras de nível 55+).", ru = "Часть 2 цепочки Tier 0.5: улучшает пояс и перчатки подземельного комплекта 1 (вещи из подземелий от 55-го уровня)." }
          },
          {
            slot = "WAIST",
            item = 272394,
            alt = { 19047 },
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "Für 100 Angelaufener Real aus Undermine.", en = "For 100 Tarnished Undermine Real.", fr = "Contre 100 Réal de Terremine terni.", es = "A cambio de 100 Real deslustrado de Minahonda.", pt = "Por 100 Real da Inframina Desgastado.", ru = "За 100 шт. «Потускневший реал Нижней шахты»." }
          },
          {
            slot = "LEGS",
            item = 226946,
            alt = { 18386 },
            how = "quest",
            note = { de = "Teil 3 der Tier-0,5-Questreihe: wertet Schultern, Rock und Sandalen des Dungeon-Sets 1 auf (Teile aus Dungeons ab Stufe 55).", en = "Part 3 of the Tier 0.5 quest chain: upgrades the mantle, skirt and sandals of dungeon set 1 (pieces from level 55+ dungeons).", fr = "Partie 3 de la suite de quêtes Tier 0.5 : améliore le mantelet, la jupe et les sandales de l’ensemble de donjon 1 (pièces des donjons de niveau 55+).", es = "Parte 3 de la cadena Tier 0.5: mejora el manto, la falda y las sandalias del conjunto de mazmorra 1 (piezas de mazmorras de nivel 55+).", pt = "Parte 3 da série de missões Tier 0.5: melhora o manto, a saia e as sandálias do conjunto de masmorra 1 (peças de masmorras de nível 55+).", ru = "Часть 3 цепочки Tier 0.5: улучшает мантию, юбку и сандалии подземельного комплекта 1 (вещи из подземелий от 55-го уровня)." }
          },
          {
            slot = "FEET",
            item = 226952,
            alt = { 13282 },
            how = "quest",
            note = { de = "Teil 3 der Tier-0,5-Questreihe: wertet Schultern, Rock und Sandalen des Dungeon-Sets 1 auf (Teile aus Dungeons ab Stufe 55).", en = "Part 3 of the Tier 0.5 quest chain: upgrades the mantle, skirt and sandals of dungeon set 1 (pieces from level 55+ dungeons).", fr = "Partie 3 de la suite de quêtes Tier 0.5 : améliore le mantelet, la jupe et les sandales de l’ensemble de donjon 1 (pièces des donjons de niveau 55+).", es = "Parte 3 de la cadena Tier 0.5: mejora el manto, la falda y las sandalias del conjunto de mazmorra 1 (piezas de mazmorras de nivel 55+).", pt = "Parte 3 da série de missões Tier 0.5: melhora o manto, a saia e as sandálias do conjunto de masmorra 1 (peças de masmorras de nível 55+).", ru = "Часть 3 цепочки Tier 0.5: улучшает мантию, юбку и сандалии подземельного комплекта 1 (вещи из подземелий от 55-го уровня)." }
          },
          {
            slot = "FINGER",
            item = 16058,
            place = { de = "Westliche Pestländer", en = "Western Plaguelands", fr = "Maleterres de l’ouest", es = "Tierras de la Peste del Oeste", pt = "Terras Pestilentas Ocidentais", ru = "Западные Чумные земли" },
            how = "quest"
          },
          {
            slot = "FINGER",
            item = 272407,
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "Für 75 Angelaufener Real aus Undermine.", en = "For 75 Tarnished Undermine Real.", fr = "Contre 75 Réal de Terremine terni.", es = "A cambio de 75 Real deslustrado de Minahonda.", pt = "Por 75 Real da Inframina Desgastado.", ru = "За 75 шт. «Потускневший реал Нижней шахты»." }
          },
          {
            slot = "TRINKET",
            item = 272439,
            place = { de = "Schlingendorntal", en = "Stranglethorn Vale", fr = "Vallée de Strangleronce", es = "Vega de Tuercespina", pt = "Selva do Espinhaço", ru = "Тернистая долина" },
            how = "vendor",
            note = { de = "Für 125 Angelaufener Real aus Undermine.", en = "For 125 Tarnished Undermine Real.", fr = "Contre 125 Réal de Terremine terni.", es = "A cambio de 125 Real deslustrado de Minahonda.", pt = "Por 125 Real da Inframina Desgastado.", ru = "За 125 шт. «Потускневший реал Нижней шахты»." }
          },
          {
            slot = "TRINKET",
            item = 18469,
            place = { de = "Düsterbruch", en = "Dire Maul", fr = "Hache-tripes", es = "La Masacre", pt = "Gládio Cruel", ru = "Забытый Город" },
            how = "quest",
            note = { de = "Priester-Quest.", en = "Priest quest.", fr = "Quête de prêtre.", es = "Misión de sacerdote.", pt = "Missão de sacerdote.", ru = "Задание для жрецов." }
          },
          {
            slot = "MAINHAND",
            item = 13360,
            place = { de = "Stratholme", en = "Stratholme", fr = "Stratholme", es = "Stratholme", pt = "Stratholme", ru = "Стратхольм" },
            how = "drop"
          },
          {
            slot = "HOLDABLE",
            item = 15805,
            place = { de = "Scholomance", en = "Scholomance", fr = "Scholomance", es = "Scholomance", pt = "Scolomântia", ru = "Некроситет" },
            how = "quest"
          },
          {
            slot = "TWOHAND",
            item = 812,
            how = "world",
            note = { de = "Statt Waffe und Nebenhand.", en = "Instead of weapon and off-hand.", fr = "À la place de l’arme et de la main gauche.", es = "En lugar de arma y mano izquierda.", pt = "No lugar de arma e mão secundária.", ru = "Вместо оружия и левой руки." }
          },
          {
            slot = "RANGED",
            item = 22254,
            alt = { 13938 },
            place = { de = "Blackrocktiefen", en = "Blackrock Depths", fr = "Profondeurs de Rochenoire", es = "Profundidades de Roca Negra", pt = "Abismo Rocha Negra", ru = "Глубины Черной горы" },
            how = "drop"
          }
        }
      }
    },
    sources = { "Warcraft Tavern", "Wowhead", "Method", "Blizzard" }
  }
})
