# Сфера в инвентаре: шанс 5%, сила динамита. Жертва: ближайшее существо с HurtTime 10 (только что получило урон)
execute unless predicate uniqueitems:chance_5 run return 0
execute as @e[nbt={HurtTime:10s},tag=!uniqueitems.me,distance=..160,sort=nearest,limit=1] at @s positioned ~ ~0.5 ~ run function uniqueitems:blast/boom_4
