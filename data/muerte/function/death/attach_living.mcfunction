# @s = spectateur, tag muerte._tgt = vivant à suivre

# Quitte le limbo (ancre + cécité) s'il y était
scoreboard players operation #id muerte.id = @s muerte.id
execute as @e[type=marker,tag=muerte.lock] if score @s muerte.id = #id muerte.id run kill @s
effect clear @s minecraft:blindness

gamemode spectator @s
tp @s @a[tag=muerte._tgt,limit=1]
execute as @s run spectate @a[tag=muerte._tgt,limit=1]
