# @s = esprit/revenant (tag pact_tp) : a son respawn, tp en Cellule et tete de wither
execute if data entity @s {Health:0.0f} run return 0
execute unless data entity @s {DeathTime:0s} run return 0
tag @s remove muerte.pact_tp
execute store result storage muerte:temp n int 1 run scoreboard players get @s muerte.cell
function muerte:pact/late_tp with storage muerte:temp
execute if entity @s[tag=muerte.spirit] run item replace entity @s armor.head with minecraft:wither_skeleton_skull
effect clear @s
effect give @s minecraft:instant_health 1 10 true
effect give @s minecraft:saturation 1 10 true
execute at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.8 0.4 0.06 60
execute at @s run particle minecraft:soul ~ ~1 ~ 0.6 1 0.6 0.05 40
