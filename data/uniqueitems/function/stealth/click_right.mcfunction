# ПКМ со сферой невидимки в правой руке: уменьшение игрока в 4 раза на 50 секунд (100 единиц по 0.5 секунды), потом перезарядка 1 минута
execute if score @s uniqueitems.shrink_t matches 1.. run return 0
execute if score @s uniqueitems.shrink_cd matches 1.. run return 0
scoreboard players set @s uniqueitems.shrink_t 100
function uniqueitems:stealth/shrink
# Невидимость уже действует и до её конца осталось больше 5 секунд (больше 10 единиц): обе способности сразу, время не режется, перезарядка потом дольше. Если осталось 5 секунд или меньше, перезарядка не увеличивается
execute if score @s uniqueitems.stealth_t matches 11.. run function uniqueitems:stealth/combo_right
