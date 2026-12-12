# Les deux duellistes sont connus : teleportation, phase de loot de 30 s (PvP bloque), puis combat
# Un duelliste encore sur l'ecran de mort (DeathTime > 0) n'est teleporte qu'apres son respawn
# (coliseum/late_arrive, appele par le tick) ; le compte a rebours attend les deux.
scoreboard players set $phase muerte.coli 1
scoreboard players set $t muerte.coli 600

tag @a remove muerte.coli_a
tag @a[tag=muerte.duelist,limit=1] add muerte.coli_a
tag @a[tag=muerte.duelist] add muerte.coli_wait
execute as @a[tag=muerte.coli_wait,nbt={DeathTime:0s}] run function muerte:coliseum/late_arrive

tellraw @a[tag=muerte.participant] [{"text":"[Colisee] ","color":"red","bold":true},{"selector":"@a[tag=muerte.duelist]","color":"white"},{"text":" s'affrontent au Colisee !","color":"gold"}]
execute as @a[tag=muerte.participant] at @s run playsound minecraft:block.bell.use master @s ~ ~ ~ 0.8 0.6
