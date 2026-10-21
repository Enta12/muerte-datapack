# @s = mort sans tueur direct — ouvre une fenetre de reclaim (5 min)

scoreboard players add $next muerte.slot 1
scoreboard players operation @s muerte.slot = $next muerte.slot
scoreboard players set @s muerte.reclaim_t 6000
tag @s add muerte.reclaimable

# Cause inconnue → piege
execute unless score @s muerte.cause matches 1..5 run scoreboard players set @s muerte.cause 4
execute if score @s muerte.cause matches 0 run scoreboard players set @s muerte.cause 4

execute store result storage muerte:temp slot int 1 run scoreboard players get @s muerte.slot
data modify storage muerte:temp cause set value "piege"
execute if score @s muerte.cause matches 1 run data modify storage muerte:temp cause set value "chute"
execute if score @s muerte.cause matches 2 run data modify storage muerte:temp cause set value "lave"
execute if score @s muerte.cause matches 3 run data modify storage muerte:temp cause set value "feu"
execute if score @s muerte.cause matches 5 run data modify storage muerte:temp cause set value "noyade"

# Ligne toujours visible meme si le bouton macro echoue
tellraw @a[tag=muerte.participant] [{"selector":"@s","color":"red"},{"text":" est mort — reclaim ouvert 5 min (/trigger reclaim)","color":"gray"}]

function muerte:death/announce_reclaim with storage muerte:temp
