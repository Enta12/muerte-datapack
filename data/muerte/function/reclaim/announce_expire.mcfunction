# @s = victime — $(color)

$tellraw @a[tag=muerte.participant] [{"text":"[Muerte] ","color":"yellow"},{"text":"Personne n'a reclame la mort de ","color":"yellow"},{"selector":"@s","color":"#$(color)"},{"text":" — point perdu.","color":"yellow"}]
title @a[tag=muerte.participant] actionbar [{"text":"Reclaim expire","color":"yellow"}]
