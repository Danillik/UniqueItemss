# Рокет-джамп: зелёного таймера нет. Красная перезарядка (1 минута = 120 единиц по 0.5 секунды) появляется через секунду после использования, то есть когда осталось 118 единиц или меньше
execute if score @s uniqueitems.wind_l_cd matches 1..118 run function uniqueitems:cd/timer {id:"wind",name:"Рокет-джамп",color:"aqua",obj:"wind_l_cd",div:2,tc:"red"}
