# @s = trop longtemps dans la brume : la Muerte le prend (mort indirecte reclamable, cause 6)
tag @s add muerte.brume_death
particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.8 0.4 0.08 40
playsound minecraft:entity.wither.death master @a[tag=muerte.participant] ~ ~ ~ 0.8 1.4
kill @s
