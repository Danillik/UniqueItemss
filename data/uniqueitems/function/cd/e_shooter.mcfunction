execute if score @s uniqueitems.shot_t matches 1.. run function uniqueitems:cd/timer {id:"shooter",name:"Скорострел",color:"red",obj:"shot_t",div:20,tc:"green"}
execute unless score @s uniqueitems.shot_t matches 1.. if score @s uniqueitems.shot_cd matches 1.. run function uniqueitems:cd/timer {id:"shooter",name:"Скорострел",color:"red",obj:"shot_cd",div:2,tc:"red"}
