# Выполняется для каждого игрока раз в 10 тиков
# Шум: игрок шумел, если с прошлой проверки он ходил (без Shift), бежал, прыгал или плыл
scoreboard players set @s uniqueitems.noise 0
execute if score @s uniqueitems.e_walk matches 1.. run scoreboard players set @s uniqueitems.noise 1
execute if score @s uniqueitems.e_sprint matches 1.. run scoreboard players set @s uniqueitems.noise 1
execute if score @s uniqueitems.e_jump matches 1.. run scoreboard players set @s uniqueitems.noise 1
execute if score @s uniqueitems.e_swim matches 1.. run scoreboard players set @s uniqueitems.noise 1
scoreboard players set @s uniqueitems.e_walk 0
scoreboard players set @s uniqueitems.e_sprint 0
scoreboard players set @s uniqueitems.e_jump 0
scoreboard players set @s uniqueitems.e_swim 0
# Перезарядка радара: 1 единица = 10 тиков (240 единиц = 2 минуты)
# Пока светятся игроки (баф 5 секунд = 10 единиц), перезарядка не идёт
execute if score @s uniqueitems.radar_cd matches 1.. unless score @s uniqueitems.radar_t matches 1.. run scoreboard players remove @s uniqueitems.radar_cd 1
execute if score @s uniqueitems.radar_t matches 1.. run scoreboard players remove @s uniqueitems.radar_t 1
