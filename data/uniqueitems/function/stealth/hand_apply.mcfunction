# Ручные баффы (сфера в руке или активна невидимость): скорость подкрадывания 1.0 (как ходьба) плюс +30% к скорости на шифте (в fast_tick) = скорость бега, +1 к эффективности движения
attribute @s minecraft:sneaking_speed modifier add uniqueitems:stealth_hand 0.7 add_value
attribute @s minecraft:movement_efficiency modifier add uniqueitems:stealth_hand 1 add_value
scoreboard players set @s uniqueitems.st_buff 1
