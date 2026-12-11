# macro : d — nom du disque (minecraft:music_disc_<d>)
$execute unless function muerte:ach/gate/disc_$(d) run return fail
$advancement grant @s only muerte:disc_$(d)
