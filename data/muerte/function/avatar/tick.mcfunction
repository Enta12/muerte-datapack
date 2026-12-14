# @s = Avatar (at @s), une fois par seconde. Trop loin de son proprietaire (> 32 blocs) :
# il se teleporte pres de lui, comme un enderman.
scoreboard players operation #o muerte.zskin = @s muerte.owner
tag @s add muerte._me
execute as @a[tag=muerte.alive] if score @s muerte.id = #o muerte.zskin at @s unless entity @e[type=minecraft:zombie,tag=muerte._me,distance=..32] run function muerte:avatar/to_owner
tag @s remove muerte._me
