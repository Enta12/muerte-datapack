# Creates the Avatar shop counter: a plains cleric villager, still and invulnerable, 1.5 blocks in front of the player.
# Price: score #aprice muerte.cell (default 3 netherite coins) - /scoreboard players set #aprice muerte.cell N
execute unless entity @s[type=player] run return fail
tag @s add muerte._maker
execute positioned ^ ^ ^1.5 run summon minecraft:interaction ~ ~ ~ {Tags:["muerte.shop_avatar"],width:1.2f,height:2.2f,response:true}
execute positioned ^ ^ ^1.5 run summon minecraft:villager ~ ~ ~ {Tags:["muerte.shop_avatar_villager"],NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Silent:1b,VillagerData:{type:"minecraft:plains",profession:"minecraft:cleric",level:5},Offers:{Recipes:[]}}
execute positioned ^ ^ ^1.5 as @e[type=minecraft:villager,tag=muerte.shop_avatar_villager,distance=..0.5] anchored eyes run rotate @s facing entity @a[tag=muerte._maker,limit=1] eyes
team join muerte.shop_avatar @e[type=minecraft:villager,tag=muerte.shop_avatar_villager,distance=..4]
tag @s remove muerte._maker
tellraw @s {"text":"[Muerte] Comptoir des Avatars cree : le bibliothecaire transforme le zombie le plus proche (clic droit).","color":"green"}
