# Возвращаем обычный размер (старые компенсации из прошлых версий тоже снимаем)
attribute @s minecraft:scale modifier remove uniqueitems:stealth_small
attribute @s minecraft:movement_speed modifier remove uniqueitems:stealth_small
attribute @s minecraft:jump_strength modifier remove uniqueitems:stealth_small
attribute @s minecraft:step_height modifier remove uniqueitems:stealth_small
attribute @s minecraft:safe_fall_distance modifier remove uniqueitems:stealth_small
attribute @s minecraft:block_interaction_range modifier remove uniqueitems:stealth_small
attribute @s minecraft:entity_interaction_range modifier remove uniqueitems:stealth_small
scoreboard players set @s uniqueitems.st_small 0
