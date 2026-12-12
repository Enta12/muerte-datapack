# Point "retour" du Colisee : ou est teleporte le vainqueur du duel (position du joueur qui execute)
# Optionnel : sans point, le vainqueur reste dans l'arene et rejoint l'ile par le portail.
# Usage : /function muerte:coliseum/set_return   (en tant que joueur, op)
execute unless entity @s[type=player] run tellraw @a {"text":"[Muerte] Colisee refuse : l'executant n'est pas un joueur.","color":"red"}
execute unless entity @s[type=player] run return fail
data modify storage muerte:coliseum ret set value {}
data modify storage muerte:coliseum ret.dim set from entity @s Dimension
data modify storage muerte:coliseum ret.x set from entity @s Pos[0]
data modify storage muerte:coliseum ret.y set from entity @s Pos[1]
data modify storage muerte:coliseum ret.z set from entity @s Pos[2]
data modify storage muerte:coliseum ret.yaw set from entity @s Rotation[0]
data modify storage muerte:coliseum ret.pitch set from entity @s Rotation[1]
tellraw @s {"text":"[Muerte] Colisee : point de retour defini.","color":"green"}
