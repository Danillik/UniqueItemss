# ПКМ со сферой мобильности в левой руке: включаем или выключаем "Ледоход" без ограничения по времени и без перезарядки (состояние показывает cd/show)
# Выключение вынесено в отдельную функцию с return, иначе после выключения режим больше не включался
execute if score @s uniqueitems.ice_t matches 1.. run return run function uniqueitems:mobility/click_off
scoreboard players set @s uniqueitems.ice_t 1
