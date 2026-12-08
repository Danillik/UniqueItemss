# ПКМ со сферой взрыва в левой руке: взрыв силой кристалла Энда из игрока, блоки не страдают, владелец невредим. Перезарядка 2,5 минуты = 300 единиц по 0.5 секунды
execute if score @s uniqueitems.blast_l_cd matches 1.. run return 0
scoreboard players set @s uniqueitems.blast_l_cd 300
tag @s add uniqueitems.me
execute at @s positioned ~ ~1 ~ run function uniqueitems:blast/boom_6
tag @s remove uniqueitems.me
