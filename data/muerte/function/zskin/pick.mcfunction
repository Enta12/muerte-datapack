# Weighted random draw of a variant. A player's chance is proportional to
# (#base + that player's score on the scoreboard Deaths; default base 0 = strictly proportional), split between their skins by each skin's weight.
# Result: muerte:zskin v (unset when the list is empty).
data remove storage muerte:zskin v
data modify storage muerte:zskin rest set from storage muerte:config zombie_skins
scoreboard players set #flat muerte.zskin 0
scoreboard players set #total muerte.zskin 0
execute if data storage muerte:zskin rest[0] run function muerte:zskin/sum
# Nobody has any death: draw again with every player counting the same
execute unless score #total muerte.zskin matches 1.. run scoreboard players set #flat muerte.zskin 1
execute if score #flat muerte.zskin matches 1 run data modify storage muerte:zskin rest set from storage muerte:config zombie_skins
execute if score #flat muerte.zskin matches 1 run function muerte:zskin/sum
execute unless score #total muerte.zskin matches 1.. run return 0
execute store result score #r muerte.zskin run random value 0..1000000
scoreboard players operation #r muerte.zskin %= #total muerte.zskin
data modify storage muerte:zskin rest set from storage muerte:config zombie_skins
function muerte:zskin/walk
