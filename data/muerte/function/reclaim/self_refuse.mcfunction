# @s = reclamant qui visait sa propre mort : refus, aucun point, aucun Esprit
tellraw @s {"text":"Tu ne peux pas reclamer ta propre mort.","color":"red"}
title @s actionbar {"text":"Pas ta propre mort","color":"red"}
tag @s remove muerte._claimer
tag @s remove muerte._claim_tgt
return fail
