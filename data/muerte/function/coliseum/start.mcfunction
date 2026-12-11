# Les deux duellistes sont connus : teleportation, phase de loot de 30 s (PvP bloque), puis combat
scoreboard players set $phase muerte.coli 1
scoreboard players set $t muerte.coli 600

tag @a[tag=muerte.duelist,limit=1] add muerte._a
execute as @a[tag=muerte._a] run function muerte:coliseum/arrive
execute as @a[tag=muerte._a] run function muerte:coliseum/tp with storage muerte:coliseum a
execute as @a[tag=muerte.duelist,tag=!muerte._a] run function muerte:coliseum/arrive
execute as @a[tag=muerte.duelist,tag=!muerte._a] run function muerte:coliseum/tp with storage muerte:coliseum b
tag @a remove muerte._a

tellraw @a[tag=muerte.participant] [{"text":"[Colisee] ","color":"red","bold":true},{"selector":"@a[tag=muerte.duelist]","color":"white"},{"text":" s'affrontent au Colisee !","color":"gold"}]
execute as @a[tag=muerte.participant] at @s run playsound minecraft:block.bell.use master @s ~ ~ ~ 0.8 0.6
