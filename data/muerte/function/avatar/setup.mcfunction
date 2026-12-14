# @s = avatar tout juste pose (at @s)
tag @s remove muerte._new
scoreboard players operation @s muerte.owner = #owner muerte.zskin
# Transformation animee (3 s) facon zombie villageois gueri : le skin n'arrive qu'a la fin
tag @s add muerte.av_anim
scoreboard players set @s muerte.avtimer 60
function muerte:avatar/tagid with storage muerte:zskin av
effect give @s minecraft:fire_resistance infinite 0 true
rotate @s facing entity @p eyes
playsound minecraft:entity.zombie_villager.cure hostile @a ~ ~ ~ 1 1
