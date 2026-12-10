# @s = joueur avec muerte.ach_coins >= 1 — verse les pieces netherite (portrait = son pseudo)
function muerte:end/resolve_name
execute unless data storage muerte:temp portrait run tellraw @s {"text":"[Succes] Impossible de lire ton pseudo : pieces gardees pour plus tard.","color":"red"}
execute unless data storage muerte:temp portrait run return fail

data modify storage coins:temp portrait set from storage muerte:temp portrait
data modify storage coins:temp type set value "netherite"
execute store result storage coins:temp count int 1 run scoreboard players get @s muerte.ach_coins
function coins:give with storage coins:temp
tellraw @s [{"text":"[Succes] ","color":"gold","bold":true},{"text":"+","color":"gray"},{"score":{"name":"@s","objective":"muerte.ach_coins"},"color":"white"},{"text":" piece(s) netherite versee(s).","color":"gray"}]
execute at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1 1.2
scoreboard players set @s muerte.ach_coins 0
