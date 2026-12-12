# @s = participant : cache le pseudo (nametag) tant qu'une tete / un crane est porte au casque
# (tete de mob, de joueur, crane de wither squelette d'un Esprit : #minecraft:skulls).
# La team muerte.i<id> du joueur (couleur du tab) porte la visibilite ; on ne change que sur transition.
execute store result storage muerte:temp id int 1 run scoreboard players get @s muerte.id
execute if items entity @s armor.head #minecraft:skulls unless entity @s[tag=muerte.nohead] run function muerte:nametag/hide with storage muerte:temp
execute unless items entity @s armor.head #minecraft:skulls if entity @s[tag=muerte.nohead] run function muerte:nametag/show with storage muerte:temp
