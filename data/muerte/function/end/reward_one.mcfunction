# @s = participant avec ≥ 1 kill — même schéma que coins:draw/mint

data modify storage coins:temp portrait set from storage muerte:reward portrait
data modify storage coins:temp type set value "netherite"
execute store result storage coins:temp count int 1 run scoreboard players get @s muerte.kills
function coins:give with storage coins:temp
