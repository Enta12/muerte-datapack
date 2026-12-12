# at le point courant du rayon (0,1 bloc par pas, 6 blocs max)
execute if block ~ ~ ~ minecraft:chest run return run function muerte:pact/chest_found
execute if block ~ ~ ~ minecraft:trapped_chest run return run function muerte:pact/chest_found
execute if block ~ ~ ~ minecraft:barrel run return run function muerte:pact/chest_found
scoreboard players add #r muerte.cell 1
execute if score #r muerte.cell matches ..60 positioned ^ ^ ^0.1 run function muerte:pact/chest_ray
