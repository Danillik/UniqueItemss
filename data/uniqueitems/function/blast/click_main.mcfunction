# Сфера взрыва в основной (правой) руке. Если сфера есть и в левой руке, срабатывают обе способности
function uniqueitems:blast/click_right
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"blast"}}] run function uniqueitems:blast/click_left
