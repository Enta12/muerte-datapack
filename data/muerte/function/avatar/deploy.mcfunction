# @s = avatar (at @s) : il se teleporte a un Lieu de la Fin tire au hasard, comme un enderman,
# et devient un zombie normal (IA, vulnerable). muerte:zskin arg.i = index tire par avatar/send.
particle minecraft:portal ~ ~1 ~ 0.4 0.8 0.4 0.5 60
playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 1 1
tag @s add muerte.avatar_out
data modify entity @s NoAI set value 0b
data modify entity @s Invulnerable set value 0b
function muerte:avatar/tp with storage muerte:zskin arg
particle minecraft:portal ~ ~1 ~ 0.4 0.8 0.4 0.5 60
playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 1 1
