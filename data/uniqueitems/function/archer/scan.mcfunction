# Раз в 10 тиков: перезарядка (1 единица = 0.5 секунды), не идёт пока действует способность. Новые предметы получают эффект, пока он активен
execute if score @s uniqueitems.arch_cd matches 1.. unless score @s uniqueitems.arch_t matches 1.. run scoreboard players remove @s uniqueitems.arch_cd 1
execute if score @s uniqueitems.arch_t matches 1.. run function uniqueitems:archer/power_apply
