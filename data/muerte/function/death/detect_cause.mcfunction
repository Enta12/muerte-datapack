# @s = morte cette tick — estime la cause sans advancement (evite les erreurs de registry)
# 1 chute / 2 lave / 3 feu / 4 piege / 5 noyade / 6 brume

# Brume : cause 6, deja posee par border/take
execute if entity @s[tag=muerte.brume_death] run return run scoreboard players set @s muerte.cause 6

scoreboard players set @s muerte.cause 4

execute store result score #fall muerte.time run data get entity @s FallDistance 1
execute if score #fall muerte.time matches 3.. run scoreboard players set @s muerte.cause 1

execute store result score #fire muerte.time run data get entity @s Fire 1
execute if score #fire muerte.time matches 1.. run scoreboard players set @s muerte.cause 3

execute at @s if block ~ ~ ~ minecraft:lava run scoreboard players set @s muerte.cause 2
execute at @s if block ~ ~-0.3 ~ minecraft:lava run scoreboard players set @s muerte.cause 2

# Noyade : dans l'eau et pas deja classe chute/lave/feu
execute if score @s muerte.cause matches 4 at @s if block ~ ~ ~ minecraft:water run scoreboard players set @s muerte.cause 5
execute if score @s muerte.cause matches 4 at @s if block ~ ~1 ~ minecraft:water run scoreboard players set @s muerte.cause 5
