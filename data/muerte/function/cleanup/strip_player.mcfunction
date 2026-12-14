# @s = joueur à purger (tags muerte.* + sync génération)

gamemode survival @s[gamemode=spectator]
execute if entity @s[tag=muerte.spirit] run function muerte:pact/strip_spirit
gamemode survival @s[tag=muerte.duelist]
effect clear @s minecraft:blindness

tag @s remove muerte.participant
tag @s remove muerte.armored
tag @s remove muerte.revenant
tag @s remove muerte.hub
tag @s remove muerte.spirit
tag @s remove muerte.duelist
tag @s remove muerte.coli_wait
tag @s remove muerte.coli_a
tag @s remove muerte.pact
tag @s remove muerte.pact_wait
tag @s remove muerte.pact_tp
tag @s remove muerte.nohead
tag @s remove muerte.brume_death
tag @s remove muerte._loser
tag @s remove muerte._a
tag @s remove muerte._s
tag @s remove muerte._me
tag @s remove muerte._ktarget
tag @s remove muerte.alive
tag @s remove muerte.place_armed
tag @s remove muerte.pl_near
tag @s remove muerte.dead
tag @s remove muerte.died_now
tag @s remove muerte.kill_taken
tag @s remove muerte.reclaimable
tag @s remove muerte.force_indirect
tag @s remove muerte.invisible
tag @s remove muerte.winner
tag @s remove muerte.endwinner
tag @s remove muerte.bountied
tag @s remove muerte._bounty_ok
tag @s remove muerte._bountier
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
