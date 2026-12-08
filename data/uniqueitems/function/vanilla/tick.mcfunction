# Цикл раз в 10 тиков (запускается из load, дальше перезапускает сам себя)
schedule function uniqueitems:tick 10t replace
# Одноразовая миграция старых предметов (старая схема заменяла настоящие зачарования своими)
execute as @a unless score @s uniqueitems.mig matches 1 run function uniqueitems:legacy/migrate
execute as @a if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"archer"}}] run function uniqueitems:archer/inf_2
execute as @a if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"archer"}}] run function uniqueitems:archer/van_strip
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"archer"}}] if items entity @s container.* *[custom_data~{unique_items:{sphere:"archer"}}] run function uniqueitems:archer/inf_1
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"archer"}}] if items entity @s container.* *[custom_data~{unique_items:{sphere:"archer"}}] run function uniqueitems:archer/van_strip
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"archer"}}] unless items entity @s container.* *[custom_data~{unique_items:{sphere:"archer"}}] run function uniqueitems:archer/inf_remove
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"archer"}}] unless items entity @s container.* *[custom_data~{unique_items:{sphere:"archer"}}] run function uniqueitems:archer/van_back
execute as @a run function uniqueitems:archer/scan
execute as @a if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"shooter"}}] run function uniqueitems:shooter/inf_2
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"shooter"}}] if items entity @s container.* *[custom_data~{unique_items:{sphere:"shooter"}}] run function uniqueitems:shooter/inf_1
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"shooter"}}] unless items entity @s container.* *[custom_data~{unique_items:{sphere:"shooter"}}] run function uniqueitems:shooter/inf_remove
execute as @a run function uniqueitems:shooter/scan
# Сфера перышка в хотбаре (или в левой руке): +2 к высоте падения, +1 к невесомости ботинкам (ботинкам под урезание защиты вместо этого ещё +2 к высоте падения)
execute as @a if items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"feather"}}] run function uniqueitems:feather/apply
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"feather"}}] if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"feather"}}] run function uniqueitems:feather/apply
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"feather"}}] unless items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"feather"}}] run function uniqueitems:feather/remove
# Сфера удачи в руке или хотбаре: +1 к "Добыче" мечам и +1 к "Удаче" киркам
execute as @a if items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"luck"}}] run function uniqueitems:luck/hand_apply
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"luck"}}] if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"luck"}}] run function uniqueitems:luck/hand_apply
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"luck"}}] unless items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"luck"}}] run function uniqueitems:luck/hand_remove
# Сфера удачи в инвентаре: +3 к удаче (когда сфера в руке, баффы инвентаря отключены)
execute as @a if items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"luck"}}] run function uniqueitems:luck/remove
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"luck"}}] if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"luck"}}] run function uniqueitems:luck/remove
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"luck"}}] unless items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"luck"}}] if items entity @s container.* *[custom_data~{unique_items:{sphere:"luck"}}] run function uniqueitems:luck/apply
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"luck"}}] unless items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"luck"}}] unless items entity @s container.* *[custom_data~{unique_items:{sphere:"luck"}}] run function uniqueitems:luck/remove
# Сфера рабочего в руке: +1 к "Эффективности" всем инструментам
execute as @a if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"worker"}}] run function uniqueitems:worker/hand_apply
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"worker"}}] run function uniqueitems:worker/hand_remove
# Сфера рабочего в инвентаре: бонус к скорости добычи (когда сфера в руке, баффы инвентаря отключены)
execute as @a if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"worker"}}] run function uniqueitems:worker/remove
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"worker"}}] if items entity @s container.* *[custom_data~{unique_items:{sphere:"worker"}}] run function uniqueitems:worker/apply
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"worker"}}] unless items entity @s container.* *[custom_data~{unique_items:{sphere:"worker"}}] run function uniqueitems:worker/remove
# Сфера мобильности в руке: скорость II, эффективность движения, плавание
execute as @a if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"mobility"}}] run function uniqueitems:mobility/hand_apply
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"mobility"}}] run function uniqueitems:mobility/hand_remove
# Сфера телепортации в руке: жемчуг и плод хоруса не тратятся (100%)
execute as @a if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"teleport"}}] run function uniqueitems:teleport/hand
# Сфера телепортации в инвентаре: 40% шанс не потратить (когда сфера в руке, баффы инвентаря отключены)
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"teleport"}}] if items entity @s container.* *[custom_data~{unique_items:{sphere:"teleport"}}] run function uniqueitems:teleport/inventory
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"teleport"}}] unless items entity @s container.* *[custom_data~{unique_items:{sphere:"teleport"}}] run function uniqueitems:teleport/none
# Сфера глубин в руке или хотбаре: подводное дыхание и скорость копания под водой как у "Подводника"
execute as @a if items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"depth"}}] run function uniqueitems:depth/hand_apply
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"depth"}}] if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"depth"}}] run function uniqueitems:depth/hand_apply
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"depth"}}] unless items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"depth"}}] run function uniqueitems:depth/hand_remove
# Сфера глубин в инвентаре или в левой руке: +1 к скорости плавания (действует и когда сфера в руке)
execute as @a if items entity @s container.* *[custom_data~{unique_items:{sphere:"depth"}}] run function uniqueitems:depth/apply
execute as @a unless items entity @s container.* *[custom_data~{unique_items:{sphere:"depth"}}] if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"depth"}}] run function uniqueitems:depth/apply
execute as @a unless items entity @s container.* *[custom_data~{unique_items:{sphere:"depth"}}] unless items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"depth"}}] run function uniqueitems:depth/remove
# Сфера огня в руке: "Огнестойкость" на 2 секунды, обновляется каждую проверку (и каждый тик в fast_tick)
execute as @a if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"fire"}}] run function uniqueitems:fire/hand_apply
# Сфера огня где угодно в инвентаре, хотбаре или в левой руке: -50% ко времени горения (container.* это слоты 0..35 вместе с хотбаром)
execute as @a if items entity @s container.* *[custom_data~{unique_items:{sphere:"fire"}}] run function uniqueitems:fire/apply
execute as @a unless items entity @s container.* *[custom_data~{unique_items:{sphere:"fire"}}] if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"fire"}}] run function uniqueitems:fire/apply
execute as @a unless items entity @s container.* *[custom_data~{unique_items:{sphere:"fire"}}] unless items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"fire"}}] run function uniqueitems:fire/remove
# Сфера огня в хотбаре или руке: мечам +1 "Заговор огня", лукам и арбалетам "Воспламенение"
execute as @a if items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"fire"}}] run function uniqueitems:fire/ench_gate
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"fire"}}] if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"fire"}}] run function uniqueitems:fire/ench_gate
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"fire"}}] unless items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"fire"}}] run function uniqueitems:fire/ench_remove
# Сфера эха: общие счётчики для всех игроков (шум, перезарядка радара)
execute as @a run function uniqueitems:echo/scan
# Сфера эха в хотбаре: подсветка шумящих игроков (когда сфера в руке, баффы инвентаря отключены)
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"echo"}}] if items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"echo"}}] at @s run function uniqueitems:echo/listen
# Сфера сытости: перезарядка способности
execute as @a run function uniqueitems:satiety/scan
# Сфера сытости в инвентаре: снимок сытости перед едой (+30% применяет достижение satiety/eat; когда сфера в руке, баффы инвентаря отключены)
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"satiety"}}] if items entity @s container.* *[custom_data~{unique_items:{sphere:"satiety"}}] run function uniqueitems:satiety/snapshot
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"satiety"}}] unless items entity @s container.* *[custom_data~{unique_items:{sphere:"satiety"}}] run function uniqueitems:satiety/forget
execute as @a if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"satiety"}}] run function uniqueitems:satiety/forget
# Сфера стелса: таймеры невидимости и перезарядки
execute as @a run function uniqueitems:stealth/scan
execute as @a run function uniqueitems:mobility/scan
# Сфера стелса в руке: подкрадывание и эффективность движения
execute as @a if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"stealth"}}] run function uniqueitems:stealth/hand_apply
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"stealth"}}] if score @s uniqueitems.stealth_t matches 1.. run function uniqueitems:stealth/hand_apply
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"stealth"}}] unless score @s uniqueitems.stealth_t matches 1.. if score @s uniqueitems.shrink_t matches 1.. run function uniqueitems:stealth/hand_apply
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"stealth"}}] unless score @s uniqueitems.stealth_t matches 1.. unless score @s uniqueitems.shrink_t matches 1.. run function uniqueitems:stealth/hand_remove
# Невидимость броню не скрывает: если от прошлых версий осталась спрятанная броня, возвращаем её вид
execute as @a run function uniqueitems:stealth/armor_show
# Сфера взрыва: перезарядки способностей
execute as @a run function uniqueitems:blast/scan
# Сфера ветра в руке или хотбаре: +1 к "Плотности" и "Пробитию" булавам
execute as @a if items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"wind"}}] run function uniqueitems:wind/hand_apply
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"wind"}}] if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"wind"}}] run function uniqueitems:wind/hand_apply
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"wind"}}] unless items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"wind"}}] run function uniqueitems:wind/hand_remove
# Сфера ветра в инвентаре: +1 к "Порыву ветра" булавам (когда сфера в руке, баффы инвентаря отключены)
execute as @a if items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"wind"}}] run function uniqueitems:wind/remove
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"wind"}}] if items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"wind"}}] run function uniqueitems:wind/remove
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"wind"}}] unless items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"wind"}}] if items entity @s container.* *[custom_data~{unique_items:{sphere:"wind"}}] run function uniqueitems:wind/apply
execute as @a unless items entity @s hotbar.* *[custom_data~{unique_items:{sphere:"wind"}}] unless items entity @s weapon.offhand *[custom_data~{unique_items:{sphere:"wind"}}] unless items entity @s container.* *[custom_data~{unique_items:{sphere:"wind"}}] run function uniqueitems:wind/remove
# Сфера ветра: перезарядка способности левой руки
execute as @a run function uniqueitems:wind/scan
# Сфера перышка: перезарядка "Безопасного падения"
execute as @a run function uniqueitems:feather/scan
# Сфера фермера: в руке "Фермерская удача" II на мотыги в инвентаре, иначе в инвентаре I (когда сфера в руке, баффы инвентаря отключены), иначе снимаем; перезарядка роста
execute as @a if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"farmer"}}] run function uniqueitems:farmer/hand_apply
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"farmer"}}] if items entity @s container.* *[custom_data~{unique_items:{sphere:"farmer"}}] run function uniqueitems:farmer/apply
execute as @a unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"farmer"}}] unless items entity @s container.* *[custom_data~{unique_items:{sphere:"farmer"}}] run function uniqueitems:farmer/remove
execute as @a run function uniqueitems:farmer/scan
# Показ способностей над хотбаром (сферы в обеих руках, все баффы и перезарядки сразу), после всех обновлений таймеров
execute as @a run function uniqueitems:cd/show
# Автоплавка как зачарование: пока режим включён и сфера в левой руке, новые инструменты получают его; иначе зачарование снимается (режим остаётся включённым)
execute as @a[scores={uniqueitems.autosmelt=1}] if items entity @s weapon.* *[custom_data~{unique_items:{sphere:"worker"}}] run function uniqueitems:worker/autosmelt_apply
execute as @a[scores={uniqueitems.autosmelt=1}] unless items entity @s weapon.* *[custom_data~{unique_items:{sphere:"worker"}}] run function uniqueitems:worker/autosmelt_remove
