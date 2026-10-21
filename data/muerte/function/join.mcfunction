# Inscrire le joueur le plus proche avec couleur locator hex
# Bloc de commande : /function muerte:join {color:"FFAA00"}
# $(color) = RRGGBB (sans #)

execute if score $match muerte.state matches 1.. as @p run tellraw @s [{"text":"[Muerte] ","color":"yellow"},{"text":"La partie est deja lancee. Inscription refusee.","color":"red"}]
execute if score $match muerte.state matches 1.. run return fail

$execute as @p run function muerte:join/player {color:"$(color)"}
