# Макрос (slot): убираем нашу Быструю перезарядку, настоящая возвращается (уровень минус 2)
scoreboard players set #lvl uniqueitems.tmp 0
$execute if items entity @s $(slot) *[enchantments~[{enchantments:"uniqueitems:shooter_quick_charge",levels:1}]] run scoreboard players set #lvl uniqueitems.tmp 1
$execute if items entity @s $(slot) *[enchantments~[{enchantments:"uniqueitems:shooter_quick_charge",levels:2}]] run scoreboard players set #lvl uniqueitems.tmp 2
$execute if items entity @s $(slot) *[enchantments~[{enchantments:"uniqueitems:shooter_quick_charge",levels:3}]] run scoreboard players set #lvl uniqueitems.tmp 3
$execute if items entity @s $(slot) *[enchantments~[{enchantments:"uniqueitems:shooter_quick_charge",levels:4}]] run scoreboard players set #lvl uniqueitems.tmp 4
$execute if items entity @s $(slot) *[enchantments~[{enchantments:"uniqueitems:shooter_quick_charge",levels:5}]] run scoreboard players set #lvl uniqueitems.tmp 5
$execute if items entity @s $(slot) *[enchantments~[{enchantments:"uniqueitems:shooter_quick_charge",levels:6}]] run scoreboard players set #lvl uniqueitems.tmp 6
$execute if items entity @s $(slot) *[enchantments~[{enchantments:"uniqueitems:shooter_quick_charge",levels:7}]] run scoreboard players set #lvl uniqueitems.tmp 7
$execute if items entity @s $(slot) *[enchantments~[{enchantments:"uniqueitems:shooter_quick_charge",levels:8}]] run scoreboard players set #lvl uniqueitems.tmp 8
$execute if items entity @s $(slot) *[enchantments~[{enchantments:"uniqueitems:shooter_quick_charge",levels:9}]] run scoreboard players set #lvl uniqueitems.tmp 9
$execute if items entity @s $(slot) *[enchantments~[{enchantments:"uniqueitems:shooter_quick_charge",levels:10}]] run scoreboard players set #lvl uniqueitems.tmp 10
$execute if items entity @s $(slot) *[enchantments~[{enchantments:"uniqueitems:shooter_quick_charge",levels:11}]] run scoreboard players set #lvl uniqueitems.tmp 11
$execute if items entity @s $(slot) *[enchantments~[{enchantments:"uniqueitems:shooter_quick_charge",levels:12}]] run scoreboard players set #lvl uniqueitems.tmp 12
scoreboard players remove #lvl uniqueitems.tmp 2
execute if score #lvl uniqueitems.tmp matches ..-1 run scoreboard players set #lvl uniqueitems.tmp 0
$item modify entity @s $(slot) uniqueitems:shooter/qc_restore
