# @s = avatar whose animation is over (at @s): joins the team of its skin (ETF applies it)
tag @s remove muerte.av_anim
scoreboard players reset @s muerte.avtimer
data remove storage zskin:tmp v
data modify storage muerte:zskin rest set from storage zskin:config skins[{mob:"minecraft:zombie"}]
execute if data storage muerte:zskin rest[0] run function muerte:avatar/finish_find
execute if data storage zskin:tmp v run function zskin:spawn
particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.8 0.4 0.3 40
playsound minecraft:entity.zombie_villager.converted hostile @a ~ ~ ~ 1 1
