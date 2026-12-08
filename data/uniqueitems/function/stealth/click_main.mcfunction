# Сфера стелса в основной (правой) руке: уменьшение. Если сфера есть и в левой руке, срабатывают обе способности сразу (с штрафом)
function uniqueitems:stealth/click_right
execute if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"stealth"}}] run function uniqueitems:stealth/click_left
