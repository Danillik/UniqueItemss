# Раз в 10 тиков: перезарядки сферы взрыва (1 единица = 0.5 секунды: правая рука (бросок) 600 = 5 минут, левая (взрыв из игрока) 300 = 2,5 минуты)
execute if score @s uniqueitems.blast_r_cd matches 1.. run scoreboard players remove @s uniqueitems.blast_r_cd 1
execute if score @s uniqueitems.blast_l_cd matches 1.. run scoreboard players remove @s uniqueitems.blast_l_cd 1
