scoreboard players set $phase muerte.coli 3
tellraw @a[tag=muerte.participant] {"text":"[Colisee] Temps ecoule : les deux duellistes restent morts.","color":"gray"}
execute as @a[tag=muerte.duelist] at @s run particle minecraft:soul ~ ~1 ~ 0.4 0.8 0.4 0.05 30
