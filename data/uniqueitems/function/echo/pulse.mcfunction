# Импульс радара (от игрока): все игроки в радиусе 50 блоков (во все стороны) светятся 5 секунд и получают тьму на то же время, у каждого обнаруженного кричит скалк-крикун (слышит он сам и владелец, если кого-то обнаружил), перезарядка 2 минуты
scoreboard players set @s uniqueitems.radar_cd 240
scoreboard players set @s uniqueitems.radar_t 10
effect give @a[distance=0.01..50] minecraft:glowing 5 0 true
effect give @a[distance=0.01..50] minecraft:darkness 5 0 true
playsound minecraft:block.sculk_sensor.clicking player @a ~ ~ ~ 1.5 0.5
# Каждый обнаруженный игрок слышит крик скалка. Владелец слышит его, если обнаружил хоть кого-то
execute as @a[distance=0.01..50] at @s run playsound minecraft:block.sculk_shrieker.shriek player @s ~ ~ ~ 1 1
execute if entity @a[distance=0.01..50] run playsound minecraft:block.sculk_shrieker.shriek player @s ~ ~ ~ 1 1
particle minecraft:sonic_boom ~ ~1 ~ 0 0 0 0 1
