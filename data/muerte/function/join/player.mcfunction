# @s = joueur à inscrire

execute if entity @s[tag=muerte.participant] run tellraw @s {"text":"Tu es déjà inscrit à la partie.","color":"yellow"}
execute if entity @s[tag=muerte.participant] run return fail

tag @s add muerte.participant
scoreboard players add $count muerte.participants 1
function muerte:death/assign_id
scoreboard players operation @s muerte.meta = $epoch muerte.meta
tellraw @s {"text":"Tu es inscrit à la partie.","color":"green"}
