# Fin de partie — gagnant = joueur en survie qui déclenche (bloc de commande / bouton)
# Usage CB : execute as @p[gamemode=survival,tag=muerte.participant] run function muerte:end
# @s = gagnant

execute unless score $match muerte.state matches 2 run tellraw @s {"text":"Aucune partie en cours.","color":"red"}
execute unless score $match muerte.state matches 2 run return fail

execute unless entity @s[tag=muerte.participant] run tellraw @s {"text":"Seuls les participants peuvent declencher la fin.","color":"red"}
execute unless entity @s[tag=muerte.participant] run return fail

execute unless entity @s[gamemode=survival] run tellraw @s {"text":"Le gagnant doit etre en survie.","color":"red"}
execute unless entity @s[gamemode=survival] run return fail

function muerte:end/go
