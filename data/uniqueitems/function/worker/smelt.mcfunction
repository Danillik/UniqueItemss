# Игрок с включённой автоплавкой (вызывается каждый тик от игрока): переплавляем каждый свежий дроп рядом
# Количество дропа уже учитывает "Удачу", переплавка его не меняет
# Сначала дроп зависит от сломанного блока (статистика "добыто"): камень -> гладкий камень, глина -> терракота
execute if score @s uniqueitems.m_stone matches 1.. as @e[type=item,distance=..10,tag=!uniqueitems.seen,nbt={Item:{id:"minecraft:cobblestone"}}] run function uniqueitems:worker/block_drop_stone
execute if score @s uniqueitems.m_clay matches 1.. as @e[type=item,distance=..10,tag=!uniqueitems.seen,nbt={Item:{id:"minecraft:clay_ball"}}] run function uniqueitems:worker/block_drop_clay
scoreboard players set @s uniqueitems.m_stone 0
scoreboard players set @s uniqueitems.m_clay 0
execute as @e[type=item,distance=..10,tag=!uniqueitems.seen] at @s run function uniqueitems:worker/smelt_item
