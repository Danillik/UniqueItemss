# Первая взрывчатка (левая рука) и Вторая взрывчатка (правая рука)
execute if score @s uniqueitems.blast_l_cd matches 1.. run function uniqueitems:cd/timer {id:"blast_l",name:"Первая взрывчатка",color:"dark_red",obj:"blast_l_cd",div:2,tc:"red"}
execute if score @s uniqueitems.blast_r_cd matches 1.. run function uniqueitems:cd/timer {id:"blast_r",name:"Вторая взрывчатка",color:"dark_red",obj:"blast_r_cd",div:2,tc:"red"}
