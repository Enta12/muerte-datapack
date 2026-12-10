# Définit le point de téléportation de fin à la position du joueur qui exécute.
# Usage : /function muerte:endpoint/set   (en tant que joueur, op)
# Depuis un bloc de commande : execute as @p run function muerte:endpoint/set
# Le point survit à cleanup / fin de partie (c'est une config, pas un état de partie).

execute unless entity @s[type=player] run tellraw @a {"text":"[Muerte] Point de fin refuse : l'executant n'est pas un joueur (utilise execute as @p run function muerte:endpoint/set).","color":"red"}
execute unless entity @s[type=player] run return fail

data modify storage muerte:endpoint {} set value {}
data modify storage muerte:endpoint dim set from entity @s Dimension
data modify storage muerte:endpoint x set from entity @s Pos[0]
data modify storage muerte:endpoint y set from entity @s Pos[1]
data modify storage muerte:endpoint z set from entity @s Pos[2]
data modify storage muerte:endpoint yaw set from entity @s Rotation[0]
data modify storage muerte:endpoint pitch set from entity @s Rotation[1]

# Coordonnées arrondies pour l'affichage
execute store result score #ex muerte.time run data get storage muerte:endpoint x
execute store result score #ey muerte.time run data get storage muerte:endpoint y
execute store result score #ez muerte.time run data get storage muerte:endpoint z

tellraw @s [{"text":"[Muerte] Point de teleportation de fin defini : ","color":"green"},{"score":{"name":"#ex","objective":"muerte.time"},"color":"white"},{"text":" "},{"score":{"name":"#ey","objective":"muerte.time"},"color":"white"},{"text":" "},{"score":{"name":"#ez","objective":"muerte.time"},"color":"white"},{"text":" (","color":"gray"},{"nbt":"dim","storage":"muerte:endpoint","color":"gray"},{"text":")","color":"gray"}]
