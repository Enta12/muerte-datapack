# @s = participant avec ≥ 1 kill — même schéma que coins:draw/mint
# Pièces = kills + primes (muerte.bonus : kills de vainqueurs en série)

scoreboard players operation #c muerte.kills = @s muerte.kills
execute if score @s muerte.bonus matches 1.. run scoreboard players operation #c muerte.kills += @s muerte.bonus
data modify storage coins:temp portrait set from storage muerte:reward portrait
data modify storage coins:temp type set value "netherite"
execute store result storage coins:temp count int 1 run scoreboard players get #c muerte.kills
function coins:give with storage coins:temp
