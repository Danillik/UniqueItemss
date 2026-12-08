# ПКМ со сферой рабочего в руке: включаем или выключаем автоплавку (состояние показывает cd/show)
# Выключение вынесено в отдельную функцию с return: иначе после сброса счёта следующая строка снова включала режим
execute if score @s uniqueitems.autosmelt matches 1 run return run function uniqueitems:worker/click_off
scoreboard players set @s uniqueitems.autosmelt 1
scoreboard players set @s uniqueitems.m_stone 0
scoreboard players set @s uniqueitems.m_clay 0
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"worker"}}] run function uniqueitems:worker/autosmelt_apply
