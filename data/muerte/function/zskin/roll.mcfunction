# @s = zombie that has never been rolled (at @s). Rolls once whether it becomes a skin zombie.
# Runs at any time (in or out of a game). The tag is set first so each zombie rolls only once.
tag @s add muerte.zrolled
execute if entity @s[nbt={IsBaby:1b}] run return 0
execute on vehicle run return 0
execute store result score #r muerte.zskin run random value 0..999
execute unless score #r muerte.zskin < #chance muerte.zskin run return 0
execute store result score #n muerte.zskin run data get storage muerte:config zombie_skins
execute unless score #n muerte.zskin matches 1.. run return 0
function muerte:zskin/pick
execute unless data storage muerte:zskin v run return 0
function muerte:zskin/spawn
