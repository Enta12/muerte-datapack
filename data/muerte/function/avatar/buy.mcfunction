# @s = joueur qui clique le comptoir des Avatars (at le comptoir), avant la partie.
# 1er clic : achat de SON avatar (un seul par joueur, conserve entre les parties), pose pres du comptoir,
# immobile ; il ramasse l'equipement jete. Clic suivant : il est envoye a un Lieu de la Fin tire au hasard.
execute unless entity @s[type=player] run return fail
execute if score $match muerte.state matches 1..3 run title @s actionbar {"text":"Les Avatars se gerent avant la partie.","color":"red"}
execute if score $match muerte.state matches 1..3 run return fail

# Identifiant d'avatar persistant du joueur (muerte.avatar, jamais remis a zero)
execute unless score @s muerte.avatar matches 1.. run scoreboard players add $nextav muerte.zskin 1
execute unless score @s muerte.avatar matches 1.. run scoreboard players operation @s muerte.avatar = $nextav muerte.zskin
scoreboard players operation #owner muerte.zskin = @s muerte.avatar
scoreboard players set #sent muerte.zskin 0
execute as @e[type=minecraft:zombie,tag=muerte.avatar] if score @s muerte.owner = #owner muerte.zskin run tag @s add muerte._mine
execute if entity @e[type=minecraft:zombie,tag=muerte._mine] run scoreboard players set #sent muerte.zskin 1
execute if score #sent muerte.zskin matches 1 run function muerte:avatar/send
tag @e[type=minecraft:zombie,tag=muerte._mine] remove muerte._mine
execute if score #sent muerte.zskin matches 1 run return 0

# Achat. Skin : la variante dont `player` est le nom de l'acheteur
data remove storage muerte:zskin av
data modify storage muerte:zskin rest set from storage muerte:config zombie_skins
execute if data storage muerte:zskin rest[0] run function muerte:avatar/find
execute unless data storage muerte:zskin av run title @s actionbar {"text":"Impossible : tu n'as pas de skin de zombie.","color":"red"}
execute unless data storage muerte:zskin av run playsound minecraft:entity.villager.no master @s ~ ~ ~ 1 1
execute unless data storage muerte:zskin av run return fail

execute store result score #have muerte.cell run clear @s minecraft:netherite_ingot[minecraft:custom_data~{coins:1b,type:"netherite"}] 0
execute if score #have muerte.cell < #aprice muerte.cell run tellraw @s [{"text":"[Avatar] Il faut ","color":"red"},{"score":{"name":"#aprice","objective":"muerte.cell"},"color":"white"},{"text":" piece(s) netherite.","color":"red"}]
execute if score #have muerte.cell < #aprice muerte.cell run playsound minecraft:entity.villager.no master @s ~ ~ ~ 1 1
execute if score #have muerte.cell < #aprice muerte.cell run return fail
execute store result storage muerte:temp sale.price int 1 run scoreboard players get #aprice muerte.cell
function muerte:shop/pay with storage muerte:temp sale

execute at @s run function muerte:avatar/create with storage muerte:zskin av
title @s actionbar {"text":"Ton Avatar est la. Jette-lui de l'equipement, reparle au pretre pour l'envoyer sur l'ile.","color":"light_purple"}
