# ПКМ со сферой ветра в левой руке: 3 заряда ветра под ноги, взрываются сразу и подбрасывают игрока. Перезарядка 1 минута = 120 единиц по 0.5 секунды
execute if score @s uniqueitems.wind_l_cd matches 1.. run return 0
scoreboard players set @s uniqueitems.wind_l_cd 120
# Прямое попадание зарядов не ранит
effect give @s minecraft:resistance 1 4 true
# Вместо плавного падения: огромная безопасная высота падения на время полёта (до 10 секунд или до приземления, см. wind/fall_tick)
attribute @s minecraft:safe_fall_distance modifier remove uniqueitems:wind_fall
attribute @s minecraft:safe_fall_distance modifier add uniqueitems:wind_fall 200 add_value
scoreboard players set @s uniqueitems.wind_fall_t 200
execute at @s positioned ~ ~0.1 ~ run function uniqueitems:wind/burst
