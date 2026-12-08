# Одно использование плода хоруса: бросок кубика 1..100, возврат плода (в творческом режиме не нужен)
scoreboard players remove @s uniqueitems.tp_chorus 1
execute store result score #roll uniqueitems.tmp run random value 1..100
execute if score #roll uniqueitems.tmp <= #chance uniqueitems.tmp run give @s[gamemode=!creative] minecraft:chorus_fruit 1
execute if score @s uniqueitems.tp_chorus matches 1.. run function uniqueitems:teleport/chorus
