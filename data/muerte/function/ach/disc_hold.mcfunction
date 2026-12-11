# @s = joueur tenant un disque en main principale — memorise son id (le disque quitte la main au moment du jukebox)
execute store result storage muerte:temp k int 1 run scoreboard players get @s muerte.id
function muerte:ach/disc_hold_set with storage muerte:temp
