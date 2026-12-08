# Сфера в инвентаре: подсвечиваем шумящих игроков в радиусе 20 блоков на 1 секунду (самого владельца не трогаем)
effect give @a[distance=0.01..20,scores={uniqueitems.noise=1}] minecraft:glowing 1 0 true
