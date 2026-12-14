# @s = Avatar shop counter (interaction) just clicked, at @s
execute on target run function muerte:avatar/buy
data remove entity @s interaction
data remove entity @s attack
