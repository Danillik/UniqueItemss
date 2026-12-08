# Сломан камень (дроп булыжник): выпадает гладкий камень, как при переплавке самого блока
execute if data entity @s Thrower run return 0
execute store result score #age uniqueitems.tmp run data get entity @s Age
execute unless score #age uniqueitems.tmp matches 0..4 run return 0
tag @s add uniqueitems.seen
data modify entity @s Item.id set value "minecraft:smooth_stone"
