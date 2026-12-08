# ПКМ со сферой перышка в руке: "Безопасное падение" - урон от падения отключён на 8 секунд (атрибут safe_fall_distance), перезарядка 60 секунд (120 единиц по 10 тиков, идёт после окончания действия)
execute if score @s uniqueitems.feather_cd matches 1.. run return 0
execute if score @s uniqueitems.feather_t matches 1.. run return 0
scoreboard players set @s uniqueitems.feather_cd 120
# Таймер действия в тиках (160 = 8 секунд), перезарядка не идёт, пока он больше 0
scoreboard players set @s uniqueitems.feather_t 160
attribute @s minecraft:safe_fall_distance modifier remove uniqueitems:feather_safe
attribute @s minecraft:safe_fall_distance modifier add uniqueitems:feather_safe 1000 add_value
