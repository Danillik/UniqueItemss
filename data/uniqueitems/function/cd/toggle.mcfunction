# Макрос (name, color, st, sc): переключаемая способность, например "Автоплавка — вкл."
$data modify storage uniqueitems:ui line append value [{text:"$(name)",color:"$(color)"},{text:" — ",color:"gray"},{text:"$(st)",color:"$(sc)"}]
