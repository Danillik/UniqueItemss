# Зачарования сферы огня выдаются только когда режим включён (ПКМ). Выключен: снимаем всё, что выдали
execute unless score @s uniqueitems.fire_on matches 1 run return run function uniqueitems:fire/ench_remove
function uniqueitems:fire/ench_apply
