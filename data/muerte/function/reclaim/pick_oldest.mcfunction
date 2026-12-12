# Choisit la mort reclaimable au plus petit slot (FIFO), jamais celle du reclamant (tag _claimer)

scoreboard players set #min muerte.slot 2147483647
execute as @a[tag=muerte.reclaimable,tag=!muerte._claimer] run function muerte:reclaim/pick_oldest_as
execute as @a[tag=muerte.reclaimable,tag=!muerte._claimer] if score @s muerte.slot = #min muerte.slot run tag @s add muerte._claim_tgt
