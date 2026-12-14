# @s = avatar en cours de transformation (at @s), chaque tick : il tremble, particules, puis le skin arrive
scoreboard players remove @s muerte.avtimer 1
execute if score @s muerte.avtimer matches 1.. run particle minecraft:witch ~ ~1 ~ 0.3 0.7 0.3 0.1 4
scoreboard players operation #m muerte.zskin = @s muerte.avtimer
scoreboard players operation #m muerte.zskin %= #4 muerte.zskin
execute if score @s muerte.avtimer matches 1.. if score #m muerte.zskin matches 0 store result entity @s Rotation[0] float 1 run random value 0..359
execute if score @s muerte.avtimer matches 40 run playsound minecraft:entity.zombie_villager.cure hostile @a ~ ~ ~ 1 1
execute if score @s muerte.avtimer matches 20 run playsound minecraft:entity.zombie_villager.cure hostile @a ~ ~ ~ 1 1.2
execute if score @s muerte.avtimer matches 1.. run return 0
function muerte:avatar/finish
