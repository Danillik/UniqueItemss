# Каждый тик, пока действует "Скорострел" (shot_t в тиках, 600 = 30 секунд)
scoreboard players remove @s uniqueitems.shot_t 1
execute if score @s uniqueitems.shot_t matches ..0 run function uniqueitems:shooter/qc_remove
