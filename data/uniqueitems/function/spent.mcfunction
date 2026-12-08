# Сфера израсходована (вместо неё в руке тотем с меткой spent): возвращаем полную сферу и применяем способность
# Достижение срабатывает ДО подмены предмета, поэтому проверка идёт из fast_tick (каждый тик)
execute unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"echo",spent:1b}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"feather",spent:1b}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"satiety",spent:1b}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"stealth",spent:1b}}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"worker",spent:1b}}] run return 0
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"echo",spent:1b}}] run return run function uniqueitems:echo/restore_main
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"satiety",spent:1b}}] run return run function uniqueitems:satiety/restore_main
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"feather",spent:1b}}] run return run function uniqueitems:feather/restore_main
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"worker",spent:1b}}] run return run function uniqueitems:worker/restore_main
execute if items entity @s weapon.mainhand *[custom_data~{unique_items:{sphere:"stealth",spent:1b}}] run return run function uniqueitems:stealth/restore_main
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"echo",spent:1b}}] run return run function uniqueitems:echo/restore_off
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"satiety",spent:1b}}] run return run function uniqueitems:satiety/restore_off
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"feather",spent:1b}}] run return run function uniqueitems:feather/restore_off
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"worker",spent:1b}}] run return run function uniqueitems:worker/restore_off
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"stealth",spent:1b}}] run return run function uniqueitems:stealth/restore_off
