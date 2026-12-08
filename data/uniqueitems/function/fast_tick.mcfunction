# Мод UniqueItems Boost ставит #uim_f=1 каждый тик. Нет мода - работает оригинальная логика.
execute if score #uim_f uniqueitems.tmp matches 1 run return run function uniqueitems:opt/fast_tick
function uniqueitems:vanilla/fast_tick
