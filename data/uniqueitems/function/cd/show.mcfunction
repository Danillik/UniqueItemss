# Раз в 10 тиков и сразу после ПКМ со сферой: собираем строку из способностей ВСЕХ сфер, что лежат в руках (обе руки), и показываем над хотбаром
# Если сферы невидимки нет в руках, но способности действуют, их зелёные таймеры всё равно показываются
# Красный таймер: перезарядка. Зелёный таймер: способность действует. Исчезает через 10 тиков после того, как сферу убрали из рук (cd/hold)
# Без сферы в руках строка нужна только пока действует "Невидимость" или "Уменьшение" (показываем время их окончания)
execute unless items entity @s weapon.* minecraft:totem_of_undying[custom_data~{unique_items:{}}] unless score @s uniqueitems.stealth_t matches 1.. unless score @s uniqueitems.shrink_t matches 1.. run return 0
data modify storage uniqueitems:ui line set value []
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"echo"}}] run function uniqueitems:cd/e_echo
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"satiety"}}] run function uniqueitems:cd/e_satiety
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"feather"}}] run function uniqueitems:cd/e_feather
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"worker"}}] run function uniqueitems:cd/e_worker
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"farmer"}}] run function uniqueitems:cd/e_farmer
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"stealth"}}] run function uniqueitems:cd/e_stealth
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"mobility"}}] run function uniqueitems:cd/e_mobility
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"blast"}}] run function uniqueitems:cd/e_blast
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"wind"}}] run function uniqueitems:cd/e_wind
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"archer"}}] run function uniqueitems:cd/e_archer
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"shooter"}}] run function uniqueitems:cd/e_shooter
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"fire"}}] run function uniqueitems:cd/e_fire
# Сферы невидимки нет в руках: показываем только время окончания действующих способностей
execute unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"stealth"}}] run function uniqueitems:cd/e_stealth_bg
function uniqueitems:cd/rel
execute store result score #n uniqueitems.tmp run data get storage uniqueitems:ui line
execute if score #n uniqueitems.tmp matches 1.. run return run function uniqueitems:cd/send
# Сфера в руке есть, а показывать нечего (всё готово): строку убираем
execute if score #rel uniqueitems.tmp matches 1 if score @s uniqueitems.ui_on matches 1 run function uniqueitems:cd/clear
