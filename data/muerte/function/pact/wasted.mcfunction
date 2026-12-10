# @s = victime en attente dont la fenetre de reclamation a expire : Pacte consomme sans effet, Cellule libre
tag @s remove muerte.pact_wait
execute store result storage muerte:temp n int 1 run scoreboard players get @s muerte.pact_cell
function muerte:pact/free_cell with storage muerte:temp
tellraw @s {"text":"[Pacte] Personne n'a reclame ta mort : le Pacte est perdu.","color":"red"}
