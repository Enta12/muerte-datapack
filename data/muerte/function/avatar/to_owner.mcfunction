# @s = proprietaire (at @s), l'avatar est tag muerte._me
execute at @e[type=minecraft:zombie,tag=muerte._me,limit=1] run particle minecraft:portal ~ ~1 ~ 0.4 0.8 0.4 0.5 40
execute at @e[type=minecraft:zombie,tag=muerte._me,limit=1] run playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 1 1
tp @e[type=minecraft:zombie,tag=muerte._me,limit=1] ~ ~ ~
particle minecraft:portal ~ ~1 ~ 0.4 0.8 0.4 0.5 40
playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 1 1
