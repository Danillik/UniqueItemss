execute if score @s uniqueitems.fire_on matches 1 run function uniqueitems:cd/toggle {name:"Зачарования огня",color:"#ff6a00",st:"вкл.",sc:"green"}
execute unless score @s uniqueitems.fire_on matches 1 run function uniqueitems:cd/toggle {name:"Зачарования огня",color:"#ff6a00",st:"выкл.",sc:"red"}
