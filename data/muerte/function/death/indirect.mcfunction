# @s = mort sans tueur direct — ouvre une fenêtre de reclaim (10 s)

scoreboard players add $next muerte.slot 1
scoreboard players operation @s muerte.slot = $next muerte.slot
scoreboard players set @s muerte.reclaim_t 200
tag @s add muerte.reclaimable

# Cause inconnue → piège
execute unless score @s muerte.cause matches 1..3 run scoreboard players set @s muerte.cause 4

execute store result storage muerte:temp slot int 1 run scoreboard players get @s muerte.slot
data modify storage muerte:temp cause set value "piège"
execute if score @s muerte.cause matches 1 run data modify storage muerte:temp cause set value "chute"
execute if score @s muerte.cause matches 2 run data modify storage muerte:temp cause set value "lave"
execute if score @s muerte.cause matches 3 run data modify storage muerte:temp cause set value "feu"

function muerte:death/announce_reclaim with storage muerte:temp
