# Recompense d'un succes de palier 1 : 1 piece(s) netherite
# En partie : mises en attente, versees apres la fin. Hors partie : versees dans les 5 s (tick).
scoreboard players add @s muerte.ach_coins 1
tellraw @s [{"text":"[Succes] ","color":"gold","bold":true},{"text":"+1 piece(s) netherite","color":"gray"},{"text":" (versee(s) des que possible)","color":"dark_gray"}]
execute at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.7 0.4 0.3 30
