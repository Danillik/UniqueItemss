# Снимаем атрибуты
attribute @s minecraft:safe_fall_distance modifier remove uniqueitems:feather_fall
attribute @s minecraft:safe_fall_distance modifier remove uniqueitems:feather_fall_boots
# У всех ботинок с пометкой: -1 к "Невесомости" и снятие пометки
execute if items entity @s container.0 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.0 uniqueitems:feather/remove
execute if items entity @s container.1 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.1 uniqueitems:feather/remove
execute if items entity @s container.2 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.2 uniqueitems:feather/remove
execute if items entity @s container.3 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.3 uniqueitems:feather/remove
execute if items entity @s container.4 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.4 uniqueitems:feather/remove
execute if items entity @s container.5 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.5 uniqueitems:feather/remove
execute if items entity @s container.6 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.6 uniqueitems:feather/remove
execute if items entity @s container.7 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.7 uniqueitems:feather/remove
execute if items entity @s container.8 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.8 uniqueitems:feather/remove
execute if items entity @s container.9 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.9 uniqueitems:feather/remove
execute if items entity @s container.10 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.10 uniqueitems:feather/remove
execute if items entity @s container.11 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.11 uniqueitems:feather/remove
execute if items entity @s container.12 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.12 uniqueitems:feather/remove
execute if items entity @s container.13 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.13 uniqueitems:feather/remove
execute if items entity @s container.14 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.14 uniqueitems:feather/remove
execute if items entity @s container.15 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.15 uniqueitems:feather/remove
execute if items entity @s container.16 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.16 uniqueitems:feather/remove
execute if items entity @s container.17 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.17 uniqueitems:feather/remove
execute if items entity @s container.18 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.18 uniqueitems:feather/remove
execute if items entity @s container.19 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.19 uniqueitems:feather/remove
execute if items entity @s container.20 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.20 uniqueitems:feather/remove
execute if items entity @s container.21 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.21 uniqueitems:feather/remove
execute if items entity @s container.22 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.22 uniqueitems:feather/remove
execute if items entity @s container.23 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.23 uniqueitems:feather/remove
execute if items entity @s container.24 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.24 uniqueitems:feather/remove
execute if items entity @s container.25 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.25 uniqueitems:feather/remove
execute if items entity @s container.26 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.26 uniqueitems:feather/remove
execute if items entity @s container.27 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.27 uniqueitems:feather/remove
execute if items entity @s container.28 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.28 uniqueitems:feather/remove
execute if items entity @s container.29 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.29 uniqueitems:feather/remove
execute if items entity @s container.30 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.30 uniqueitems:feather/remove
execute if items entity @s container.31 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.31 uniqueitems:feather/remove
execute if items entity @s container.32 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.32 uniqueitems:feather/remove
execute if items entity @s container.33 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.33 uniqueitems:feather/remove
execute if items entity @s container.34 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.34 uniqueitems:feather/remove
execute if items entity @s container.35 *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s container.35 uniqueitems:feather/remove
execute if items entity @s armor.feet *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s armor.feet uniqueitems:feather/remove
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{feather_bonus:1b}}] run item modify entity @s weapon.offhand uniqueitems:feather/remove
