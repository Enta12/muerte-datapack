# @s = avatar (at @s) : il se teleporte au Lieu de la Fin, comme un enderman, et devient un zombie normal
particle minecraft:portal ~ ~1 ~ 0.4 0.8 0.4 0.5 60
playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 1 1
tag @s add muerte.avatar_out
data modify entity @s NoAI set value 0b
data modify entity @s Invulnerable set value 0b
tp @s @e[type=minecraft:marker,tag=muerte.endmark,limit=1]
particle minecraft:portal ~ ~1 ~ 0.4 0.8 0.4 0.5 60
execute at @s run playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 1 1
