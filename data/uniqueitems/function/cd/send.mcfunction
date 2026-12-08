# Показываем собранную строку (storage uniqueitems:ui, line): все способности сфер из обеих рук сразу
title @s actionbar {nbt:"line[]",storage:"uniqueitems:ui",interpret:true,separator:{text:"  |  ",color:"dark_gray"}}
scoreboard players set @s uniqueitems.ui_on 1
scoreboard players set @s uniqueitems.ui_g 10
