# @s = candidat vivant suivable — met à jour #pick = plus petit id

execute if score #found muerte.id matches 0 run scoreboard players operation #pick muerte.id = @s muerte.id
execute if score #found muerte.id matches 1 if score @s muerte.id < #pick muerte.id run scoreboard players operation #pick muerte.id = @s muerte.id
scoreboard players set #found muerte.id 1
