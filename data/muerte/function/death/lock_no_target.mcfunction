# @s = spectateur sans vivant suivable — point fixe, écran noir, pas de déplacement

scoreboard players operation #id muerte.id = @s muerte.id
scoreboard players set #has muerte.id 0
execute as @e[type=marker,tag=muerte.lock] if score @s muerte.id = #id muerte.id run scoreboard players set #has muerte.id 1

# Ancre créée à l'endroit où il perd la dernière cible
execute if score #has muerte.id matches 0 at @s run summon marker ~ ~ ~ {Tags:["muerte.lock","muerte.lock_new"]}
execute as @e[type=marker,tag=muerte.lock_new,limit=1] run scoreboard players operation @s muerte.id = #id muerte.id
tag @e[type=marker,tag=muerte.lock_new] remove muerte.lock_new

tag @e[type=marker,tag=muerte._lock] remove muerte._lock
execute as @e[type=marker,tag=muerte.lock] if score @s muerte.id = #id muerte.id run tag @s add muerte._lock

gamemode spectator @s
execute if entity @e[type=marker,tag=muerte._lock,limit=1] run tp @s @e[type=marker,tag=muerte._lock,limit=1]
execute if entity @e[type=marker,tag=muerte._lock,limit=1] as @s run spectate @e[type=marker,tag=muerte._lock,limit=1]

# Rafraîchi chaque tick → noir permanent, sans particules
effect give @s minecraft:blindness 2 0 true

tag @e[type=marker,tag=muerte._lock] remove muerte._lock
