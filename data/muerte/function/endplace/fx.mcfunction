# @s = marqueur du Lieu de la Fin, at @s — colonne de lumiere + cercle, visibles de loin
particle minecraft:end_rod ~ ~6 ~ 0.12 6 0.12 0 4 force
particle minecraft:witch ~ ~0.3 ~ 3.5 0.1 3.5 0 6 force
execute store result score #t muerte.coli run time query gametime
scoreboard players operation #t muerte.coli %= #40 muerte.coli
execute if score #t muerte.coli matches 0 run playsound minecraft:block.beacon.ambient master @a[distance=..24] ~ ~ ~ 0.6 1.5
