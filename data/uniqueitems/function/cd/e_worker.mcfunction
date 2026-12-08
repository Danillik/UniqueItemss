execute if score @s uniqueitems.autosmelt matches 1 run function uniqueitems:cd/toggle {name:"Автоплавка",color:"gold",st:"вкл.",sc:"green"}
execute unless score @s uniqueitems.autosmelt matches 1 run function uniqueitems:cd/toggle {name:"Автоплавка",color:"gold",st:"выкл.",sc:"red"}
