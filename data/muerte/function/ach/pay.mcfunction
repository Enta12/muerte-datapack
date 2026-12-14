# @s = player with muerte.ach_coins >= 1. Pays the pending netherite coins.
# Coins always carry the portrait of a previous winner (random draw in coins:winners, as for
# the end-of-game winner coins), never the player's own name unless they have won themselves.
# No winner registered yet: keep the coins pending, silently, and retry later.
execute unless data storage coins:winners list[0] run return fail

execute store result storage muerte:temp count int 1 run scoreboard players get @s muerte.ach_coins
function coins:draw with storage muerte:temp
tellraw @s [{"text":"[Succes] ","color":"gold","bold":true},{"text":"+","color":"gray"},{"score":{"name":"@s","objective":"muerte.ach_coins"},"color":"white"},{"text":" piece(s) netherite versee(s).","color":"gray"}]
execute at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1 1.2
scoreboard players set @s muerte.ach_coins 0
