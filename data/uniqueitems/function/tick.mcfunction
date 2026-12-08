# Мод UniqueItems Boost ставит #uim_t=1 каждый тик. Нет мода - работает оригинальная логика.
execute if score #uim_t uniqueitems.tmp matches 1 run return run function uniqueitems:opt/tick
function uniqueitems:vanilla/tick
