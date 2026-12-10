# @s = participant avec endtp >= 1 (clic sur le bouton du chat)

scoreboard players set @s endtp 0

execute unless score $match muerte.state matches 2 run tellraw @s {"text":"[Muerte] Aucune partie en cours.","color":"red"}
execute unless score $match muerte.state matches 2 run return fail

execute unless entity @s[tag=muerte.alive] run tellraw @s {"text":"[Muerte] Seul le dernier survivant peut se teleporter.","color":"red"}
execute unless entity @s[tag=muerte.alive] run return fail

function muerte:death/count_alive
execute unless score $alive muerte.participants matches 1 run tellraw @s {"text":"[Muerte] Il reste d'autres participants en vie.","color":"red"}
execute unless score $alive muerte.participants matches 1 run return fail

execute unless data storage muerte:endpoint dim run tellraw @s {"text":"[Muerte] Aucun point de fin n'est defini.","color":"red"}
execute unless data storage muerte:endpoint dim run return fail

# Départ : particules + son à l'ancienne position (comme un enderman)
execute at @s run particle minecraft:portal ~ ~1 ~ 0.3 0.6 0.3 0.8 80
execute at @s run playsound minecraft:entity.enderman.teleport master @a ~ ~ ~ 1 1

function muerte:endpoint/tp with storage muerte:endpoint

# Arrivée : particules + son à la nouvelle position
execute at @s run particle minecraft:portal ~ ~1 ~ 0.3 0.6 0.3 0.8 80
execute at @s run playsound minecraft:entity.enderman.teleport master @a ~ ~ ~ 1 1
