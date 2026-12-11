# @s = hors de l'ile : la jauge monte (300 ticks = 15 s), effets croissants, puis la mort

scoreboard players add @s muerte.fog 1

execute if score @s muerte.fog matches 1 run title @s times 5 40 15
execute if score @s muerte.fog matches 1 run title @s title {"text":"La Muerte t'appelle","color":"dark_red","bold":true}
execute if score @s muerte.fog matches 1 run title @s subtitle {"text":"Retourne sur l'ile","color":"gray"}

effect give @s minecraft:darkness 3 0 true
effect give @s minecraft:slowness 2 0 true
execute if score @s muerte.fog matches 100.. run effect give @s minecraft:wither 2 0 true
execute if score @s muerte.fog matches 40.. run effect give @s minecraft:nausea 4 0 true

particle minecraft:soul ~ ~1 ~ 0.6 0.9 0.6 0.03 3
execute if score #t muerte.fog matches 0 run playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 1 1
execute if score #t muerte.fog matches 10 run playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 1 1
execute if score #t muerte.fog matches 0 run playsound minecraft:ambient.soul_sand_valley.additions master @s ~ ~ ~ 0.8 0.6

# Secondes restantes dans l'actionbar
scoreboard players set #left muerte.fog 300
scoreboard players operation #left muerte.fog -= @s muerte.fog
scoreboard players add #left muerte.fog 19
scoreboard players operation #left muerte.fog /= #20 muerte.fog
execute if score #t muerte.fog matches 0 run title @s actionbar [{"text":"La Muerte te reclame dans ","color":"dark_red"},{"score":{"name":"#left","objective":"muerte.fog"},"color":"red","bold":true},{"text":" s","color":"dark_red"}]

execute if score @s muerte.fog matches 300.. run function muerte:border/take
