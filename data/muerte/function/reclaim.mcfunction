# /function muerte:reclaim {name:"Pseudo"}
# @s = demandeur (doit etre participant)

execute unless score $match muerte.state matches 2 run tellraw @s {"text":"Aucune partie en cours.","color":"red"}
execute unless score $match muerte.state matches 2 run return fail

execute unless entity @s[tag=muerte.participant] run tellraw @s {"text":"Seuls les participants peuvent reclamer.","color":"red"}
execute unless entity @s[tag=muerte.participant] run return fail

tag @s add muerte._claimer
$execute as @a[tag=muerte.reclaimable,name="$(name)",limit=1] run tag @s add muerte._claim_tgt

execute unless entity @a[tag=muerte._claim_tgt] run tellraw @s {"text":"Aucune mort a reclamer pour ce joueur.","color":"red"}
execute unless entity @a[tag=muerte._claim_tgt] run tag @s remove muerte._claimer
execute unless entity @a[tag=muerte._claim_tgt] run return fail

execute if entity @s[tag=muerte._claim_tgt] run tellraw @s {"text":"Tu ne peux pas reclamer ta propre mort.","color":"red"}
execute if entity @s[tag=muerte._claim_tgt] run tag @s remove muerte._claimer
execute if entity @s[tag=muerte._claim_tgt] run tag @s remove muerte._claim_tgt
execute unless entity @a[tag=muerte._claim_tgt] run return fail

execute as @a[tag=muerte._claim_tgt,limit=1] run function muerte:reclaim/take
