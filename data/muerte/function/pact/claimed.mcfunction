# @s = victime en attente (tag muerte.pact_wait) dont la mort vient d'etre reclamee ; claimer = tag muerte._claimer
tag @s remove muerte.pact_wait
scoreboard players operation @s muerte.killer = @a[tag=muerte._claimer,limit=1] muerte.id
function muerte:pact/spirit
