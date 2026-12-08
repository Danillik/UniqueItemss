# ПКМ со сферой огня в любой руке: включаем или выключаем выдачу "Заговора огня" мечам, топорам и "Воспламенения" лукам и арбалетам (состояние показывает cd/show)
# Выключение вынесено в отдельную функцию с return: иначе после сброса счёта следующая строка снова включала режим
execute if score @s uniqueitems.fire_on matches 1 run return run function uniqueitems:fire/click_off
scoreboard players set @s uniqueitems.fire_on 1
function uniqueitems:fire/ench_apply
