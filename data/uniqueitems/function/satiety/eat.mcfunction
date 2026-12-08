# Игрок доел еду или выпил зелье (вызывается из достижения satiety/eat), сфера сытости в инвентаре: +30% к сытости и насыщению
advancement revoke @s only uniqueitems:satiety/eat
# В руке инвентарный бафф отключён
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"satiety"}}] run return 0
execute unless items entity @s container.* *[custom_data~{unique_items:{sphere:"satiety"}}] run return 0
execute unless score @s uniqueitems.food_prev matches 0.. run return 0
# Сколько получили с прошлого снимка: голод в единицах, насыщение в сотых
scoreboard players operation #df uniqueitems.tmp = @s uniqueitems.food
scoreboard players operation #df uniqueitems.tmp -= @s uniqueitems.food_prev
execute store result score #ds uniqueitems.tmp run data get entity @s foodSaturationLevel 100
scoreboard players operation #ds uniqueitems.tmp -= @s uniqueitems.sat_prev
execute if score #df uniqueitems.tmp matches ..-1 run scoreboard players set #df uniqueitems.tmp 0
execute if score #ds uniqueitems.tmp matches ..-1 run scoreboard players set #ds uniqueitems.tmp 0
# 30% от голода: (df * 3 + 5) / 10 с округлением
scoreboard players set #3 uniqueitems.tmp 3
scoreboard players set #5 uniqueitems.tmp 5
scoreboard players set #10 uniqueitems.tmp 10
scoreboard players operation #nf uniqueitems.tmp = #df uniqueitems.tmp
scoreboard players operation #nf uniqueitems.tmp *= #3 uniqueitems.tmp
scoreboard players operation #nf uniqueitems.tmp += #5 uniqueitems.tmp
scoreboard players operation #nf uniqueitems.tmp /= #10 uniqueitems.tmp
# 30% от насыщения (эффект даёт 2 насыщения на единицу): (ds * 3 + 1000) / 2000 с округлением
scoreboard players set #1000 uniqueitems.tmp 1000
scoreboard players set #2000 uniqueitems.tmp 2000
scoreboard players operation #ns uniqueitems.tmp = #ds uniqueitems.tmp
scoreboard players operation #ns uniqueitems.tmp *= #3 uniqueitems.tmp
scoreboard players operation #ns uniqueitems.tmp += #1000 uniqueitems.tmp
scoreboard players operation #ns uniqueitems.tmp /= #2000 uniqueitems.tmp
scoreboard players operation #nf uniqueitems.tmp > #ns uniqueitems.tmp
# Выдаём бонус эффектом "Насыщение" (уровень на 1 меньше, чем число единиц), максимум 8 единиц
execute if score #nf uniqueitems.tmp matches 1 run effect give @s minecraft:saturation 1 0 true
execute if score #nf uniqueitems.tmp matches 2 run effect give @s minecraft:saturation 1 1 true
execute if score #nf uniqueitems.tmp matches 3 run effect give @s minecraft:saturation 1 2 true
execute if score #nf uniqueitems.tmp matches 4 run effect give @s minecraft:saturation 1 3 true
execute if score #nf uniqueitems.tmp matches 5 run effect give @s minecraft:saturation 1 4 true
execute if score #nf uniqueitems.tmp matches 6 run effect give @s minecraft:saturation 1 5 true
execute if score #nf uniqueitems.tmp matches 7 run effect give @s minecraft:saturation 1 6 true
execute if score #nf uniqueitems.tmp matches 8.. run effect give @s minecraft:saturation 1 7 true
