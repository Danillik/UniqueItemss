# Каждый тик, пока действует "Безопасное падение" (feather_t в тиках, 160 = 8 секунд)
scoreboard players remove @s uniqueitems.feather_t 1
# Время вышло: снимаем огромную безопасную высоту падения
execute if score @s uniqueitems.feather_t matches ..0 run attribute @s minecraft:safe_fall_distance modifier remove uniqueitems:feather_safe
