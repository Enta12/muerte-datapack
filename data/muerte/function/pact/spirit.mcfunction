# @s = mort qui choisit de revenir. Verifie le Pacte (encore au sol, Cellule toujours vendue), puis retour.

execute store result storage muerte:temp n int 1 run scoreboard players get @s muerte.pact_cell
function muerte:pact/take_item with storage muerte:temp
execute unless score #k muerte.cell matches 1.. run tellraw @s {"text":"[Pacte] Le Pacte a disparu (ramasse par quelqu'un ou perdu).","color":"red"}
execute unless score #k muerte.cell matches 1.. run tag @s remove muerte.pact_offer
execute unless score #k muerte.cell matches 1.. run return fail

tag @s remove muerte.pact_offer
tag @s add muerte._me
function muerte:pact/release_cell with storage muerte:temp

# Cible : celui qui a tue ce joueur, s'il est encore vivant
tag @s add muerte._s
execute as @a[tag=muerte.alive,tag=!muerte._s] if score @s muerte.id = @a[tag=muerte._s,limit=1] muerte.killer run tag @s add muerte._ktarget
execute if score @s muerte.killer matches 1.. if entity @a[tag=muerte._ktarget] run tag @s add muerte.spirit
tag @a remove muerte._ktarget
tag @s remove muerte._s

execute if entity @s[tag=muerte.spirit] run tag @s add muerte.revenant
execute if entity @s[tag=muerte.spirit] run function muerte:ach/try {id:"resurrect"}
tag @s remove muerte.dead
tag @s add muerte.alive
scoreboard players operation @s muerte.target = @s muerte.killer
spectate
effect clear @s
effect give @s minecraft:instant_health 1 10 true
effect give @s minecraft:saturation 1 10 true
execute if entity @s[tag=muerte.spirit] run gamemode adventure @s
execute unless entity @s[tag=muerte.spirit] run gamemode survival @s
execute unless entity @s[tag=muerte.spirit] run tag @s add muerte.hub
execute if entity @s[tag=muerte.spirit] run item replace entity @s armor.head with minecraft:wither_skeleton_skull

function muerte:cell/to_spawn with storage muerte:temp
function muerte:death/count_alive

# Annonce : tenebres + son pour tous les autres participants
execute as @a[tag=muerte.participant] unless entity @s[tag=muerte._me] run effect give @s minecraft:darkness 6 0 true
execute as @a[tag=muerte.participant] at @s run playsound minecraft:entity.wither.ambient master @s ~ ~ ~ 1 0.5
execute at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.8 0.4 0.06 60
execute at @s run particle minecraft:soul ~ ~1 ~ 0.6 1 0.6 0.05 40
title @s title {"text":"Esprit","color":"dark_purple","bold":true}
execute if entity @s[tag=muerte.spirit] run title @s subtitle {"text":"Venge-toi de celui qui t'a tue","color":"gray"}
execute unless entity @s[tag=muerte.spirit] run title @s subtitle {"text":"Ton tueur n'est plus : tu reviens en joueur normal","color":"gray"}
tag @s remove muerte._me
tellraw @a[tag=muerte.participant] [{"text":"[Muerte] ","color":"yellow"},{"text":"Un esprit est revenu d'entre les morts…","color":"dark_purple","italic":true}]
