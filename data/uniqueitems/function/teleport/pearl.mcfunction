# Одно использование эндер-жемчуга: бросок кубика 1..100, возврат жемчужины (в творческом режиме не нужен)
scoreboard players remove @s uniqueitems.tp_pearl 1
execute store result score #roll uniqueitems.tmp run random value 1..100
execute if score #roll uniqueitems.tmp <= #chance uniqueitems.tmp run give @s[gamemode=!creative] minecraft:ender_pearl 1
execute if score @s uniqueitems.tp_pearl matches 1.. run function uniqueitems:teleport/pearl
