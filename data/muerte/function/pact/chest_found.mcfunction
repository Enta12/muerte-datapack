# at le contenant : lui, puis ses voisins horizontaux s'ils sont aussi des coffres (double coffre)
function muerte:pact/chest_sweep
execute positioned ~1 ~ ~ if block ~ ~ ~ minecraft:chest run function muerte:pact/chest_sweep
execute positioned ~-1 ~ ~ if block ~ ~ ~ minecraft:chest run function muerte:pact/chest_sweep
execute positioned ~ ~ ~1 if block ~ ~ ~ minecraft:chest run function muerte:pact/chest_sweep
execute positioned ~ ~ ~-1 if block ~ ~ ~ minecraft:chest run function muerte:pact/chest_sweep
execute positioned ~1 ~ ~ if block ~ ~ ~ minecraft:trapped_chest run function muerte:pact/chest_sweep
execute positioned ~-1 ~ ~ if block ~ ~ ~ minecraft:trapped_chest run function muerte:pact/chest_sweep
execute positioned ~ ~ ~1 if block ~ ~ ~ minecraft:trapped_chest run function muerte:pact/chest_sweep
execute positioned ~ ~ ~-1 if block ~ ~ ~ minecraft:trapped_chest run function muerte:pact/chest_sweep
