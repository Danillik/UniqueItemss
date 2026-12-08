# ПКМ со сферой в любой руке: "Усиленный выстрел" на 30 секунд, перезарядка 60 секунд (120 единиц по 10 тиков, идёт после окончания действия)
execute if score @s uniqueitems.arch_cd matches 1.. run return 0
scoreboard players set @s uniqueitems.arch_cd 120
scoreboard players set @s uniqueitems.arch_t 600
function uniqueitems:archer/power_apply
