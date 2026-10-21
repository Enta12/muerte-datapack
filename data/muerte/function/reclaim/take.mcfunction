# @s = victime reclaimable ; claimer = tag muerte._claimer

execute unless entity @s[tag=muerte.reclaimable] run tag @a[tag=muerte._claimer] remove muerte._claimer
execute unless entity @s[tag=muerte.reclaimable] run tag @s remove muerte._claim_tgt
execute unless entity @s[tag=muerte.reclaimable] run return fail

tag @s remove muerte.reclaimable
tag @s remove muerte._claim_tgt
scoreboard players set @s muerte.reclaim_t 0
tag @s add muerte.kill_taken

execute as @a[tag=muerte._claimer,limit=1] run scoreboard players add @s muerte.kills 1
scoreboard players operation #msg muerte.kills = @a[tag=muerte._claimer,limit=1] muerte.kills

tellraw @a[tag=muerte.participant] [{"selector":"@a[tag=muerte._claimer,limit=1]","color":"gold"},{"text":" a reclame la mort de ","color":"gray"},{"selector":"@s","color":"red"},{"text":" — Total : ","color":"dark_gray"},{"score":{"name":"#msg","objective":"muerte.kills"},"color":"white"}]
title @a[tag=muerte.participant] actionbar [{"selector":"@a[tag=muerte._claimer,limit=1]","color":"gold"},{"text":" +1 reclaim","color":"green"}]

tag @a[tag=muerte._claimer] remove muerte._claimer
