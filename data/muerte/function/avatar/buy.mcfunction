# @s = acheteur. Transforme le zombie le plus proche en Avatar, avec le skin du joueur.
execute unless score $match muerte.state matches 2 run title @s actionbar {"text":"Les Avatars ne s'achetent qu'en partie.","color":"red"}
execute unless score $match muerte.state matches 2 run return fail
execute unless entity @s[tag=muerte.alive] run title @s actionbar {"text":"Il faut etre en vie pour acheter un Avatar.","color":"red"}
execute unless entity @s[tag=muerte.alive] run return fail

# Skin : la variante dont `player` est le nom de l'acheteur
data remove storage muerte:zskin av
data modify storage muerte:zskin rest set from storage muerte:config zombie_skins
execute if data storage muerte:zskin rest[0] run function muerte:avatar/find
execute unless data storage muerte:zskin av run title @s actionbar {"text":"Impossible : tu n'as pas de skin de zombie.","color":"red"}
execute unless data storage muerte:zskin av run playsound minecraft:entity.villager.no master @s ~ ~ ~ 1 1
execute unless data storage muerte:zskin av run return fail

# Zombie le plus proche (pas deja un Avatar)
execute at @s unless entity @e[type=minecraft:zombie,distance=..8,tag=!muerte.avatar] run title @s actionbar {"text":"Impossible : aucun zombie a proximite.","color":"red"}
execute at @s unless entity @e[type=minecraft:zombie,distance=..8,tag=!muerte.avatar] run playsound minecraft:entity.villager.no master @s ~ ~ ~ 1 1
execute at @s unless entity @e[type=minecraft:zombie,distance=..8,tag=!muerte.avatar] run return fail

# Paiement (pieces netherite)
execute store result score #have muerte.cell run clear @s minecraft:netherite_ingot[minecraft:custom_data~{coins:1b,type:"netherite"}] 0
execute if score #have muerte.cell < #aprice muerte.cell run tellraw @s [{"text":"[Avatar] Il faut ","color":"red"},{"score":{"name":"#aprice","objective":"muerte.cell"},"color":"white"},{"text":" piece(s) netherite.","color":"red"}]
execute if score #have muerte.cell < #aprice muerte.cell run playsound minecraft:entity.villager.no master @s ~ ~ ~ 1 1
execute if score #have muerte.cell < #aprice muerte.cell run return fail
execute store result storage muerte:temp sale.price int 1 run scoreboard players get #aprice muerte.cell
function muerte:shop/pay with storage muerte:temp sale

scoreboard players operation #owner muerte.zskin = @s muerte.id
execute at @s as @e[type=minecraft:zombie,distance=..8,tag=!muerte.avatar,limit=1,sort=nearest] at @s run function muerte:avatar/convert with storage muerte:zskin av
title @s actionbar {"text":"Avatar cree. Ses kills sont les tiens.","color":"light_purple"}
