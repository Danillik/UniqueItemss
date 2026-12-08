# Какая сфера в руках, та и срабатывает (основная рука главнее)
execute unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"archer"}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"blast"}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"echo"}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"farmer"}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"feather"}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"fire"}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"mobility"}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"satiety"}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"shooter"}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"stealth"}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"wind"}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"worker"}}] run return 0
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"echo"}}] run return run function uniqueitems:echo/click
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"satiety"}}] run return run function uniqueitems:satiety/click
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"feather"}}] run return run function uniqueitems:feather/click
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"worker"}}] run return run function uniqueitems:worker/click
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"farmer"}}] run return run function uniqueitems:farmer/click
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"stealth"}}] run return run function uniqueitems:stealth/click_main
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"mobility"}}] run return run function uniqueitems:mobility/click_main
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"blast"}}] run return run function uniqueitems:blast/click_main
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"wind"}}] run return run function uniqueitems:wind/click_main
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"archer"}}] run return run function uniqueitems:archer/click
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"shooter"}}] run return run function uniqueitems:shooter/click
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"fire"}}] run return run function uniqueitems:fire/click
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"echo"}}] run return run function uniqueitems:echo/click
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"satiety"}}] run return run function uniqueitems:satiety/click
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"feather"}}] run return run function uniqueitems:feather/click
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"worker"}}] run return run function uniqueitems:worker/click
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"farmer"}}] run return run function uniqueitems:farmer/click
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"stealth"}}] run return run function uniqueitems:stealth/click_left
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"blast"}}] run return run function uniqueitems:blast/click_left
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"wind"}}] run return run function uniqueitems:wind/click_left
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"mobility"}}] run return run function uniqueitems:mobility/click_left
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"archer"}}] run return run function uniqueitems:archer/click
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"shooter"}}] run return run function uniqueitems:shooter/click
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"fire"}}] run return run function uniqueitems:fire/click
