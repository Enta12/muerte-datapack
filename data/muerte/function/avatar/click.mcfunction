# @s = comptoir des Avatars (interaction) qui vient d'etre clique, at @s
execute on target run function muerte:avatar/buy
data remove entity @s interaction
data remove entity @s attack
