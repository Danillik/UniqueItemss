execute if score @s uniqueitems.arch_t matches 1.. run function uniqueitems:cd/timer {id:"archer",name:"Усиленный выстрел",color:"red",obj:"arch_t",div:20,tc:"green"}
execute unless score @s uniqueitems.arch_t matches 1.. if score @s uniqueitems.arch_cd matches 1.. run function uniqueitems:cd/timer {id:"archer",name:"Усиленный выстрел",color:"red",obj:"arch_cd",div:2,tc:"red"}
