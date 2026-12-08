# Одноразовая миграция предметов игрока со старой схемы (своё зачарование ВМЕСТО настоящего) на новую (своё рядом с настоящим)
# Возвращает настоящие Силу, Бесконечность и Быструю перезарядку и убирает старые зачарования с припиской
function uniqueitems:legacy/archer_power
function uniqueitems:legacy/archer_inf
function uniqueitems:legacy/shooter_qc
function uniqueitems:legacy/shooter_inf
scoreboard players set @s uniqueitems.mig 1
