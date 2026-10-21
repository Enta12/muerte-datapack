# @s = participant avec reclaim ≥ 1

scoreboard players operation #req muerte.slot = @s reclaim
scoreboard players set @s reclaim 0

tag @s add muerte._claimer

# Bouton : slot exact
execute as @a[tag=muerte.reclaimable] if score @s muerte.slot = #req muerte.slot run tag @s add muerte._claim_tgt

# /trigger reclaim (valeur 1) sans mort au slot 1 → plus ancienne en attente
execute unless entity @a[tag=muerte._claim_tgt] if score #req muerte.slot matches 1 run function muerte:reclaim/pick_oldest

execute unless entity @a[tag=muerte._claim_tgt] run tellraw @s {"text":"Aucune mort à réclamer.","color":"red"}
execute unless entity @a[tag=muerte._claim_tgt] run tag @s remove muerte._claimer
execute unless entity @a[tag=muerte._claim_tgt] run return fail

# Pas sa propre mort
execute if entity @s[tag=muerte._claim_tgt] run tellraw @s {"text":"Tu ne peux pas réclamer ta propre mort.","color":"red"}
execute if entity @s[tag=muerte._claim_tgt] run tag @s remove muerte._claimer
execute if entity @s[tag=muerte._claim_tgt] run tag @s remove muerte._claim_tgt
execute unless entity @a[tag=muerte._claim_tgt] run return fail

execute as @a[tag=muerte._claim_tgt,limit=1] run function muerte:reclaim/take
