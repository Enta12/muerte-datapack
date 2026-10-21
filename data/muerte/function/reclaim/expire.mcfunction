# @s = mort non réclamée à temps

tag @s remove muerte.reclaimable
scoreboard players set @s muerte.reclaim_t 0
tellraw @a[tag=muerte.participant] [{"text":"Personne n'a réclamé la mort de ","color":"gray"},{"selector":"@s","color":"red"},{"text":" — point perdu.","color":"dark_red"}]
