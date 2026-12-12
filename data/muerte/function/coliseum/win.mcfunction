# @s = duelliste vainqueur : revient en jeu (sort de l'arene par un portail du Nether)
scoreboard players set $phase muerte.coli 3
function muerte:ach/try {id:"gladiator"}
tag @s remove muerte.duelist
tag @s remove muerte.dead
tag @s add muerte.alive
tag @s add muerte.hub
gamemode survival @s
effect clear @s
effect give @s minecraft:instant_health 1 10 true
effect give @s minecraft:saturation 1 10 true

# Kill credite si le coup mortel vient du vainqueur
execute if score @s muerte.pk matches 1.. run scoreboard players add @s muerte.kills 1
scoreboard players set @s muerte.pk 0
scoreboard players set @s muerte.deaths 0

function muerte:death/count_alive
# Effet de remontee des morts : au depart (arene) puis a l'arrivee (point de retour)
execute at @s run function muerte:coliseum/return_fx
title @s title {"text":"Victoire !","color":"gold","bold":true}
execute if data storage muerte:coliseum ret.dim run function muerte:coliseum/tp with storage muerte:coliseum ret
execute if data storage muerte:coliseum ret.dim at @s run function muerte:coliseum/return_fx
execute unless data storage muerte:coliseum ret.dim run title @s subtitle {"text":"Rejoins l'ile par le portail","color":"gray"}
execute if data storage muerte:coliseum ret.dim run title @s subtitle {"text":"Retour sur l'ile","color":"gray"}
tellraw @a[tag=muerte.participant] [{"text":"[Colisee] ","color":"red","bold":true},{"selector":"@s","color":"white"},{"text":" gagne le duel et revient dans la partie !","color":"gold"}]
