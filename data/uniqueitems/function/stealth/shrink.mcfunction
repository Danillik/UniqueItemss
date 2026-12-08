# Уменьшаем игрока в 4 раза (размер 1 -> 0.25): скорость, прыжок, высота шага и досягаемость остаются такими, какие даёт уменьшенный размер. Урон от падения отключён (см. ниже)
# Старые компенсации (из прошлых версий) на всякий случай снимаем, чтобы они не остались у игрока
attribute @s minecraft:movement_speed modifier remove uniqueitems:stealth_small
attribute @s minecraft:jump_strength modifier remove uniqueitems:stealth_small
attribute @s minecraft:step_height modifier remove uniqueitems:stealth_small
attribute @s minecraft:safe_fall_distance modifier remove uniqueitems:stealth_small
attribute @s minecraft:block_interaction_range modifier remove uniqueitems:stealth_small
attribute @s minecraft:entity_interaction_range modifier remove uniqueitems:stealth_small
# Урон от падения не действует, пока игрок уменьшен: безопасная высота падения огромная (снимается в unshrink)
attribute @s minecraft:safe_fall_distance modifier add uniqueitems:stealth_small 1000 add_value
attribute @s minecraft:scale modifier remove uniqueitems:stealth_small
attribute @s minecraft:scale modifier add uniqueitems:stealth_small -0.75 add_value
scoreboard players set @s uniqueitems.st_small 1
