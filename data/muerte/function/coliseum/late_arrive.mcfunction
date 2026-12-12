# @s = duelliste (tag coli_wait) vivant : arrivee dans l'arene (a pour coli_a, sinon b)
tag @s remove muerte.coli_wait
function muerte:coliseum/arrive
execute if entity @s[tag=muerte.coli_a] run function muerte:coliseum/tp with storage muerte:coliseum a
execute unless entity @s[tag=muerte.coli_a] run function muerte:coliseum/tp with storage muerte:coliseum b
tag @s remove muerte.coli_a
