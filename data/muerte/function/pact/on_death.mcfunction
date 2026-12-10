# @s = participant mort tenant un Pacte valide en main (tag muerte.pact, muerte.pact_cell = Cellule)
# Le Pacte est detruit a la mort. Mort directe : retour immediat, sans choix. Mort indirecte : le Pacte
# attend que quelqu'un reclame la mort ; si la fenetre expire sans reclamation, il est consomme sans effet.
execute store result storage muerte:temp n int 1 run scoreboard players get @s muerte.pact_cell
function muerte:pact/take_item with storage muerte:temp

execute if entity @s[tag=muerte.kill_taken] run return run function muerte:pact/spirit

tag @s add muerte.pact_wait
tellraw @s [{"text":"[Pacte] ","color":"light_purple","bold":true},{"text":"Ton Pacte est detruit. Si un joueur reclame ta mort, tu reviendras ; sinon il est perdu.","color":"gray"}]
