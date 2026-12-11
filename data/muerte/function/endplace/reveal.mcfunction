# T-10 min : le Lieu de la Fin est annonce a tous, colonne de lumiere visible
execute unless data storage muerte:match endplace run return 0
scoreboard players set $revealed muerte.state 1
kill @e[type=marker,tag=muerte.endmark]
function muerte:endplace/summon with storage muerte:match endplace

execute store result score #ex muerte.time run data get storage muerte:match endplace.x
execute store result score #ey muerte.time run data get storage muerte:match endplace.y
execute store result score #ez muerte.time run data get storage muerte:match endplace.z
title @a[tag=muerte.participant] times 10 70 20
title @a[tag=muerte.participant] title {"text":"Le Lieu de la Fin","color":"light_purple","bold":true}
title @a[tag=muerte.participant] subtitle {"text":"est revele : 10 minutes restantes","color":"gray"}
tellraw @a[tag=muerte.participant] [{"text":"[Muerte] ","color":"yellow"},{"text":"Lieu de la Fin : ","color":"light_purple","bold":true},{"score":{"name":"#ex","objective":"muerte.time"},"color":"white"},{"text":" "},{"score":{"name":"#ey","objective":"muerte.time"},"color":"white"},{"text":" "},{"score":{"name":"#ez","objective":"muerte.time"},"color":"white"},{"text":" (","color":"gray"},{"nbt":"endplace.dim","storage":"muerte:match","color":"gray"},{"text":"). Une colonne de lumiere le signale.","color":"gray"}]
execute as @a[tag=muerte.participant] at @s run playsound minecraft:block.end_portal.spawn master @s ~ ~ ~ 0.7 1.2
