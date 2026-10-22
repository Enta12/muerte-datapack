# @s = participant mort cette tick (tag muerte.died_now)

tag @s remove muerte.died_now
tag @s remove muerte.alive
tag @s add muerte.dead
scoreboard players set @s muerte.deaths 0
gamemode spectator @s

# Tous les participants (y compris le mort) entendent le tonnerre
execute as @a[tag=muerte.participant] at @s run playsound minecraft:entity.lightning_bolt.thunder master @s ~ ~ ~ 1 1

# Mort environnementale : annuler un kill_taken eventuel (combat log)
execute if entity @s[tag=muerte.force_indirect] run tag @s remove muerte.kill_taken

# Mort indirecte : annonce + fenetre de reclaim (les kills directs ont muerte.kill_taken)
execute unless entity @s[tag=muerte.kill_taken] run function muerte:death/indirect

function muerte:death/count_alive
function muerte:death/pick_target
function muerte:death/attach
