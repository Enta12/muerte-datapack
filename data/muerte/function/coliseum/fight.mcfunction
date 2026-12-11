# Fin du loot : PvP ouvert
scoreboard players set $phase muerte.coli 2
scoreboard players set $t muerte.coli 3600
effect clear @a[tag=muerte.duelist] minecraft:resistance
title @a[tag=muerte.duelist] times 5 30 10
title @a[tag=muerte.duelist] title {"text":"COMBAT !","color":"red","bold":true}
title @a[tag=muerte.duelist] subtitle {"text":"Le dernier debout revient en jeu","color":"gray"}
execute as @a[tag=muerte.duelist] at @s run playsound minecraft:entity.ender_dragon.growl master @s ~ ~ ~ 1 1
