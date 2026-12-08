# Снаряд приземлился: настоящий взрыв в его точке, и только теперь у владельца стартует перезарядка 5 минут (600 единиц по 0.5 секунды)
scoreboard players operation #me uniqueitems.tmp = @s uniqueitems.pid
execute as @a if score @s uniqueitems.pid = #me uniqueitems.tmp run scoreboard players set @s uniqueitems.blast_r_cd 600
tag @s remove uniqueitems.proj
execute at @s run function uniqueitems:blast/real_boom
kill @s
