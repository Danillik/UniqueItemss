# Невидимость (левая рука) и Уменьшение (правая рука): обе способности сферы показываются сразу
execute if score @s uniqueitems.stealth_t matches 1.. run function uniqueitems:cd/timer {id:"stealth_i",name:"Невидимость",color:"dark_gray",obj:"stealth_t",div:2,tc:"green"}
execute unless score @s uniqueitems.stealth_t matches 1.. if score @s uniqueitems.stealth_cd matches 1.. run function uniqueitems:cd/timer {id:"stealth_i",name:"Невидимость",color:"dark_gray",obj:"stealth_cd",div:2,tc:"red"}
execute if score @s uniqueitems.shrink_t matches 1.. run function uniqueitems:cd/timer {id:"stealth_s",name:"Уменьшение",color:"dark_gray",obj:"shrink_t",div:2,tc:"green"}
execute unless score @s uniqueitems.shrink_t matches 1.. if score @s uniqueitems.shrink_cd matches 1.. run function uniqueitems:cd/timer {id:"stealth_s",name:"Уменьшение",color:"dark_gray",obj:"shrink_cd",div:2,tc:"red"}
execute if score @s uniqueitems.st_small matches 2 if score @s uniqueitems.shrink_cd matches 1.. unless score @s uniqueitems.shrink_t matches 1.. run data modify storage uniqueitems:ui line[-1] append value {text:" (!)",color:"red",bold:true}
