# Appelee chaque tick (tag minecraft:tick) : une fois par seconde, en partie, detecte les lieux atteints
execute unless score $match muerte.state matches 2 run return 0
scoreboard players set #20 muerte.time 20
execute store result score #pt muerte.time run time query gametime
scoreboard players operation #pt muerte.time %= #20 muerte.time
execute if score #pt muerte.time matches 0 if data storage muerte:places list[0] run function muerte:place/scan
