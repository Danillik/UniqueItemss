# Сфера в инвентаре: запоминаем сытость и насыщение до еды (насыщение хранится в сотых долях)
scoreboard players operation @s uniqueitems.food_prev = @s uniqueitems.food
execute store result score @s uniqueitems.sat_prev run data get entity @s foodSaturationLevel 100
