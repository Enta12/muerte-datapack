# @s = duelliste dont muerte.deaths >= 1 (mort dans l'arene)
scoreboard players set @s muerte.deaths 0
tag @s add muerte._loser
# Les deux morts dans la meme tick : match nul, les deux redeviennent spectateurs
execute if entity @a[tag=muerte.duelist,tag=!muerte._loser,scores={muerte.deaths=1..}] run function muerte:coliseum/both_died
execute if score $phase muerte.coli matches 3 run return run tag @s remove muerte._loser
execute as @a[tag=muerte.duelist,tag=!muerte._loser,limit=1] run function muerte:coliseum/win
tag @s remove muerte._loser
