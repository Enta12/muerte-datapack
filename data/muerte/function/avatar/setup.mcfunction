# @s = avatar tout juste pose (at @s)
tag @s remove muerte._new
scoreboard players operation @s muerte.owner = #owner muerte.zskin
data modify storage muerte:zskin v set from storage muerte:zskin av
function muerte:zskin/spawn
effect give @s minecraft:fire_resistance infinite 0 true
rotate @s facing entity @p eyes
particle minecraft:portal ~ ~1 ~ 0.4 0.8 0.4 0.5 60
playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 1 1
