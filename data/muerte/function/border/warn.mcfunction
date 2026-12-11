# @s = bande d'avertissement (10 blocs avant le bord) : murmures et ames
execute if score @s muerte.fog matches 1.. run scoreboard players remove @s muerte.fog 3
execute if score @s muerte.fog matches ..-1 run scoreboard players set @s muerte.fog 0
execute if score #t muerte.fog matches 0 run title @s actionbar {"text":"La Muerte te guette…","color":"dark_gray","italic":true}
execute if score #t muerte.fog matches 0 run playsound minecraft:ambient.soul_sand_valley.mood master @s ~ ~ ~ 0.6 0.7
execute if score #t muerte.fog matches 0 run particle minecraft:soul ~ ~1 ~ 1.2 0.8 1.2 0.02 6
execute if score #t muerte.fog matches 10 run particle minecraft:soul ~ ~1 ~ 1.2 0.8 1.2 0.02 6
