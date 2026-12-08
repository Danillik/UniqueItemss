# Взрыв силой динамита +20% (мощность 4.8), без урона блокам. Сфера в руке
# Метка-источник в центре взрыва (от неё считается отбрасывание), дым и звук
summon minecraft:marker ~ ~ ~ {Tags:["uniqueitems.blast_src"]}
particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force
particle minecraft:poof ~ ~ ~ 2.4 2.4 2.4 0.15 80 force
particle minecraft:large_smoke ~ ~ ~ 2.4 2.4 2.4 0.05 30 force
playsound minecraft:entity.generic.explode player @a ~ ~ ~ 4 0.7
# Урон по ярусам расстояния: ((i*i+i)/2*7*D+1), где i = 1 - расстояние/D, D = 2*мощность. Получают урон все существа и предметы вокруг, кроме владельца (тег uniqueitems.me)
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=..0.5] run damage @s 65 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=0.5001..1] run damage @s 60 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=1.0001..1.5] run damage @s 55 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=1.5001..2] run damage @s 50 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=2.0001..2.5] run damage @s 46 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=2.5001..3] run damage @s 42 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=3.0001..3.5] run damage @s 37 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=3.5001..4] run damage @s 33 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=4.0001..4.5] run damage @s 30 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=4.5001..5] run damage @s 26 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=5.0001..5.5] run damage @s 23 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=5.5001..6] run damage @s 19 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=6.0001..6.5] run damage @s 16 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=6.5001..7] run damage @s 13 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=7.0001..7.5] run damage @s 11 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=7.5001..8] run damage @s 8 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=8.0001..8.5] run damage @s 6 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=8.5001..9] run damage @s 4 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=9.0001..9.5] run damage @s 2 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=9.5001..9.6] run damage @s 1 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
kill @e[type=minecraft:marker,tag=uniqueitems.blast_src]
