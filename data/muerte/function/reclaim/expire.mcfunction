# @s = mort non reclamee a temps

tag @s remove muerte.reclaimable
scoreboard players set @s muerte.reclaim_t 0
tellraw @a[tag=muerte.participant] [{"text":"Personne n'a reclame la mort de ","color":"gray"},{"selector":"@s","color":"red"},{"text":" — point perdu.","color":"dark_red"}]
title @a[tag=muerte.participant] actionbar [{"text":"Reclaim expire : ","color":"dark_red"},{"selector":"@s"}]
