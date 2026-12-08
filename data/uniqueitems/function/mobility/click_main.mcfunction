# Сфера мобильности в основной (правой) руке: усиленный прыжок. Если сфера есть и в левой руке, срабатывает и "Ледоход"
function uniqueitems:mobility/click_right
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"mobility"}}] run function uniqueitems:mobility/click_left
