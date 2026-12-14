# Macro: id dim x y z. Alive non-spirit players within 8 blocks of the place.
# Everyone in range is marked muerte.pl_near (used by place/scan to arm players);
# only armed players (seen outside every place since the start) earn the Succes.
$execute in $(dim) positioned $(x) $(y) $(z) as @a[tag=muerte.alive,tag=!muerte.spirit,distance=..8] run tag @s add muerte.pl_near
$execute in $(dim) positioned $(x) $(y) $(z) as @a[tag=muerte.alive,tag=!muerte.spirit,tag=muerte.place_armed,distance=..8] run function muerte:ach/try {id:"place_$(id)"}
