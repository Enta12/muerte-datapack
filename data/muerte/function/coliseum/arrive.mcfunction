# @s = duelliste — sort du suivi spectateur, mode aventure, soigne, protege 30 s
spectate
effect clear @s
gamemode adventure @s
effect give @s minecraft:instant_health 1 10 true
effect give @s minecraft:saturation 1 10 true
effect give @s minecraft:resistance 30 4 true
scoreboard players set @s muerte.pk 0
title @s times 10 60 10
title @s title {"text":"Colisee","color":"red","bold":true}
title @s subtitle {"text":"30 s pour t'equiper, puis combat","color":"gray"}
