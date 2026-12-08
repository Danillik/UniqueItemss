# Игрок нанёс урон мечом или стрелой (достижение blast_hit): с шансом взрываем жертву
advancement revoke @s only uniqueitems:blast_hit
# Взрыв сам наносит урон от имени игрока (по марке), но не мечом/стрелой, поэтому цикла нет
tag @s add uniqueitems.me
execute if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"blast"}}] run function uniqueitems:blast/hit_hand
execute unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"blast"}}] if items entity @s container.* *[custom_data~{unique_items:{sphere:"blast"}}] run function uniqueitems:blast/hit_inv
tag @s remove uniqueitems.me
