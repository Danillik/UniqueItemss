# ПКМ со сферой взрыва в правой руке: бросок сферы, при попадании настоящий взрыв (blast/real_boom). Перезарядка 5 минут = 600 единиц по 0.5 секунды
# Перезарядка запускается только когда снаряд приземлился (blast/proj_end). Пока снаряд летит, нового броска нет, таймера нет
execute if score @s uniqueitems.blast_r_cd matches 1.. run return 0
# Снаряд этого игрока ещё в полёте: повторный бросок запрещён
scoreboard players set #chk uniqueitems.tmp -1
scoreboard players operation #chk uniqueitems.tmp = @s uniqueitems.pid
scoreboard players set #fly uniqueitems.tmp 0
execute if score #chk uniqueitems.tmp matches 1.. as @e[type=minecraft:item_display,tag=uniqueitems.proj] if score @s uniqueitems.pid = #chk uniqueitems.tmp run scoreboard players set #fly uniqueitems.tmp 1
execute if score #fly uniqueitems.tmp matches 1 run return 0
scoreboard players add #pid uniqueitems.tmp 1
scoreboard players operation @s uniqueitems.pid = #pid uniqueitems.tmp
function uniqueitems:blast/throw
