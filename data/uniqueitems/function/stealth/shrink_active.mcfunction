# Уменьшение, каждые 10 тиков. Когда закончилось, запускаем перезарядку: 1 минута (120 единиц), после комбо 81 секунда (162). Идёт она только когда игрок вырос обратно
scoreboard players remove @s uniqueitems.shrink_t 1
execute unless score @s uniqueitems.shrink_t matches 0 run return 0
execute if score @s uniqueitems.st_combo_s matches 1 run return run function uniqueitems:stealth/shr_end_combo
scoreboard players set @s uniqueitems.shrink_cd 120
