# @s = mannequin. Plus de zombie correspondant (mort, despawn, converti) : le mannequin disparait.
scoreboard players operation #id muerte.zskin = @s muerte.zskin
scoreboard players set #alive muerte.zskin 0
execute at @s as @e[type=minecraft:zombie,tag=muerte.skin,distance=..16] if score @s muerte.zskin = #id muerte.zskin run scoreboard players set #alive muerte.zskin 1
execute if score #alive muerte.zskin matches 0 run kill @s
