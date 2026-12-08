# Невидимость, каждые 10 тиков (1 единица = 0.5 секунды). Когда закончилась, запускаем перезарядку: 1 минута (120 единиц), после комбо 81 секунда (162)
scoreboard players remove @s uniqueitems.stealth_t 1
execute unless score @s uniqueitems.stealth_t matches 0 run return 0
execute if score @s uniqueitems.st_combo_i matches 1 run return run function uniqueitems:stealth/inv_end_combo
scoreboard players set @s uniqueitems.stealth_cd 120
