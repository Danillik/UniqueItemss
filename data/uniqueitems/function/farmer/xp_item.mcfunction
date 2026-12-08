# От лица предмета-метки (в её позиции): учитываем, сколько их слиплось в стак, удаляем и роняем шарики опыта на этом месте
execute store result score #n uniqueitems.tmp run data get entity @s Item.count
kill @s
function uniqueitems:farmer/xp_give
