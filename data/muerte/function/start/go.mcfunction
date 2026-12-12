# Fin du décompte : les coups comptent désormais

title @a[tag=muerte.participant] title {"text":"C'est parti !","color":"gold","bold":true}
title @a[tag=muerte.participant] subtitle {"text":""}
execute as @a[tag=muerte.participant] at @s run playsound minecraft:entity.ender_dragon.growl master @s ~ ~ ~ 0.5 1

# Lieu de la Fin tire au sort (secret jusqu'a T-10 min)
function muerte:endplace/pick

# Succes « Bienvenue sur l'ile »
execute as @a[tag=muerte.participant] run function muerte:ach/try {id:"join"}

# Primes sur la tete des vainqueurs en serie
function muerte:bounty/announce

# Vivants au kick-off
tag @a[tag=muerte.participant] add muerte.alive
function muerte:death/count_alive

# État : en cours
scoreboard players set $match muerte.state 2

# Pacte de Balca tenu en main : rappel de la duree restante du sceau
execute as @a[tag=muerte.participant] run function muerte:pact/status
