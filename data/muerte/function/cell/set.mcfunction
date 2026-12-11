# Definit la Cellule {id} (1-16) : point d'apparition de l'Esprit = position du joueur. Etat : a remplir.
# Usage : /function muerte:cell/set {id:1}
$scoreboard players set #idchk muerte.cell $(id)
execute unless score #idchk muerte.cell matches 1..16 run tellraw @s {"text":"[Muerte] Cellule : id entre 1 et 16.","color":"red"}
execute unless score #idchk muerte.cell matches 1..16 run return fail
execute unless entity @s[type=player] run return fail

$data modify storage muerte:cells c$(id) set value {}
$data modify storage muerte:cells c$(id).dim set from entity @s Dimension
$data modify storage muerte:cells c$(id).x set from entity @s Pos[0]
$data modify storage muerte:cells c$(id).y set from entity @s Pos[1]
$data modify storage muerte:cells c$(id).z set from entity @s Pos[2]
$data modify storage muerte:cells c$(id).yaw set from entity @s Rotation[0]
$data modify storage muerte:cells c$(id).pitch set from entity @s Rotation[1]
$scoreboard players set #c$(id) muerte.cell 1
$tellraw @s {"text":"[Muerte] Cellule $(id) definie (a remplir). Remplis son coffre, tiens une tete de wither squelette en main puis cell/seal.","color":"green"}
