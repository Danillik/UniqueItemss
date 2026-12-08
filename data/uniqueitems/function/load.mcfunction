# Счётчики использований для сферы телепортации (повторное создание уже существующих целей безвредно)
scoreboard objectives add uniqueitems.tp_pearl minecraft.used:minecraft.ender_pearl
scoreboard objectives add uniqueitems.tp_chorus minecraft.used:minecraft.chorus_fruit
scoreboard objectives add uniqueitems.tmp dummy
scoreboard objectives add uniqueitems.arch_cd dummy
scoreboard objectives add uniqueitems.arch_t dummy
scoreboard objectives add uniqueitems.shot_cd dummy
scoreboard objectives add uniqueitems.shot_t dummy
# Счётчики для сферы эха: шум игрока (шаги, бег, прыжки, плавание), перезарядка радара
scoreboard objectives add uniqueitems.e_walk minecraft.custom:minecraft.walk_one_cm
scoreboard objectives add uniqueitems.e_sprint minecraft.custom:minecraft.sprint_one_cm
scoreboard objectives add uniqueitems.e_jump minecraft.custom:minecraft.jump
scoreboard objectives add uniqueitems.e_swim minecraft.custom:minecraft.swim_one_cm
scoreboard objectives add uniqueitems.noise dummy
scoreboard objectives add uniqueitems.radar_cd dummy
# Сфера сытости: сытость и насыщение до еды, перезарядка способности
scoreboard objectives add uniqueitems.food food
scoreboard objectives add uniqueitems.food_prev dummy
scoreboard objectives add uniqueitems.sat_prev dummy
scoreboard objectives add uniqueitems.sat_cd dummy
# Сфера рабочего (автоплавка) и сфера стелса (таймер невидимости и перезарядка)
scoreboard objectives add uniqueitems.feather_cd dummy
scoreboard objectives add uniqueitems.autosmelt dummy
scoreboard objectives add uniqueitems.stealth_t dummy
scoreboard objectives add uniqueitems.stealth_cd dummy
# Сфера невидимки: уменьшение (таймер и перезарядка) и флаги "две способности сразу"
scoreboard objectives add uniqueitems.shrink_t dummy
scoreboard objectives add uniqueitems.shrink_cd dummy
scoreboard objectives add uniqueitems.st_combo_i dummy
scoreboard objectives add uniqueitems.st_combo_s dummy
# Блокировка повторного срабатывания ПКМ, флаг баффа стелса, показ перезарядки над хотбаром
scoreboard objectives add uniqueitems.use_lock dummy
scoreboard objectives add uniqueitems.use_t dummy
scoreboard objectives add uniqueitems.st_buff dummy
scoreboard objectives add uniqueitems.ui_on dummy
scoreboard objectives add uniqueitems.ui_g dummy
scoreboard objectives add uniqueitems.mig dummy
# Сфера мобильности (таймер усиления прыжка в тиках, перезарядка) и сфера стелса (флаг уменьшенного размера)
scoreboard objectives add uniqueitems.mob_t dummy
scoreboard objectives add uniqueitems.mob_cd dummy
scoreboard objectives add uniqueitems.ice_t dummy
# Сфера мобильности: вездеход (таймер в тиках, перезарядка, флаг ходьбы по снегу)
# Метки таяния льда и обсидиана вездехода (таймер в тиках, стадия)
scoreboard objectives add uniqueitems.st_small dummy
# Таймеры баффов (перезарядка не идёт, пока бафф действует)
scoreboard objectives add uniqueitems.radar_t dummy
scoreboard objectives add uniqueitems.feather_t dummy
# Сфера рабочего: статистика добытых блоков (дроп зависит от сломанного блока)
scoreboard objectives add uniqueitems.m_stone minecraft.mined:minecraft.stone
scoreboard objectives add uniqueitems.m_clay minecraft.mined:minecraft.clay
# Сфера фермера: перезарядка роста, стадия роста у метки, статистика добытых культур (опыт за грядки)
scoreboard objectives add uniqueitems.farm_cd dummy
scoreboard objectives add uniqueitems.grow_s dummy
scoreboard objectives add uniqueitems.m_wheat minecraft.mined:minecraft.wheat
scoreboard objectives add uniqueitems.m_carrot minecraft.mined:minecraft.carrots
scoreboard objectives add uniqueitems.m_potato minecraft.mined:minecraft.potatoes
scoreboard objectives add uniqueitems.m_beet minecraft.mined:minecraft.beetroots
scoreboard objectives add uniqueitems.m_wart minecraft.mined:minecraft.nether_wart
scoreboard objectives add uniqueitems.m_sweet minecraft.mined:minecraft.sweet_berry_bush
scoreboard objectives add uniqueitems.m_vine minecraft.mined:minecraft.cave_vines
scoreboard objectives add uniqueitems.m_vinep minecraft.mined:minecraft.cave_vines_plant
# Сфера взрыва: перезарядки (правая рука, бросок: 5 минут, левая рука, взрыв из игрока: 2,5 минуты)
scoreboard objectives add uniqueitems.blast_r_cd dummy
scoreboard objectives add uniqueitems.blast_l_cd dummy
# Бросок сферы взрыва: номер владельца и время жизни снаряда
scoreboard objectives add uniqueitems.pid dummy
scoreboard objectives add uniqueitems.proj_t dummy
# Сфера ветра: перезарядки (левая рука 1 минута в единицах по 0.5 с, правая 3,5 секунды в тиках)
scoreboard objectives add uniqueitems.wind_l_cd dummy
scoreboard objectives add uniqueitems.wind_fall_t dummy
# Сфера огня: режим выдачи зачарований по ПКМ (0 выкл., 1 вкл.)
scoreboard objectives add uniqueitems.fire_on dummy
# Запускает цикл проверки сфер раз в 10 тиков (вызывается при загрузке/перезагрузке датапака)
schedule function uniqueitems:tick 10t replace
# Цикл каждый тик (автоплавка)
schedule function uniqueitems:fast_tick 1t replace
