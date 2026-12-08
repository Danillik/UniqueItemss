# Сфера в руке: шанс 10%, сила динамита +20%
execute unless predicate uniqueitems:chance_10 run return 0
execute as @e[nbt={HurtTime:10s},tag=!uniqueitems.me,distance=..160,sort=nearest,limit=1] at @s positioned ~ ~0.5 ~ run function uniqueitems:blast/boom_48
