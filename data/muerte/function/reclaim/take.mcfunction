# @s = victime reclaimable ; claimer = tag muerte._claimer

# Garde-fou : jamais sa propre mort (le reclamant porte tag _claimer)
execute if entity @s[tag=muerte._claimer] run return run function muerte:reclaim/self_refuse
execute unless entity @s[tag=muerte.reclaimable] run tag @a[tag=muerte._claimer] remove muerte._claimer
execute unless entity @s[tag=muerte.reclaimable] run tag @s remove muerte._claim_tgt
execute unless entity @s[tag=muerte.reclaimable] run return fail

tag @s remove muerte.reclaimable
tag @s remove muerte._claim_tgt
scoreboard players set @s muerte.reclaim_t 0
tag @s add muerte.kill_taken

execute as @a[tag=muerte._claimer,limit=1] run scoreboard players add @s muerte.kills 1
scoreboard players operation #msg muerte.kills = @a[tag=muerte._claimer,limit=1] muerte.kills

execute as @a[tag=muerte._claimer,limit=1] run function muerte:color/to_temp
data modify storage muerte:temp ck set from storage muerte:temp color
function muerte:color/to_temp
data modify storage muerte:temp cv set from storage muerte:temp color
data modify storage muerte:temp kills set value 0
execute store result storage muerte:temp kills int 1 run scoreboard players get #msg muerte.kills
function muerte:reclaim/announce_take with storage muerte:temp

# Pacte en attente : la mort reclamee ramene la victime en Esprit, cible = le reclamant
execute if entity @s[tag=muerte.pact_wait] run function muerte:pact/claimed

# Succes « Piegeur » : mort-piege reclamee
execute if score @s muerte.cause matches 4 as @a[tag=muerte._claimer,limit=1] run function muerte:ach/try {id:"trap"}
execute if score @s muerte.cause matches 7 as @a[tag=muerte._claimer,limit=1] run function muerte:ach/try {id:"w_tnt"}
scoreboard players set #w muerte.wolf 0
scoreboard players operation #w muerte.wolf = @s muerte.wolf
execute if score #w muerte.wolf matches 1.. as @a[tag=muerte._claimer,limit=1] if score @s muerte.id = #w muerte.wolf run function muerte:ach/try {id:"w_wolf"}
execute as @a[tag=muerte._claimer,limit=1] run scoreboard players add @s muerte.claims 1
execute as @a[tag=muerte._claimer,limit=1] if score @s muerte.claims matches 3.. run function muerte:ach/try {id:"publicenemy"}

tag @a[tag=muerte._claimer] remove muerte._claimer
