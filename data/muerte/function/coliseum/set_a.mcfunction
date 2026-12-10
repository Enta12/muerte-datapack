# Position d'arrivee du duelliste a (Colisee) = position du joueur qui execute
execute unless entity @s[type=player] run tellraw @a {"text":"[Muerte] Colisee refuse : l'executant n'est pas un joueur.","color":"red"}
execute unless entity @s[type=player] run return fail
data modify storage muerte:coliseum a set value {}
data modify storage muerte:coliseum a.dim set from entity @s Dimension
data modify storage muerte:coliseum a.x set from entity @s Pos[0]
data modify storage muerte:coliseum a.y set from entity @s Pos[1]
data modify storage muerte:coliseum a.z set from entity @s Pos[2]
data modify storage muerte:coliseum a.yaw set from entity @s Rotation[0]
data modify storage muerte:coliseum a.pitch set from entity @s Rotation[1]
tellraw @s {"text":"[Muerte] Colisee : point a defini.","color":"green"}
