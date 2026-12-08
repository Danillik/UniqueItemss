# ПКМ со сферой невидимки в левой руке: невидимость без частиц на 50 секунд (100 единиц по 0.5 секунды), потом перезарядка 1 минута
execute if score @s uniqueitems.stealth_t matches 1.. run return 0
execute if score @s uniqueitems.stealth_cd matches 1.. run return 0
effect give @s minecraft:invisibility 50 0 true
scoreboard players set @s uniqueitems.stealth_t 100
# Уменьшение уже действует и до его конца осталось больше 5 секунд (больше 10 единиц): обе способности сразу, время не режется, перезарядка потом дольше. Если осталось 5 секунд или меньше, перезарядка не увеличивается
execute if score @s uniqueitems.shrink_t matches 11.. run function uniqueitems:stealth/combo_left
