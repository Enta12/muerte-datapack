# Timer a zero : le Lieu de la Fin s'ouvre, le premier vivant qui y entre gagne
scoreboard players set $endopen muerte.state 1
execute as @a[tag=muerte.alive,tag=!muerte.spirit] run function muerte:ach/try {id:"marathon"}
execute unless data storage muerte:match endplace run tellraw @a[tag=muerte.participant] {"text":"[Muerte] Temps ecoule, mais aucun Lieu de la Fin n'est enregistre : la partie continue jusqu'au dernier survivant.","color":"yellow"}
execute unless data storage muerte:match endplace run return 0
execute unless score $revealed muerte.state matches 1 run function muerte:endplace/reveal
title @a[tag=muerte.participant] times 10 70 20
title @a[tag=muerte.participant] title {"text":"Temps ecoule !","color":"red","bold":true}
title @a[tag=muerte.participant] subtitle {"text":"Premier au Lieu de la Fin !","color":"light_purple"}
tellraw @a[tag=muerte.participant] [{"text":"[Muerte] Lieu de la Fin / End place : ","color":"light_purple"},{"nbt":"endplace.name_fr","storage":"muerte:match","color":"white"},{"text":" / ","color":"gray"},{"nbt":"endplace.name_en","storage":"muerte:match","color":"white"}]
execute as @a[tag=muerte.participant] at @s run playsound minecraft:entity.ender_dragon.growl master @s ~ ~ ~ 0.8 0.8
