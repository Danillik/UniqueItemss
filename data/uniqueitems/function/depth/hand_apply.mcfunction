# Пока сфера в руке: "Подводное дыхание" и скорость копания под водой как у "Подводника" (х5, то есть 0.2 -> 1.0)
effect give @s minecraft:water_breathing 2 0 true
# Если на шлеме уже есть "Подводник", свой бонус снимаем, чтобы скорости не перемножались
execute if items entity @s armor.head *[enchantments~[{enchantments:"minecraft:aqua_affinity"}]] run attribute @s minecraft:submerged_mining_speed modifier remove uniqueitems:depth_hand
execute unless items entity @s armor.head *[enchantments~[{enchantments:"minecraft:aqua_affinity"}]] run attribute @s minecraft:submerged_mining_speed modifier add uniqueitems:depth_hand 4 add_multiplied_total
