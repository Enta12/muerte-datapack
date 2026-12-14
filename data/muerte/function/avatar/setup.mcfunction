# @s = freshly placed avatar (at @s)
tag @s remove muerte._new
scoreboard players operation @s muerte.owner = #owner muerte.zskin
# 3 s animation like a zombie villager being cured: the skin only arrives at the end
tag @s add muerte.av_anim
scoreboard players set @s muerte.avtimer 60
function muerte:avatar/tagid with storage muerte:zskin av
effect give @s minecraft:fire_resistance infinite 0 true
rotate @s facing entity @p eyes
playsound minecraft:entity.zombie_villager.cure hostile @a ~ ~ ~ 1 1
