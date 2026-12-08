# Отладочные сферы (метка debug:1b): после использования перезарядка сферы, что в руках, сразу обнуляется
execute unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"archer",debug:1b}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"blast",debug:1b}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"echo",debug:1b}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"farmer",debug:1b}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"feather",debug:1b}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"mobility",debug:1b}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"satiety",debug:1b}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"shooter",debug:1b}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"stealth",debug:1b}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"wind",debug:1b}}] run return 0
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"echo",debug:1b}}] run scoreboard players set @s uniqueitems.radar_cd 0
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"satiety",debug:1b}}] run scoreboard players set @s uniqueitems.sat_cd 0
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"feather",debug:1b}}] run scoreboard players set @s uniqueitems.feather_cd 0
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"farmer",debug:1b}}] run scoreboard players set @s uniqueitems.farm_cd 0
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"stealth",debug:1b}}] run scoreboard players set @s uniqueitems.stealth_cd 0
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"stealth",debug:1b}}] run scoreboard players set @s uniqueitems.shrink_cd 0
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"mobility",debug:1b}}] run scoreboard players set @s uniqueitems.mob_cd 0
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"blast",debug:1b}}] run scoreboard players set @s uniqueitems.blast_l_cd 0
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"blast",debug:1b}}] run scoreboard players set @s uniqueitems.blast_r_cd 0
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"wind",debug:1b}}] run scoreboard players set @s uniqueitems.wind_l_cd 0
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"archer",debug:1b}}] run scoreboard players set @s uniqueitems.arch_cd 0
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"shooter",debug:1b}}] run scoreboard players set @s uniqueitems.shot_cd 0
