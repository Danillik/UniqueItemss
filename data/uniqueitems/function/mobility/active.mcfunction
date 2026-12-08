# Каждый тик, пока идёт усиление прыжка (160 тиков = 8 секунд)
scoreboard players remove @s uniqueitems.mob_t 1
execute if score @s uniqueitems.mob_t matches ..0 run attribute @s minecraft:jump_strength modifier remove uniqueitems:mobility_jump
