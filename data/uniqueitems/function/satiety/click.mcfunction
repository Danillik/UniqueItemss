# ПКМ со сферой сытости в руке: полностью восполняем голод и насыщение и снимаем эффект "Голод", перезарядка 1,5 минуты
execute if score @s uniqueitems.sat_cd matches 1.. run return 0
execute store result score #sat uniqueitems.tmp run data get entity @s foodSaturationLevel 1
execute if score @s uniqueitems.food matches 20 if score #sat uniqueitems.tmp matches 20.. unless entity @s[nbt={active_effects:[{id:"minecraft:hunger"}]}] run return run title @s actionbar {text:"Вы уже сыты",color:"gray"}
# Эффект "Насыщение" 20 уровня за один тик: +20 к голоду и насыщению (оба ограничены максимумом)
effect give @s minecraft:saturation 1 19 true
# Дебафф "Голод" снимается
effect clear @s minecraft:hunger
scoreboard players set @s uniqueitems.sat_cd 180
execute at @s run playsound minecraft:entity.player.burp player @a ~ ~ ~ 1 1
