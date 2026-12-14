# @s = zombie a skin (execute at @s) : son mannequin se place sur lui, meme orientation.
scoreboard players operation #id muerte.zskin = @s muerte.zskin
execute as @e[type=minecraft:mannequin,tag=muerte.zskin_m,distance=..16] if score @s muerte.zskin = #id muerte.zskin run tp @s ~ ~ ~ ~ ~
