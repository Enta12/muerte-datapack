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
tag @s remove muerte.winner
tag @s remove muerte._victim
tag @s remove muerte._killer
tag @s remove muerte._claimer
tag @s remove muerte._claim_tgt
tag @s remove muerte._joiner
tag @s remove muerte._spec
tag @s remove muerte._tgt
tag @s remove muerte._recap
tag @s remove muerte._line
tag @s remove muerte._cand

# Quitter la team Muerte du tab (sans reset waypoint — couleur locator conservee)
execute if score @s muerte.id matches 1.. run function muerte:color/leave_team

scoreboard players operation @s muerte.meta = $epoch muerte.meta
