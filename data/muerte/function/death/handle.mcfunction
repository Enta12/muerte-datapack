# @s = participant mort cette tick (tag muerte.died_now)

# Proprietaire de loup proche (succes « Meute »), avant de retirer died_now
function muerte:ach/wolf_mark

tag @s remove muerte.died_now
tag @s remove muerte.brume_death
tag @s remove muerte.alive
tag @s add muerte.dead
scoreboard players set @s muerte.deaths 0
# Compteur de morts sur l'ile (poids des zombies a skin), hors mode test
execute unless score $dry muerte.state matches 1 run scoreboard players add @s muerte.zdeaths 1
gamemode spectator @s

# Esprit qui meurt a nouveau : tete detruite
execute if entity @s[tag=muerte.spirit] run function muerte:pact/spirit_died

# Morts ridicules et « Piege maison » (cause piege/explosion sans aucun autre vivant a 40 blocs)
execute if score @s muerte.odd matches 1.. run function muerte:ach/odd
execute if score @s muerte.cause matches 4 at @s unless entity @a[tag=muerte.alive,distance=..40] run function muerte:ach/try {id:"own_trap"}
execute if score @s muerte.cause matches 7 at @s unless entity @a[tag=muerte.alive,distance=..40] run function muerte:ach/try {id:"own_trap"}

# Succes « Mort-nee » : mort dans les 3 premieres minutes (72000 - 3600 = 68400)
execute if score $time muerte.time matches 68400.. run function muerte:ach/try {id:"mortnee"}

# Tous les participants (y compris le mort) entendent le tonnerre
execute as @a[tag=muerte.participant] at @s run playsound minecraft:entity.lightning_bolt.thunder master @s ~ ~ ~ 1 1

# Mort indirecte : annonce + fenetre de reclaim (les kills directs ont deja muerte.kill_taken)
execute unless entity @s[tag=muerte.kill_taken] run function muerte:death/indirect

function muerte:death/count_alive
function muerte:death/pick_target
function muerte:death/attach

# Un seul vivant : on lui propose de se téléporter au point de fin
execute if score $alive muerte.participants matches 1 as @a[tag=muerte.alive,tag=!muerte.spirit,limit=1] run function muerte:endpoint/offer

# Colisee : les deux premiers morts (>= 4 participants, un seul duel par partie)
execute if data storage muerte:coliseum {on:1b} if score $phase muerte.coli matches 0 if score $n muerte.coli matches ..1 if score $count muerte.participants matches 4.. run function muerte:coliseum/draft

# Pacte tenu en main : retour automatique en Esprit (pas pour un duelliste)
execute if entity @s[tag=muerte.pact,tag=!muerte.duelist] run function muerte:pact/on_death
tag @s remove muerte.pact
