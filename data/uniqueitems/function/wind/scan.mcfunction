# Раз в 10 тиков: перезарядка левой руки (1 единица = 0.5 секунды, 120 = 1 минута).
# Страховка: бонус безопасного падения не должен остаться без таймера
execute unless score @s uniqueitems.wind_fall_t matches 1.. run attribute @s minecraft:safe_fall_distance modifier remove uniqueitems:wind_fall
execute if score @s uniqueitems.wind_l_cd matches 1.. run scoreboard players remove @s uniqueitems.wind_l_cd 1
