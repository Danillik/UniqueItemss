# ПКМ со сферой фермера в руке: все культуры в радиусе 65 блоков вырастают полностью, перезарядка 10 минут (1200 единиц по 0.5 секунды)
execute if score @s uniqueitems.farm_cd matches 1.. run return 0
scoreboard players set @s uniqueitems.farm_cd 1200
execute at @s run function uniqueitems:farmer/grow
