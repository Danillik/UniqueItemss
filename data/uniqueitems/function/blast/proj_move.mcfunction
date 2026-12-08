# Один шаг снаряда: вперёд по направлению броска и немного вниз (дуга)
execute at @s run tp @s ^ ^ ^0.6
execute if score @s uniqueitems.proj_t matches 8.. at @s run tp @s ~ ~-0.03 ~
execute if score @s uniqueitems.proj_t matches 20.. at @s run tp @s ~ ~-0.07 ~
# Чем дольше полёт, тем круче падение, чтобы снаряд, брошенный вверх, гарантированно вернулся на землю
execute if score @s uniqueitems.proj_t matches 60.. at @s run tp @s ~ ~-0.15 ~
execute if score @s uniqueitems.proj_t matches 120.. at @s run tp @s ~ ~-0.4 ~
execute if score @s uniqueitems.proj_t matches 200.. at @s run tp @s ~ ~-1.0 ~
# Столкновение с блоком или существом (первые 3 тика существа не считаются, чтобы не задеть владельца)
execute at @s unless block ~ ~ ~ #minecraft:replaceable run return run function uniqueitems:blast/proj_end
execute if score @s uniqueitems.proj_t matches 3.. at @s if entity @e[distance=..1.2,type=!#uniqueitems:proj_ignore,tag=!uniqueitems.proj] run function uniqueitems:blast/proj_end
