# @s = joueur qui vient d'ouvrir un coffre / tonneau (advancement muerte:chest_open) : on retrouve le
# contenant vise et on remplace tout Pacte perime qu'il contient par un « Sceau brise »,
# pour qu'on ne tombe jamais sur un faux Pacte qui a l'air valide.
advancement revoke @s only muerte:chest_open
scoreboard players set #r muerte.cell 0
execute anchored eyes positioned ^ ^ ^ run function muerte:pact/chest_ray
