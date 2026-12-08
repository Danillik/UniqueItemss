# Невидимость закончилась: возвращаем размер только если над головой есть место, чтобы игрок не застрял в блоках
# Пока места нет, st_small = 2: у строки перезарядки появляется "(!)" и сама перезарядка не идёт
execute at @s unless block ~ ~1 ~ #minecraft:replaceable run return run scoreboard players set @s uniqueitems.st_small 2
execute at @s unless block ~ ~1.79 ~ #minecraft:replaceable run return run scoreboard players set @s uniqueitems.st_small 2
function uniqueitems:stealth/unshrink
