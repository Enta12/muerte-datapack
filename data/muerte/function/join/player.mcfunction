# @s = joueur a inscrire

execute if entity @s[tag=muerte.participant] run tellraw @s [{"text":"[Muerte] ","color":"yellow"},{"text":"Tu es deja inscrit a la partie.","color":"yellow"}]
execute if entity @s[tag=muerte.participant] run return fail

tag @s add muerte.participant
scoreboard players add $count muerte.participants 1
function muerte:death/assign_id
scoreboard players operation @s muerte.meta = $epoch muerte.meta
function muerte:join/color

# Confirmation perso + annonce aux participants (nom = couleur locator bar via team)
tellraw @s [{"text":"[Muerte] ","color":"yellow"},{"text":"Tu es inscrit a la partie.","color":"yellow"}]
tellraw @a[tag=muerte.participant] [{"text":"[Muerte] ","color":"yellow"},{"selector":"@s"},{"text":" s'est inscrit.","color":"yellow"}]
