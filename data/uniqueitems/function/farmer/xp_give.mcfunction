# Шарик опыта на 3 единицы за каждую метку на месте сломанной культуры (рекурсия по числу меток)
summon minecraft:experience_orb ~ ~ ~ {Value:3s}
scoreboard players remove #n uniqueitems.tmp 1
execute if score #n uniqueitems.tmp matches 1.. run function uniqueitems:farmer/xp_give
