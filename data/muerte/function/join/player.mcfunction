# @s = joueur a inscrire
# Couleur locator : PAS ici — element externe entre join et start, reprise au start

execute if entity @s[tag=muerte.participant] run tellraw @s [{"text":"[Muerte] ","color":"yellow"},{"text":"Tu es deja inscrit a la partie.","color":"yellow"}]
execute if entity @s[tag=muerte.participant] run return fail

tag @s add muerte.participant
scoreboard players add $count muerte.participants 1
function muerte:death/assign_id
scoreboard players operation @s muerte.meta = $epoch muerte.meta

tellraw @s [{"text":"[Muerte] ","color":"yellow"},{"text":"Tu es inscrit a la partie.","color":"yellow"}]
tag @s add muerte._joiner
tellraw @a[tag=muerte.participant,tag=!muerte._joiner] [{"text":"[Muerte] ","color":"yellow"},{"selector":"@s"},{"text":" s'est inscrit.","color":"yellow"}]
tag @s remove muerte._joiner
