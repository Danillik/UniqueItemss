# Раз в 10 тиков: перезарядка "Роста" (1 единица = 0.5 секунды, 1200 единиц = 10 минут)
execute if score @s uniqueitems.farm_cd matches 1.. run scoreboard players remove @s uniqueitems.farm_cd 1
