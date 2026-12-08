# ПКМ со сферой в любой руке: "Скорострел" на 30 секунд (+2 уровня Быстрой перезарядки), перезарядка 60 секунд (120 единиц по 10 тиков, идёт после окончания действия)
execute if score @s uniqueitems.shot_cd matches 1.. run return 0
scoreboard players set @s uniqueitems.shot_cd 120
scoreboard players set @s uniqueitems.shot_t 600
function uniqueitems:shooter/qc_apply
