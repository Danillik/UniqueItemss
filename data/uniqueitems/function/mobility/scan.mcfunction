# Раз в 10 тиков: перезарядка (не идёт, пока действует усиление прыжка) (1 единица = 0.5 секунды, 60 единиц = 30 секунд)
execute if score @s uniqueitems.mob_cd matches 1.. unless score @s uniqueitems.mob_t matches 1.. run scoreboard players remove @s uniqueitems.mob_cd 1
# Страховка: усиление закончилось, а модификатор остался
execute unless score @s uniqueitems.mob_t matches 1.. run attribute @s minecraft:jump_strength modifier remove uniqueitems:mobility_jump
