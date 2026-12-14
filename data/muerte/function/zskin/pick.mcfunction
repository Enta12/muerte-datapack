# Tire une variante au hasard, ponderee : poids = weight + morts du joueur `player` sur l'ile
# (muerte.zdeaths, cumule entre les parties). Resultat : muerte:zskin v (vide si liste vide).
data remove storage muerte:zskin v
data modify storage muerte:zskin rest set from storage muerte:config zombie_skins
scoreboard players set #total muerte.zskin 0
execute if data storage muerte:zskin rest[0] run function muerte:zskin/sum
execute unless score #total muerte.zskin matches 1.. run return 0
execute store result score #r muerte.zskin run random value 0..1000000
scoreboard players operation #r muerte.zskin %= #total muerte.zskin
data modify storage muerte:zskin rest set from storage muerte:config zombie_skins
function muerte:zskin/walk
