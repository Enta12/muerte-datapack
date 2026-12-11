# T-10 min : le Lieu de la Fin est annonce a tous (nom FR/EN, coordonnees, waypoint, colonne de lumiere)
execute unless data storage muerte:match endplace run return 0
scoreboard players set $revealed muerte.state 1
kill @e[tag=muerte.endmark]
execute store result storage muerte:match endplace.ix int 1 run data get storage muerte:match endplace.x
execute store result storage muerte:match endplace.iz int 1 run data get storage muerte:match endplace.z
function muerte:endplace/summon with storage muerte:match endplace

execute store result score #ex muerte.time run data get storage muerte:match endplace.x
execute store result score #ey muerte.time run data get storage muerte:match endplace.y
execute store result score #ez muerte.time run data get storage muerte:match endplace.z
title @a[tag=muerte.participant] times 10 70 20
title @a[tag=muerte.participant] title [{"text":"Lieu de la Fin : ","color":"light_purple","bold":true},{"nbt":"endplace.name_fr","storage":"muerte:match","color":"white","bold":true}]
title @a[tag=muerte.participant] subtitle [{"nbt":"endplace.name_en","storage":"muerte:match","color":"gray"},{"text":" — 10 min restantes / 10 min left","color":"gray"}]
tellraw @a[tag=muerte.participant] [{"text":"[Muerte] ","color":"yellow"},{"text":"Lieu de la Fin / End place : ","color":"light_purple","bold":true},{"nbt":"endplace.name_fr","storage":"muerte:match","color":"white"},{"text":" / ","color":"gray"},{"nbt":"endplace.name_en","storage":"muerte:match","color":"white"}]
tellraw @a[tag=muerte.participant] [{"text":"  ","color":"gray"},{"score":{"name":"#ex","objective":"muerte.time"},"color":"white"},{"text":" "},{"score":{"name":"#ey","objective":"muerte.time"},"color":"white"},{"text":" "},{"score":{"name":"#ez","objective":"muerte.time"},"color":"white"},{"text":" (","color":"gray"},{"nbt":"endplace.dim","storage":"muerte:match","color":"gray"},{"text":") — point violet dans la barre de localisation / purple dot on the locator bar. ","color":"gray"},{"text":"[Où est-ce ? / Where?]","color":"light_purple","bold":true,"underlined":true,"click_event":{"action":"run_command","command":"trigger where"},"hover_event":{"action":"show_text","value":"Distance et direction depuis ta position"}}]
execute as @a[tag=muerte.participant] at @s run playsound minecraft:block.end_portal.spawn master @s ~ ~ ~ 0.7 1.2
