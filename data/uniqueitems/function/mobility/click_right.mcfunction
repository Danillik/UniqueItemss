# ПКМ со сферой мобильности в правой руке: +0.4 к силе прыжка на 8 секунд (160 тиков), перезарядка 30 секунд
execute if score @s uniqueitems.mob_t matches 1.. run return 0
execute if score @s uniqueitems.mob_cd matches 1.. run return 0
attribute @s minecraft:jump_strength modifier remove uniqueitems:mobility_jump
attribute @s minecraft:jump_strength modifier add uniqueitems:mobility_jump 0.4 add_value
scoreboard players set @s uniqueitems.mob_t 160
scoreboard players set @s uniqueitems.mob_cd 60
