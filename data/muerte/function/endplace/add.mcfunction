# Enregistre un Lieu de la Fin a la position du joueur qui execute (plusieurs possibles).
# Usage : /function muerte:endplace/add   |   retirer : /function muerte:endplace/remove {index:0}
# Config : survit a cleanup / fin de partie.

execute unless entity @s[type=player] run tellraw @a {"text":"[Muerte] Lieu de la Fin refuse : l'executant n'est pas un joueur.","color":"red"}
execute unless entity @s[type=player] run return fail

execute unless data storage muerte:endplaces list run data modify storage muerte:endplaces list set value []
data modify storage muerte:temp ep set value {}
data modify storage muerte:temp ep.dim set from entity @s Dimension
data modify storage muerte:temp ep.x set from entity @s Pos[0]
data modify storage muerte:temp ep.y set from entity @s Pos[1]
data modify storage muerte:temp ep.z set from entity @s Pos[2]
data modify storage muerte:temp ep.name_fr set value "Lieu mysterieux"
data modify storage muerte:temp ep.name_en set value "Mystery place"
data modify storage muerte:endplaces list append from storage muerte:temp ep
execute store result score #n muerte.time run data get storage muerte:endplaces list
tellraw @s [{"text":"[Muerte] Lieu de la Fin ajoute (","color":"green"},{"score":{"name":"#n","objective":"muerte.time"},"color":"white"},{"text":" enregistre(s)).","color":"green"}]
