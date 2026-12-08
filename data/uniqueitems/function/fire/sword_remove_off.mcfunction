execute unless items entity @s weapon.* #uniqueitems:fire_melee run return 0
execute if items entity @s weapon.offhand #uniqueitems:fire_melee *[custom_data~{unique_items:{fire_bonus:1b}}] run item modify entity @s weapon.offhand uniqueitems:fire/sword_remove
