# Inscrire le joueur le plus proche (bloc de commande : /function muerte:join)

# Partie déjà lancée (décompte ou en cours) → refus
execute if score $match muerte.state matches 1.. as @p run tellraw @s {"text":"La partie est déjà lancée. Inscription refusée.","color":"red"}
execute if score $match muerte.state matches 1.. run return fail

execute as @p run function muerte:join/player
