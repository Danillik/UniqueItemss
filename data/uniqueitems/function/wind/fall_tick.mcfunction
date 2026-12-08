# Каждый тик, пока действует безопасное падение после подброса (200 тиков максимум)
scoreboard players remove @s uniqueitems.wind_fall_t 1
# Через 10 тиков после подброса: как только игрок встал на землю, снимаем бонус (урон от падения уже учтён при приземлении)
execute if score @s uniqueitems.wind_fall_t matches ..190 if entity @s[nbt={OnGround:1b}] run scoreboard players set @s uniqueitems.wind_fall_t 0
execute unless score @s uniqueitems.wind_fall_t matches 1.. run attribute @s minecraft:safe_fall_distance modifier remove uniqueitems:wind_fall
