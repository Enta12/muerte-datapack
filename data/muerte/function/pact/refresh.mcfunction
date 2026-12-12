# @s = joueur : met a jour tout Pacte de Balca de son inventaire dont l'etat du sceau est perime
# (un Pacte oublie dans un coffre n'est pas touche : il se met a jour quand un joueur le reprend).
scoreboard players set #i muerte.cell 1
function muerte:pact/refresh_next
