# Каждый тик, от лица снаряда: два шага по 0.6 блока (чтобы не пролетать сквозь стены). Снаряд сам не пропадает: летит, пока не приземлится (блок или существо)
# Страховка от вечного полёта: 3000 тиков (2,5 минуты) или падение в бездну/полёт выше предела высоты = обычное приземление со взрывом
scoreboard players add @s uniqueitems.proj_t 1
execute if score @s uniqueitems.proj_t matches 3000.. run return run function uniqueitems:blast/proj_end
execute at @s if entity @s[y=-1000,dy=910] run return run function uniqueitems:blast/proj_end
execute at @s if entity @s[y=2000,dy=100000] run return run function uniqueitems:blast/proj_end
execute at @s run particle minecraft:smoke ~ ~ ~ 0 0 0 0.01 2
function uniqueitems:blast/proj_move
execute if entity @s[tag=uniqueitems.proj] run function uniqueitems:blast/proj_move
