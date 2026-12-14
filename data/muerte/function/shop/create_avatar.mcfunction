# Cree le comptoir des Avatars : un bibliothecaire (biome neige) immobile et invulnerable, 1,5 bloc devant le joueur.
# Prix : score #aprice muerte.cell (defaut 3 pieces netherite) — /scoreboard players set #aprice muerte.cell N
execute unless entity @s[type=player] run return fail
tag @s add muerte._maker
execute positioned ^ ^ ^1.5 run summon minecraft:interaction ~ ~ ~ {Tags:["muerte.shop_avatar"],width:1.2f,height:2.2f,response:true}
execute positioned ^ ^ ^1.5 run summon minecraft:villager ~ ~ ~ {Tags:["muerte.shop_avatar_villager"],NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Silent:1b,VillagerData:{type:"minecraft:snow",profession:"minecraft:librarian",level:5},Offers:{Recipes:[]}}
execute positioned ^ ^ ^1.5 as @e[type=minecraft:villager,tag=muerte.shop_avatar_villager,distance=..0.5] anchored eyes run rotate @s facing entity @a[tag=muerte._maker,limit=1] eyes
tag @s remove muerte._maker
tellraw @s {"text":"[Muerte] Comptoir des Avatars cree : le bibliothecaire transforme le zombie le plus proche (clic droit).","color":"green"}
