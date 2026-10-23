# @s = tueur (participant avec muerte.pk ≥ 1), partie en cours

execute unless score $match muerte.state matches 2 run scoreboard players set @s muerte.pk 0
execute unless score $match muerte.state matches 2 run return fail

execute unless entity @s[tag=muerte.participant] run scoreboard players set @s muerte.pk 0
execute unless entity @s[tag=muerte.participant] run return fail

execute unless entity @a[tag=muerte.participant,tag=muerte.died_now,tag=!muerte.kill_taken,scores={muerte.deaths=1..}] run scoreboard players set @s muerte.pk 0
execute unless entity @a[tag=muerte.participant,tag=muerte.died_now,tag=!muerte.kill_taken,scores={muerte.deaths=1..}] run return fail

scoreboard players add @s muerte.kills 1
scoreboard players remove @s muerte.pk 1

tag @a[tag=muerte.participant,tag=muerte.died_now,tag=!muerte.kill_taken,scores={muerte.deaths=1..},limit=1] add muerte._victim
execute as @a[tag=muerte._victim,limit=1] run function muerte:kill/mark_victim

scoreboard players operation #msg muerte.kills = @s muerte.kills
title @s times 10 60 20
title @s title {"text":"+1","color":"green","bold":true}
title @s subtitle [{"text":"Total : ","color":"gray"},{"score":{"name":"#msg","objective":"muerte.kills"},"color":"white"}]
tellraw @s [{"text":"+1 kill","color":"green","bold":true},{"text":" — Ton total pour cette partie : ","color":"gray"},{"score":{"name":"#msg","objective":"muerte.kills"},"color":"white"}]

tag @s add muerte._killer
execute as @a[tag=muerte._killer,limit=1] run function muerte:color/to_temp
data modify storage muerte:temp ck set from storage muerte:temp color
execute as @a[tag=muerte._victim,limit=1] run function muerte:color/to_temp
data modify storage muerte:temp cv set from storage muerte:temp color
function muerte:kill/announce with storage muerte:temp
tag @s remove muerte._killer
tag @a[tag=muerte._victim] remove muerte._victim

execute if score @s muerte.pk matches 1.. run function muerte:kill/direct
