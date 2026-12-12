# @s = duelliste battu (ou deconnecte puis revenu) alors que le duel est fini : redevient spectateur
tag @s remove muerte.duelist
tag @s remove muerte.coli_wait
tag @s remove muerte.coli_a
tag @s remove muerte._loser
effect clear @s
gamemode spectator @s
function muerte:death/pick_target
function muerte:death/attach
