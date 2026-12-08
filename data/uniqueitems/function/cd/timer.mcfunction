# Макрос (id, name, color, obj, div, tc): "Название — N сек." (tc: red = перезарядка, green = действует). obj считается в единицах по div тиков/единиц, округляем вверх
$scoreboard players set #div uniqueitems.tmp $(div)
$scoreboard players operation #cd_$(id) uniqueitems.tmp = @s uniqueitems.$(obj)
$scoreboard players operation #cd_$(id) uniqueitems.tmp += #div uniqueitems.tmp
$scoreboard players remove #cd_$(id) uniqueitems.tmp 1
$scoreboard players operation #cd_$(id) uniqueitems.tmp /= #div uniqueitems.tmp
$data modify storage uniqueitems:ui line append value [{text:"$(name)",color:"$(color)"},{text:" — ",color:"gray"},{score:{name:"#cd_$(id)",objective:"uniqueitems.tmp"},color:"$(tc)"},{text:" сек.",color:"$(tc)"}]
