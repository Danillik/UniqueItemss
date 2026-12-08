execute unless items entity @s weapon.* #uniqueitems:fire_bows run return 0
execute if items entity @s weapon.offhand #uniqueitems:fire_bows *[custom_data~{unique_items:{fire_flame:1b}}] run item modify entity @s weapon.offhand uniqueitems:fire/bow_remove
