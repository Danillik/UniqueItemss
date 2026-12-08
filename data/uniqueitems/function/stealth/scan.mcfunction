# Для каждого игрока раз в 10 тиков: невидимость и уменьшение (по 100 единиц = 50 секунд), затем отдельные перезарядки (по 120 единиц = 1 минута)
execute if score @s uniqueitems.stealth_t matches 1.. run function uniqueitems:stealth/active
execute if score @s uniqueitems.shrink_t matches 1.. run function uniqueitems:stealth/shrink_active
# Перезарядки не идут, пока действует своя способность; у уменьшения ещё и пока игрок не вернул обычный размер
execute if score @s uniqueitems.stealth_cd matches 1.. unless score @s uniqueitems.stealth_t matches 1.. run scoreboard players remove @s uniqueitems.stealth_cd 1
execute if score @s uniqueitems.shrink_cd matches 1.. unless score @s uniqueitems.shrink_t matches 1.. unless score @s uniqueitems.st_small matches 1..2 run scoreboard players remove @s uniqueitems.shrink_cd 1
# Размер возвращается, когда уменьшение закончилось и есть место
execute if score @s uniqueitems.st_small matches 1..2 unless score @s uniqueitems.shrink_t matches 1.. run function uniqueitems:stealth/unshrink_try
