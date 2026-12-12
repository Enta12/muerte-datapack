# @s = participant avec reclaim >= 1

scoreboard players operation #req muerte.slot = @s reclaim
scoreboard players set @s reclaim 0

execute unless score $match muerte.state matches 2 run tellraw @s {"text":"Aucune partie en cours.","color":"red"}
execute unless score $match muerte.state matches 2 run title @s actionbar {"text":"Aucune partie en cours","color":"red"}
execute unless score $match muerte.state matches 2 run return fail

tag @s add muerte._claimer

# Valeur > 1 : slot exact (si un jour un bouton l'utilise). Valeur 1 : plus ancienne.
execute if score #req muerte.slot matches 2.. as @a[tag=muerte.reclaimable,tag=!muerte._claimer] if score @s muerte.slot = #req muerte.slot run tag @s add muerte._claim_tgt
execute unless entity @a[tag=muerte._claim_tgt] run function muerte:reclaim/pick_oldest

execute unless entity @a[tag=muerte._claim_tgt] run tellraw @s {"text":"Aucune mort a reclamer.","color":"red"}
execute unless entity @a[tag=muerte._claim_tgt] run title @s actionbar {"text":"Aucune mort a reclamer","color":"red"}
execute unless entity @a[tag=muerte._claim_tgt] run tag @s remove muerte._claimer
execute unless entity @a[tag=muerte._claim_tgt] run return fail

execute if entity @s[tag=muerte._claim_tgt] run tellraw @s {"text":"Tu ne peux pas reclamer ta propre mort.","color":"red"}
execute if entity @s[tag=muerte._claim_tgt] run title @s actionbar {"text":"Pas ta propre mort","color":"red"}
execute if entity @s[tag=muerte._claim_tgt] run tag @s remove muerte._claimer
execute if entity @s[tag=muerte._claim_tgt] run tag @s remove muerte._claim_tgt
execute unless entity @a[tag=muerte._claim_tgt] run return fail

execute as @a[tag=muerte._claim_tgt,limit=1] run function muerte:reclaim/take
