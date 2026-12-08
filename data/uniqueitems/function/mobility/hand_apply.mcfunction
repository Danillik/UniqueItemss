# Пока сфера в руке: +40% к скорости движения (скорость II), +1 к эффективности движения, +0,08 к скорости плавания (подогнано под +40% скорости движения: плавать выходит как с чистыми 0.5)
attribute @s minecraft:movement_speed modifier add uniqueitems:mobility_hand 0.4 add_multiplied_base
attribute @s minecraft:movement_efficiency modifier add uniqueitems:mobility_hand 1 add_value
attribute @s minecraft:water_movement_efficiency modifier add uniqueitems:mobility_hand 0.08 add_value
# Старые инвентарные модификаторы (до переноса баффов в руку) снимаем, чтобы они не суммировались
attribute @s minecraft:movement_speed modifier remove uniqueitems:mobility
attribute @s minecraft:water_movement_efficiency modifier remove uniqueitems:mobility
