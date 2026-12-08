# Обсидиан и прочие блоки, которые ванильный взрыв не ломает (тег blast_drop), разрушаем с дропом. Остальное ломает настоящий взрыв
execute if block ~ ~ ~ #uniqueitems:blast_drop run setblock ~ ~ ~ air destroy
