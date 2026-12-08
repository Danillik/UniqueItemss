# Предмет-дроп (от самого предмета): один раз переплавляем по обычным рецептам печи, если рецепт есть
tag @s add uniqueitems.seen
# Предметы, которые игрок сам выбросил, не трогаем; старые предметы тоже (свежий дроп имеет возраст 0-4 тика)
execute if data entity @s Thrower run return 0
execute store result score #age uniqueitems.tmp run data get entity @s Age
execute unless score #age uniqueitems.tmp matches 0..4 run return 0
# Временный маркер-армор-стенд "печь": кладём в его руку предмет, применяем рецепт плавки (item_modifier furnace_smelt), возвращаем обратно
summon armor_stand ~ ~ ~ {Marker:1b,Invisible:1b,NoGravity:1b,Silent:1b,Tags:["uniqueitems.smelter"]}
data modify entity @e[type=armor_stand,tag=uniqueitems.smelter,limit=1,sort=nearest] equipment.mainhand set from entity @s Item
item modify entity @e[type=armor_stand,tag=uniqueitems.smelter,limit=1,sort=nearest] weapon.mainhand uniqueitems:smelt
data modify entity @s Item set from entity @e[type=armor_stand,tag=uniqueitems.smelter,limit=1,sort=nearest] equipment.mainhand
item replace entity @e[type=armor_stand,tag=uniqueitems.smelter,limit=1,sort=nearest] weapon.mainhand with air
kill @e[type=armor_stand,tag=uniqueitems.smelter,distance=..2]
