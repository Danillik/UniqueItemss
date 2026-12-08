# Прыгучесть (правая рука) и Ледоход (левая рука): обе способности сферы показываются сразу
execute if score @s uniqueitems.mob_t matches 1.. run function uniqueitems:cd/timer {id:"mobility",name:"Прыгучесть",color:"yellow",obj:"mob_t",div:20,tc:"green"}
execute unless score @s uniqueitems.mob_t matches 1.. if score @s uniqueitems.mob_cd matches 1.. run function uniqueitems:cd/timer {id:"mobility",name:"Прыгучесть",color:"yellow",obj:"mob_cd",div:2,tc:"red"}
execute if score @s uniqueitems.ice_t matches 1.. run function uniqueitems:cd/toggle {name:"Ледоход",color:"yellow",st:"вкл.",sc:"green"}
execute unless score @s uniqueitems.ice_t matches 1.. run function uniqueitems:cd/toggle {name:"Ледоход",color:"yellow",st:"выкл.",sc:"red"}
