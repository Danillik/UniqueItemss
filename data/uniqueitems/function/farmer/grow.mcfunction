# От лица игрока в его позиции: эффекты и метка, вокруг которой за 5 тиков (по одному слою в тик, чтобы не вешать сервер) вырастают культуры
playsound minecraft:item.bone_meal.use player @a ~ ~ ~ 2 0.8
particle minecraft:happy_villager ~ ~1 ~ 2 1 2 0 60
summon minecraft:marker ~ ~ ~ {Tags:["uniqueitems.grow","uniqueitems.grow_new"]}
scoreboard players set @e[type=minecraft:marker,tag=uniqueitems.grow_new] uniqueitems.grow_s 0
tag @e[type=minecraft:marker,tag=uniqueitems.grow_new] remove uniqueitems.grow_new
