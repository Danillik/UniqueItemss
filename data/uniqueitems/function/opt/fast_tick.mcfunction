# Цикл каждый тик: автоплавка сферы рабочего (нужна, чтобы успеть переплавить дроп до подбора)
# Работает, пока режим включён, сфера в левой руке, а в основной руке инструмент (кирка, топор, лопата и т.д.)
execute as @a[tag=uim.active,scores={uniqueitems.autosmelt=1}] if entity @s[tag=uim.o.worker] if items entity @s weapon.mainhand #minecraft:enchantable/mining at @s run function uniqueitems:worker/smelt
# Сфера израсходована по ПКМ: возвращаем её в руку и применяем способность
execute as @a[tag=uim.active] if items entity @s weapon.* *[custom_data~{unique_items:{spent:1b}}] run function uniqueitems:spent
# Снятие блокировки ПКМ после отпускания
execute as @a[tag=uim.active,scores={uniqueitems.use_lock=1}] run scoreboard players remove @s uniqueitems.use_t 1
execute as @a[tag=uim.active,scores={uniqueitems.use_lock=1,uniqueitems.use_t=..0}] run scoreboard players set @s uniqueitems.use_lock 0
# Сфера стелса: на шифте скорость как при беге (+30% к скорости, как у спринта)
execute as @a[tag=uim.active,scores={uniqueitems.st_buff=1}] if predicate uniqueitems:sneaking run function uniqueitems:stealth/sprint_on
execute as @a[tag=uim.active,scores={uniqueitems.st_buff=1}] unless predicate uniqueitems:sneaking run function uniqueitems:stealth/sprint_off
# Сфера мобильности: таймер усиления прыжка
execute as @a[tag=uim.active,scores={uniqueitems.mob_t=1..}] run function uniqueitems:mobility/active
# Сфера мобильности: "Ледоход" (+1 уровень всем ботинкам, пока режим включён)
execute as @a[tag=uim.active] run function uniqueitems:mobility/walker
# Сфера перышка: таймер "Безопасного падения" (в тиках)
execute as @a[tag=uim.active,scores={uniqueitems.feather_t=1..}] run function uniqueitems:feather/active
# Сфера фермера: опыт за собранные культуры (по статистике добычи) и послойный рост культур вокруг меток
execute as @a[tag=uim.active,scores={uniqueitems.m_wheat=1..}] run function uniqueitems:farmer/harvest
execute as @a[tag=uim.active,scores={uniqueitems.m_carrot=1..}] run function uniqueitems:farmer/harvest
execute as @a[tag=uim.active,scores={uniqueitems.m_potato=1..}] run function uniqueitems:farmer/harvest
execute as @a[tag=uim.active,scores={uniqueitems.m_beet=1..}] run function uniqueitems:farmer/harvest
execute as @a[tag=uim.active,scores={uniqueitems.m_wart=1..}] run function uniqueitems:farmer/harvest
execute as @a[tag=uim.active,scores={uniqueitems.m_sweet=1..}] run function uniqueitems:farmer/harvest
execute as @a[tag=uim.active,scores={uniqueitems.m_vine=1..}] run function uniqueitems:farmer/harvest
execute as @a[tag=uim.active,scores={uniqueitems.m_vinep=1..}] run function uniqueitems:farmer/harvest
execute as @e[type=minecraft:marker,tag=uniqueitems.grow] at @s run function uniqueitems:farmer/grow_step
# Сфера ветра: безопасное падение после подброса
execute as @a[tag=uim.active,scores={uniqueitems.wind_fall_t=1..}] run function uniqueitems:wind/fall_tick
# Сфера взрыва: полёт брошенных сфер
execute as @e[type=minecraft:item_display,tag=uniqueitems.proj] at @s run function uniqueitems:blast/proj_step
# Сфера лучника и сфера стрелка: таймеры действия способностей
execute as @a[tag=uim.active,scores={uniqueitems.arch_t=1..}] run function uniqueitems:archer/active
execute as @a[tag=uim.active,scores={uniqueitems.shot_t=1..}] run function uniqueitems:shooter/active
# Строка способностей над хотбаром исчезает через 10 тиков после того, как сферу убрали из рук
execute as @a[tag=uim.active,scores={uniqueitems.ui_on=1}] run function uniqueitems:cd/hold
schedule function uniqueitems:fast_tick 1t
# Сфера огня в руке: "Огнестойкость" сразу после взятия в руку (раз в тик проверяем, освежаем когда осталась секунда)
execute as @a[tag=uim.active] if entity @s[tag=uim.w.fire] unless predicate uniqueitems:fire_res_ok run effect give @s minecraft:fire_resistance 2 0 true
# Сфера глубин в руке или хотбаре: "Подводное дыхание" сразу
execute as @a[tag=uim.active] if entity @s[tag=uim.b.depth] unless predicate uniqueitems:water_breathing_ok run effect give @s minecraft:water_breathing 2 0 true
execute as @a[tag=uim.active] unless entity @s[tag=uim.b.depth] if entity @s[tag=uim.o.depth] unless predicate uniqueitems:water_breathing_ok run effect give @s minecraft:water_breathing 2 0 true
scoreboard players set #uim_f uniqueitems.tmp 0
