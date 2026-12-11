# @s = victime (appele au debut de death/handle) — retient le proprietaire d'un loup proche
scoreboard players set @s muerte.wolf 0
execute at @s as @e[type=minecraft:wolf,distance=..20] on owner unless entity @s[tag=muerte.died_now] run tag @s add muerte._wo
execute if entity @a[tag=muerte._wo] run scoreboard players operation @s muerte.wolf = @a[tag=muerte._wo,limit=1] muerte.id
tag @a remove muerte._wo
