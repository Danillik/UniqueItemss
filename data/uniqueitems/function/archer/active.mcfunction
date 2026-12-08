# Каждый тик, пока действует "Усиленный выстрел" (arch_t в тиках, 600 = 30 секунд)
scoreboard players remove @s uniqueitems.arch_t 1
execute if score @s uniqueitems.arch_t matches ..0 run function uniqueitems:archer/power_remove
