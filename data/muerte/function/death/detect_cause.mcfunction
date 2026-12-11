# @s = morte cette tick — estime la cause sans advancement (evite les erreurs de registry)
# 1 chute / 2 lave / 3 feu / 4 piege / 5 noyade / 6 brume / 7 explosion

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

# Explosion : TNT amorce a moins de 10 blocs dans les 4 derniers ticks
execute if score @s muerte.cause matches 4 if score @s muerte.tnt_t matches 1.. run scoreboard players set @s muerte.cause 7

# Morts ridicules (succes secrets) — heuristiques, la cause reste inchangee
scoreboard players set @s muerte.odd 0
execute at @s if block ~ ~ ~ minecraft:cactus run scoreboard players set @s muerte.odd 1
execute at @s if block ~1 ~ ~ minecraft:cactus run scoreboard players set @s muerte.odd 1
execute at @s if block ~-1 ~ ~ minecraft:cactus run scoreboard players set @s muerte.odd 1
execute at @s if block ~ ~ ~1 minecraft:cactus run scoreboard players set @s muerte.odd 1
execute at @s if block ~ ~ ~-1 minecraft:cactus run scoreboard players set @s muerte.odd 1
execute at @s if block ~ ~ ~ minecraft:sweet_berry_bush run scoreboard players set @s muerte.odd 2
execute at @s if block ~ ~-0.3 ~ minecraft:magma_block run scoreboard players set @s muerte.odd 3
execute at @s if block ~ ~-0.3 ~ #minecraft:campfires run scoreboard players set @s muerte.odd 4
execute at @s if block ~ ~ ~ #minecraft:campfires run scoreboard players set @s muerte.odd 4
execute store result score #fz muerte.time run data get entity @s TicksFrozen 1
execute if score #fz muerte.time matches 140.. run scoreboard players set @s muerte.odd 5
execute at @s if entity @e[type=minecraft:lightning_bolt,distance=..10] run scoreboard players set @s muerte.odd 6
execute store result score #py muerte.time run data get entity @s Pos[1] 1
execute if score #py muerte.time matches ..-62 run scoreboard players set @s muerte.odd 7
execute if score @s muerte.cause matches 4 at @s positioned ~ ~1.5 ~ unless block ~ ~ ~ #minecraft:replaceable run scoreboard players set @s muerte.odd 8
execute store result score #fd muerte.time run data get entity @s foodLevel 1
execute if score @s muerte.cause matches 4 if score #fd muerte.time matches 0 run scoreboard players set @s muerte.odd 9
