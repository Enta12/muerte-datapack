# @s = zombie (at @s). Macro : $(player) de la variante. Remplace un eventuel skin precedent
# (l'ancien mannequin n'a plus de zombie a son id : il disparait au tick suivant).
tag @s add muerte.zrolled
tag @s add muerte.avatar
scoreboard players operation @s muerte.owner = #owner muerte.zskin
data modify storage muerte:zskin v set from storage muerte:zskin av
function muerte:zskin/spawn
data modify entity @s PersistenceRequired set value 1b
data modify entity @s CustomNameVisible set value 1b
$data modify entity @s CustomName set value {text:"Avatar de $(player)",color:"light_purple"}
particle minecraft:portal ~ ~1 ~ 0.4 0.8 0.4 0.5 60
playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 1 1
