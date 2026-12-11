# @s = comptoir (interaction) qui vient d'etre clique, at @s
execute on target run function muerte:shop/buy
data remove entity @s interaction
data remove entity @s attack
