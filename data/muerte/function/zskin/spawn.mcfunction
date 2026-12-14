# @s = zombie choisi, a sa position. muerte:zskin v = variante tiree par zskin/pick.
scoreboard players add $next muerte.zskin 1
scoreboard players operation @s muerte.zskin = $next muerte.zskin
tag @s add muerte.skin
effect give @s minecraft:invisibility infinite 0 true
# Hitbox du zombie un peu plus grande que celle du mannequin : les coups visent le zombie
attribute @s minecraft:scale base set 1.1
function muerte:zskin/spawn_m with storage muerte:zskin v
