# Взрыв силой кристалла Энда (мощность 6), урон существам, блоки не трогает. Вызывать из точки центра, владелец помечен тегом uniqueitems.me
# Метка-источник в центре взрыва (от неё считается отбрасывание), ванильная частица взрыва и звук
summon minecraft:marker ~ ~ ~ {Tags:["uniqueitems.blast_src"]}
particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force
playsound minecraft:entity.generic.explode player @a ~ ~ ~ 4 0.7
# Урон по ярусам расстояния: ((i*i+i)/2*7*D+1), где i = 1 - расстояние/D, D = 2*мощность. Получают урон все существа и предметы вокруг, кроме владельца (тег uniqueitems.me)
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=..0.5] run damage @s 82 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=0.5001..1] run damage @s 77 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=1.0001..1.5] run damage @s 72 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=1.5001..2] run damage @s 67 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=2.0001..2.5] run damage @s 62 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=2.5001..3] run damage @s 58 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=3.0001..3.5] run damage @s 53 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=3.5001..4] run damage @s 49 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=4.0001..4.5] run damage @s 45 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=4.5001..5] run damage @s 41 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=5.0001..5.5] run damage @s 37 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=5.5001..6] run damage @s 34 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=6.0001..6.5] run damage @s 30 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=6.5001..7] run damage @s 27 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=7.0001..7.5] run damage @s 24 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=7.5001..8] run damage @s 21 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=8.0001..8.5] run damage @s 18 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=8.5001..9] run damage @s 15 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=9.0001..9.5] run damage @s 12 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=9.5001..10] run damage @s 10 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=10.0001..10.5] run damage @s 8 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=10.5001..11] run damage @s 5 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=11.0001..11.5] run damage @s 3 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
execute as @e[tag=!uniqueitems.me,type=!#uniqueitems:blast_ignore,distance=11.5001..12] run damage @s 1 minecraft:player_explosion by @e[type=minecraft:marker,tag=uniqueitems.blast_src,limit=1] from @a[tag=uniqueitems.me,limit=1]
kill @e[type=minecraft:marker,tag=uniqueitems.blast_src]
