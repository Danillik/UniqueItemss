# Бросок сферы (от лица владельца): летающий предмет с текстурой сферы, дальше его ведёт proj_step
tag @s add uniqueitems.thrower
execute at @s anchored eyes positioned ^ ^ ^1 run summon minecraft:item_display ~ ~ ~ {Tags:["uniqueitems.proj","uniqueitems.new"],teleport_duration:1,item_display:"ground",item:{id:"minecraft:totem_of_undying",count:1,components:{"minecraft:item_model":"minecraft:player_head","minecraft:profile":{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvOWU0MzUyNjgwZDBiYjI5YjkxMzhhZjc4MzMwMWEzOTFiMzQwOTBjYjQ5NDFkNTJjMDg3Y2E3M2M4MDM2Y2I1MSJ9fX0="}]}}}}
scoreboard players operation @e[type=minecraft:item_display,tag=uniqueitems.new] uniqueitems.pid = @s uniqueitems.pid
execute as @e[type=minecraft:item_display,tag=uniqueitems.new] at @s rotated as @a[tag=uniqueitems.thrower,limit=1] run tp @s ~ ~ ~ ~ ~
tag @e[type=minecraft:item_display,tag=uniqueitems.new] remove uniqueitems.new
tag @s remove uniqueitems.thrower
playsound minecraft:entity.snowball.throw player @a ~ ~ ~ 1 0.7
