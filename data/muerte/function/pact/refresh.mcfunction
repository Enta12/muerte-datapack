# @s = joueur : met a jour / invalide tout Pacte de Balca de son inventaire (etat du sceau perime, bail fini).
# Appele : quand un Pacte arrive dans l'inventaire (avancement interne), quand il est pris en main, puis au plus
# toutes les 5 minutes (balayage de securite). Plus de passage chaque seconde pour tout le monde.
# Garde-fou de cout : sans aucun Pacte sur lui, une seule verification et on s'arrete (le cas de presque tous
# les joueurs presque tout le temps) ; la boucle sur les 16 Cellules n'a lieu que pour un porteur.
execute unless items entity @s container.* minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b}] unless items entity @s weapon.offhand minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b}] run return run tag @s remove muerte.pactholder
tag @s add muerte.pactholder
scoreboard players set #i muerte.cell 1
function muerte:pact/refresh_next
