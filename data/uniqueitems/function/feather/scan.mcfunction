# Перезарядка "Безопасного падения": 1 единица = 10 тиков
# Пока действует "Безопасное падение" (feather_t в тиках, уменьшается в feather/active каждый тик), перезарядка не идёт
execute if score @s uniqueitems.feather_cd matches 1.. unless score @s uniqueitems.feather_t matches 1.. run scoreboard players remove @s uniqueitems.feather_cd 1
