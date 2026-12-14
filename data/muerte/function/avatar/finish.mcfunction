# @s = avatar dont l'animation est finie (at @s) : il rejoint l'equipe de sa variante (skin ETF)
tag @s remove muerte.av_anim
scoreboard players reset @s muerte.avtimer
data remove storage muerte:zskin v
data modify storage muerte:zskin rest set from storage muerte:config zombie_skins
execute if data storage muerte:zskin rest[0] run function muerte:avatar/finish_find
execute if data storage muerte:zskin v run function muerte:zskin/spawn
particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.8 0.4 0.3 40
playsound minecraft:entity.zombie_villager.converted hostile @a ~ ~ ~ 1 1
