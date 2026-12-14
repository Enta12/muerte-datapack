# @s = proprietaire. Son avatar est tag muerte._mine. Envoi a un Lieu de la Fin tire au hasard
# parmi ceux enregistres (muerte:endplaces). L'avatar y reste, y compris pour les parties suivantes.
execute if entity @e[type=minecraft:zombie,tag=muerte._mine,tag=muerte.avatar_out] run title @s actionbar {"text":"Ton Avatar est deja parti.","color":"yellow"}
execute if entity @e[type=minecraft:zombie,tag=muerte._mine,tag=muerte.avatar_out] run return 0
execute if entity @e[type=minecraft:zombie,tag=muerte._mine,tag=muerte.av_anim] run title @s actionbar {"text":"Ton Avatar est en train de se transformer...","color":"yellow"}
execute if entity @e[type=minecraft:zombie,tag=muerte._mine,tag=muerte.av_anim] run return 0
execute store result score #n muerte.zskin run data get storage muerte:endplaces list
execute unless score #n muerte.zskin matches 1.. run title @s actionbar {"text":"Aucun Lieu de la Fin enregistre.","color":"red"}
execute unless score #n muerte.zskin matches 1.. run return 0
execute store result score #i muerte.zskin run random value 0..1000000
scoreboard players operation #i muerte.zskin %= #n muerte.zskin
execute store result storage muerte:zskin arg.i int 1 run scoreboard players get #i muerte.zskin
execute as @e[type=minecraft:zombie,tag=muerte._mine,limit=1] at @s run function muerte:avatar/deploy
title @s actionbar {"text":"Ton Avatar part sur l'ile.","color":"light_purple"}
