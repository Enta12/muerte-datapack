# Définit la Brume : carré centré sur le joueur qui exécute, demi-côté = radius (blocs)
# Usage : /function muerte:border/set {radius:100}
# Config : survit à cleanup / fin de partie.

execute unless entity @s[type=player] run tellraw @a {"text":"[Muerte] Brume refusee : l'executant n'est pas un joueur.","color":"red"}
execute unless entity @s[type=player] run return fail

$scoreboard players set $r muerte.fog $(radius)
execute unless score $r muerte.fog matches 10.. run tellraw @s {"text":"[Muerte] Rayon invalide (minimum 10).","color":"red"}
execute unless score $r muerte.fog matches 10.. run scoreboard players reset $r muerte.fog
execute unless score $r muerte.fog matches 10.. run return fail

execute store result score $cx muerte.fog run data get entity @s Pos[0]
execute store result score $cz muerte.fog run data get entity @s Pos[2]

tellraw @s [{"text":"[Muerte] Brume definie : centre ","color":"green"},{"score":{"name":"$cx","objective":"muerte.fog"},"color":"white"},{"text":" / ","color":"gray"},{"score":{"name":"$cz","objective":"muerte.fog"},"color":"white"},{"text":", demi-cote ","color":"gray"},{"score":{"name":"$r","objective":"muerte.fog"},"color":"white"},{"text":" (overworld).","color":"gray"}]
