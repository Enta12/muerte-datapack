# Macro : id dim x y z — participants vivants (hors esprits) a 8 blocs ou moins du lieu
$execute in $(dim) positioned $(x) $(y) $(z) as @a[tag=muerte.alive,tag=!muerte.spirit,distance=..8] run function muerte:ach/try {id:"place_$(id)"}
