# Duel en cours (phase 1 = loot, 2 = combat, 3 = termine)

execute unless score $phase muerte.coli matches 1..2 run return 0

# Deconnexion : le duelliste restant gagne
execute store result score #d muerte.coli if entity @a[tag=muerte.duelist]
execute if score #d muerte.coli matches 1 as @a[tag=muerte.duelist,limit=1] run function muerte:coliseum/win
execute unless score $phase muerte.coli matches 1..2 run return 0

# Mort d'un duelliste
execute as @a[tag=muerte.duelist,scores={muerte.deaths=1..}] run function muerte:coliseum/died
execute unless score $phase muerte.coli matches 1..2 run return 0

# Duelliste pas encore respawn : on le teleporte des qu'il revit, le decompte attend
execute as @a[tag=muerte.coli_wait,nbt={DeathTime:0s}] run function muerte:coliseum/late_arrive
execute if entity @a[tag=muerte.coli_wait] run scoreboard players set $t muerte.coli 600
execute if entity @a[tag=muerte.coli_wait] run return 0

scoreboard players remove $t muerte.coli 1

# Phase loot : compte a rebours dans l'actionbar
execute if score $phase muerte.coli matches 1 run scoreboard players operation #s muerte.coli = $t muerte.coli
execute if score $phase muerte.coli matches 1 run scoreboard players add #s muerte.coli 19
execute if score $phase muerte.coli matches 1 run scoreboard players operation #s muerte.coli /= #20 muerte.coli
execute if score $phase muerte.coli matches 1 run title @a[tag=muerte.duelist] actionbar [{"text":"Combat dans ","color":"gray"},{"score":{"name":"#s","objective":"muerte.coli"},"color":"gold","bold":true},{"text":" s","color":"gray"}]
execute if score $phase muerte.coli matches 1 if score $t muerte.coli matches 0 run function muerte:coliseum/fight

# Phase combat : delai de 3 min, les deux perdent
execute if score $phase muerte.coli matches 2 if score $t muerte.coli matches ..0 run function muerte:coliseum/timeout
