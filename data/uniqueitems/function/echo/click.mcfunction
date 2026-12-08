# ПКМ со сферой эха в руке: радар, если он не на перезарядке
execute if score @s uniqueitems.radar_cd matches 1.. run return 0
execute at @s run function uniqueitems:echo/pulse
