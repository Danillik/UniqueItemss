# Сферы нет в хотбаре и руке: снимаем зачарования, которые она дала (мечи и луки с пометкой). Лёгкие проверки по всем слотам сразу, циклы по слотам только если есть что снимать
execute unless items entity @s container.* *[custom_data~{unique_items:{fire_bonus:1b}}] unless items entity @s container.* *[custom_data~{unique_items:{fire_flame:1b}}] unless items entity @s weapon.* *[custom_data~{unique_items:{fire_bonus:1b}}] unless items entity @s weapon.* *[custom_data~{unique_items:{fire_flame:1b}}] run return 0
execute if items entity @s container.* *[custom_data~{unique_items:{fire_bonus:1b}}] run function uniqueitems:fire/sword_remove_loop
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{fire_bonus:1b}}] run function uniqueitems:fire/sword_remove_off
execute if items entity @s container.* *[custom_data~{unique_items:{fire_flame:1b}}] run function uniqueitems:fire/bow_remove_loop
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{fire_flame:1b}}] run function uniqueitems:fire/bow_remove_off
