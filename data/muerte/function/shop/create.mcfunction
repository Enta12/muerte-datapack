# Cree le comptoir de la Boutique des Esprits : un pretre du desert (villageois clerc, biome desert)
# immobile et invulnerable, 1,5 bloc devant le joueur et tourne vers lui, avec une zone d'interaction.
# Prix : score #price muerte.cell (defaut 3 pieces netherite) — /scoreboard players set #price muerte.cell N
execute unless entity @s[type=player] run return fail
tag @s add muerte._maker
execute positioned ^ ^ ^1.5 run summon minecraft:interaction ~ ~ ~ {Tags:["muerte.shop"],width:1.4f,height:2.2f,response:true}
execute positioned ^ ^ ^1.5 run summon minecraft:villager ~ ~ ~ {Tags:["muerte.shop_villager"],NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Silent:1b,VillagerData:{type:"minecraft:desert",profession:"minecraft:cleric",level:5},Offers:{Recipes:[]}}
# Regard droit sur les yeux du joueur (yeux a yeux : tete a plat, pas vers le ciel)
execute positioned ^ ^ ^1.5 as @e[type=minecraft:villager,tag=muerte.shop_villager,distance=..0.5] anchored eyes run rotate @s facing entity @a[tag=muerte._maker,limit=1] eyes
tag @s remove muerte._maker
tellraw @s {"text":"[Muerte] Comptoir cree : le pretre vend le Pacte (clic droit).","color":"green"}
