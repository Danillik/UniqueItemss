# Каждый тик, пока строка над хотбаром показана: через 10 тиков после того, как сферу убрали из рук, строка исчезает
function uniqueitems:cd/rel
execute if score #rel uniqueitems.tmp matches 1 run return run scoreboard players set @s uniqueitems.ui_g 10
# Пока действует "Невидимость" или "Уменьшение", строка остаётся и без сферы в руках
execute if score @s uniqueitems.stealth_t matches 1.. run return run scoreboard players set @s uniqueitems.ui_g 10
execute if score @s uniqueitems.shrink_t matches 1.. run return run scoreboard players set @s uniqueitems.ui_g 10
scoreboard players remove @s uniqueitems.ui_g 1
execute if score @s uniqueitems.ui_g matches ..0 run function uniqueitems:cd/clear
