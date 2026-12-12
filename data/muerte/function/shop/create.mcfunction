# Cree le comptoir de la Boutique des Esprits a la position du joueur : un pretre du desert
# (villageois clerc, biome desert) immobile et invulnerable, avec une zone d'interaction pour le clic.
# Prix : score #price muerte.cell (defaut 3 pieces netherite) — /scoreboard players set #price muerte.cell N
execute unless entity @s[type=player] run return fail
tag @s add muerte._maker
summon minecraft:interaction ~ ~ ~ {Tags:["muerte.shop"],width:1.2f,height:2.2f,response:true}
summon minecraft:villager ~ ~ ~ {Tags:["muerte.shop_villager"],NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Silent:1b,VillagerData:{type:"minecraft:desert",profession:"minecraft:cleric",level:5},Offers:{Recipes:[]}}
# Face au createur, regard droit devant (copie du lacet, tete a plat) : "facing" l'aurait fait lever les yeux
execute as @e[type=minecraft:villager,tag=muerte.shop_villager,distance=..0.5] run rotate @s as @a[tag=muerte._maker,limit=1]
execute as @e[type=minecraft:villager,tag=muerte.shop_villager,distance=..0.5] run rotate @s ~180 0
tag @s remove muerte._maker
tellraw @s {"text":"[Muerte] Comptoir cree : le pretre vend le Pacte (clic droit).","color":"green"}
