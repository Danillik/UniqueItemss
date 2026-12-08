# Эхо-радар: пока горит подсветка, только название без таймера, затем красный таймер перезарядки
execute if score @s uniqueitems.radar_t matches 1.. run function uniqueitems:cd/name {name:"Эхо-радар",color:"light_purple"}
execute unless score @s uniqueitems.radar_t matches 1.. if score @s uniqueitems.radar_cd matches 1.. run function uniqueitems:cd/timer {id:"echo",name:"Эхо-радар",color:"light_purple",obj:"radar_cd",div:2,tc:"red"}
