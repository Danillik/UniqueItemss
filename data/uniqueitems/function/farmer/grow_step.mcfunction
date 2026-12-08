# От лица метки, в её позиции, каждый тик: следующий слой (по оси X) куба 131x131x131 вокруг места использования (радиус 65 блоков)
scoreboard players add @s uniqueitems.grow_s 1
execute if score @s uniqueitems.grow_s matches 1 run function uniqueitems:farmer/grow_1
execute if score @s uniqueitems.grow_s matches 2 run function uniqueitems:farmer/grow_2
execute if score @s uniqueitems.grow_s matches 3 run function uniqueitems:farmer/grow_3
execute if score @s uniqueitems.grow_s matches 4 run function uniqueitems:farmer/grow_4
execute if score @s uniqueitems.grow_s matches 5 run function uniqueitems:farmer/grow_5
execute if score @s uniqueitems.grow_s matches 5.. run kill @s
