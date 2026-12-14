# @s = proprietaire. Son avatar est tag muerte._mine. Envoi au Lieu de la Fin (marqueur revele a T-10 min).
execute if entity @e[type=minecraft:zombie,tag=muerte._mine,tag=muerte.avatar_out] run title @s actionbar {"text":"Ton Avatar est deja parti.","color":"yellow"}
execute if entity @e[type=minecraft:zombie,tag=muerte._mine,tag=muerte.avatar_out] run return 0
execute unless score $match muerte.state matches 2 run title @s actionbar {"text":"Attends le debut de la partie.","color":"red"}
execute unless score $match muerte.state matches 2 run return 0
execute unless entity @e[type=minecraft:marker,tag=muerte.endmark] run title @s actionbar {"text":"Le Lieu de la Fin n'est pas encore revele (T-10 min).","color":"red"}
execute unless entity @e[type=minecraft:marker,tag=muerte.endmark] run return 0
execute as @e[type=minecraft:zombie,tag=muerte._mine,limit=1] at @s run function muerte:avatar/deploy
title @s actionbar {"text":"Ton Avatar part au Lieu de la Fin.","color":"light_purple"}
