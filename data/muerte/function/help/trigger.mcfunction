# @s = joueur ayant utilise /trigger help
#   /trigger help        -> aide dans sa langue
#   /trigger help set 2  -> aide en anglais (memorise)
#   /trigger help set 3  -> aide en francais (memorise)
execute if score @s help matches 2 run scoreboard players set @s muerte.lang 1
execute if score @s help matches 3 run scoreboard players set @s muerte.lang 0
scoreboard players set @s help 0
function muerte:help/show
