# @s = mort non reclamee a temps

tag @s remove muerte.reclaimable
scoreboard players set @s muerte.reclaim_t 0
tellraw @a[tag=muerte.participant] [{"text":"[Muerte] ","color":"yellow"},{"text":"Personne n'a reclame la mort de ","color":"yellow"},{"selector":"@s"},{"text":" — point perdu.","color":"yellow"}]
title @a[tag=muerte.participant] actionbar [{"text":"Reclaim expire : ","color":"yellow"},{"selector":"@s"}]
