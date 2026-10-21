# @s = joueur à purger (tags muerte.* + sync génération)

gamemode survival @s[gamemode=spectator]
effect clear @s minecraft:blindness

tag @s remove muerte.participant
tag @s remove muerte.alive
tag @s remove muerte.dead
tag @s remove muerte.died_now
tag @s remove muerte.kill_taken
tag @s remove muerte.reclaimable
tag @s remove muerte.force_indirect
tag @s remove muerte.invisible
tag @s remove muerte._victim
tag @s remove muerte._killer
tag @s remove muerte._claimer
tag @s remove muerte._claim_tgt
tag @s remove muerte._joiner
tag @s remove muerte._spec
tag @s remove muerte._tgt

team leave @s
waypoint modify @s color reset

scoreboard players operation @s muerte.meta = $epoch muerte.meta
