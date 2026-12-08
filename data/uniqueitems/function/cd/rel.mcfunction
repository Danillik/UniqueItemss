# Есть ли в руках сфера со способностями (#rel = 1)
scoreboard players set #rel uniqueitems.tmp 0
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"echo"}}] run scoreboard players set #rel uniqueitems.tmp 1
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"satiety"}}] run scoreboard players set #rel uniqueitems.tmp 1
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"feather"}}] run scoreboard players set #rel uniqueitems.tmp 1
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"worker"}}] run scoreboard players set #rel uniqueitems.tmp 1
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"farmer"}}] run scoreboard players set #rel uniqueitems.tmp 1
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"stealth"}}] run scoreboard players set #rel uniqueitems.tmp 1
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"mobility"}}] run scoreboard players set #rel uniqueitems.tmp 1
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"blast"}}] run scoreboard players set #rel uniqueitems.tmp 1
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"wind"}}] run scoreboard players set #rel uniqueitems.tmp 1
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"archer"}}] run scoreboard players set #rel uniqueitems.tmp 1
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"shooter"}}] run scoreboard players set #rel uniqueitems.tmp 1
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"fire"}}] run scoreboard players set #rel uniqueitems.tmp 1
