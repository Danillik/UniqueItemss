# Игрок держит ПКМ с предметом (достижение using_item срабатывает каждый тик): способность один раз за нажатие
advancement revoke @s only uniqueitems:use
# Пока ПКМ держат, таймер обновляется; блокировка снимается через 2 тика после отпускания (fast_tick)
scoreboard players set @s uniqueitems.use_t 2
execute if score @s uniqueitems.use_lock matches 1 run return 0
scoreboard players set @s uniqueitems.use_lock 1
function uniqueitems:use_dispatch
# Отладочные сферы (give/debug): перезарядка сразу обнуляется
execute if items entity @s weapon.* *[custom_data~{unique_items:{debug:1b}}] run function uniqueitems:debug/reset_cd
# Состояние над хотбаром обновляется сразу после нажатия
function uniqueitems:cd/show
