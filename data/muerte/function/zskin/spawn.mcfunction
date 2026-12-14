# @s = zombie choisi, a sa position. Macro : $(i) = index dans muerte:config zombie_skins.
$data modify storage muerte:zskin v set from storage muerte:config zombie_skins[$(i)]
scoreboard players add $next muerte.zskin 1
scoreboard players operation @s muerte.zskin = $next muerte.zskin
tag @s add muerte.skin
effect give @s minecraft:invisibility infinite 0 true
# Hitbox du zombie un peu plus grande que celle du mannequin : les coups visent le zombie
attribute @s minecraft:scale base set 1.1
function muerte:zskin/spawn_m with storage muerte:zskin v
