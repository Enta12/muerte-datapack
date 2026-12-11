# #b *= 2, #n fois
execute unless score #n muerte.wins matches 1.. run return 0
scoreboard players operation #b muerte.wins += #b muerte.wins
scoreboard players remove #n muerte.wins 1
function muerte:bounty/pow
