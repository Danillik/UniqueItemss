# Взрыв второй способности: ванильный взрыв силой 10 в текущей точке, плюс искусственное разрушение обсидиана и прочных блоков (тег blast_drop) с дропом, потому что ванильный взрыв такой силы их не берёт
# Перед вызовом: в счёте #me (uniqueitems.tmp) номер владельца (uniqueitems.pid)
# Чтобы изменить силу, поменяйте explosion_power в команде summon ниже
execute as @a if score @s uniqueitems.pid = #me uniqueitems.tmp run tag @s add uniqueitems.me
# Обсидиан и прочные блоки, которые ванильный взрыв не берёт
function uniqueitems:blast/blocks
# Ванильный динамит с нулевым запалом и заданной силой взрыва
summon minecraft:tnt ~ ~ ~ {fuse:0,explosion_power:10.0f}
tag @a[tag=uniqueitems.me] remove uniqueitems.me
