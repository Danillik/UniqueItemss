# От лица игрока, сломавшего культуру (по статистике добычи): ищем рядом метки опыта, выпавшие из лут-таблицы при разрушении мотыгой с "Фермерской удачей" II (то есть когда сфера была в руке), и превращаем каждую в шарик опыта на 3 единицы
scoreboard players set @s uniqueitems.m_wheat 0
scoreboard players set @s uniqueitems.m_carrot 0
scoreboard players set @s uniqueitems.m_potato 0
scoreboard players set @s uniqueitems.m_beet 0
scoreboard players set @s uniqueitems.m_wart 0
scoreboard players set @s uniqueitems.m_sweet 0
scoreboard players set @s uniqueitems.m_vine 0
scoreboard players set @s uniqueitems.m_vinep 0
tag @s add uniqueitems.farmer_h
execute at @s as @e[type=minecraft:item,distance=..8,nbt={Item:{components:{"minecraft:custom_data":{unique_items:{farm_xp:1b}}}}}] at @s run function uniqueitems:farmer/xp_item
tag @s remove uniqueitems.farmer_h
