# Сферы невидимки нет в руках: только время окончания действующих способностей (перезарядки не показываем)
execute if score @s uniqueitems.stealth_t matches 1.. run function uniqueitems:cd/timer {id:"stealth_i",name:"Невидимость",color:"dark_gray",obj:"stealth_t",div:2,tc:"green"}
execute if score @s uniqueitems.shrink_t matches 1.. run function uniqueitems:cd/timer {id:"stealth_s",name:"Уменьшение",color:"dark_gray",obj:"shrink_t",div:2,tc:"green"}
