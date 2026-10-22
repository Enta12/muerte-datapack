# Fin du décompte : les coups comptent désormais

title @a[tag=muerte.participant] title {"text":"C'est parti !","color":"gold","bold":true}
title @a[tag=muerte.participant] subtitle {"text":""}
execute as @a[tag=muerte.participant] at @s run playsound minecraft:entity.ender_dragon.growl master @s ~ ~ ~ 0.5 1

# Vivants au kick-off
tag @a[tag=muerte.participant] add muerte.alive
function muerte:death/count_alive

# État : en cours
scoreboard players set $match muerte.state 2
