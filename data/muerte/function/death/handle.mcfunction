# @s = participant mort cette tick (tag muerte.died_now)

tag @s remove muerte.died_now
tag @s remove muerte.alive
tag @s add muerte.dead
scoreboard players set @s muerte.deaths 0
gamemode spectator @s

# Tous les participants (y compris le mort) entendent le tonnerre
execute as @a[tag=muerte.participant] at @s run playsound minecraft:entity.lightning_bolt.thunder master @s ~ ~ ~ 1 1

# Mort indirecte : annonce + fenetre de reclaim (les kills directs ont deja muerte.kill_taken)
execute unless entity @s[tag=muerte.kill_taken] run function muerte:death/indirect

function muerte:death/count_alive
function muerte:death/pick_target
function muerte:death/attach

# Un seul vivant : on lui propose de se téléporter au point de fin
execute if score $alive muerte.participants matches 1 as @a[tag=muerte.alive,limit=1] run function muerte:endpoint/offer
