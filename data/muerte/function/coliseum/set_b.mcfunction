# Position d'arrivee du duelliste b (Colisee) = position du joueur qui execute
execute unless entity @s[type=player] run tellraw @a {"text":"[Muerte] Colisee refuse : l'executant n'est pas un joueur.","color":"red"}
execute unless entity @s[type=player] run return fail
data modify storage muerte:coliseum b set value {}
data modify storage muerte:coliseum b.dim set from entity @s Dimension
data modify storage muerte:coliseum b.x set from entity @s Pos[0]
data modify storage muerte:coliseum b.y set from entity @s Pos[1]
data modify storage muerte:coliseum b.z set from entity @s Pos[2]
data modify storage muerte:coliseum b.yaw set from entity @s Rotation[0]
data modify storage muerte:coliseum b.pitch set from entity @s Rotation[1]
tellraw @s {"text":"[Muerte] Colisee : point b defini.","color":"green"}
