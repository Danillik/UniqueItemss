# Баффы больше не нужны: снимаем
attribute @s minecraft:sneaking_speed modifier remove uniqueitems:stealth_hand
attribute @s minecraft:movement_efficiency modifier remove uniqueitems:stealth_hand
function uniqueitems:stealth/sprint_off
scoreboard players set @s uniqueitems.st_buff 0
