# @s = tueur (participant avec muerte.pk ≥ 1), partie en cours

execute unless score $match muerte.state matches 2 run scoreboard players set @s muerte.pk 0
execute unless score $match muerte.state matches 2 run return fail

execute unless entity @s[tag=muerte.participant] run scoreboard players set @s muerte.pk 0
execute unless entity @s[tag=muerte.participant] run return fail

# Victime : mort ce tick, pas une mort environnementale forcee en reclaim
execute unless entity @a[tag=muerte.participant,tag=!muerte.force_indirect,scores={muerte.deaths=1..}] run scoreboard players set @s muerte.pk 0
execute unless entity @a[tag=muerte.participant,tag=!muerte.force_indirect,scores={muerte.deaths=1..}] run return fail

scoreboard players add @s muerte.kills 1
scoreboard players remove @s muerte.pk 1

tag @a[tag=muerte.participant,tag=!muerte.force_indirect,scores={muerte.deaths=1..},limit=1] add muerte._victim
execute as @a[tag=muerte._victim,limit=1] run function muerte:kill/mark_victim

# Feedback tueur : +1 au centre (assez long pour être lu) + détail en chat
scoreboard players operation #msg muerte.kills = @s muerte.kills
title @s times 10 60 20
title @s title {"text":"+1","color":"green","bold":true}
title @s subtitle [{"text":"Total : ","color":"gray"},{"score":{"name":"#msg","objective":"muerte.kills"},"color":"white"}]
tellraw @s [{"text":"+1 kill","color":"green","bold":true},{"text":" — Ton total pour cette partie : ","color":"gray"},{"score":{"name":"#msg","objective":"muerte.kills"},"color":"white"}]

# Les autres participants voient la ligne dans le chat
tag @s add muerte._killer
tellraw @a[tag=muerte.participant,tag=!muerte._killer] [{"selector":"@a[tag=muerte._killer,limit=1]","color":"gold"},{"text":" a tué ","color":"gray"},{"selector":"@a[tag=muerte._victim,limit=1]","color":"red"},{"text":" (+1).","color":"dark_gray"}]
tag @s remove muerte._killer
tag @a[tag=muerte._victim] remove muerte._victim

# Plusieurs kills la même tick
execute if score @s muerte.pk matches 1.. run function muerte:kill/direct
