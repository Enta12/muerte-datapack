# @s = vainqueur du duel, at @s : remontee des morts (Dia de los Muertos)
# Appele deux fois : depart (arene) puis arrivee (point de retour), pour que l'effet suive le joueur.
# Souci de cempasuchil (dust orange), flammes d'ame, petits cierges, ames qui montent.
particle minecraft:dust{color:[1.0,0.55,0.0],scale:1.6} ~ ~1 ~ 0.7 0.9 0.7 0 90 force
particle minecraft:dust{color:[1.0,0.78,0.1],scale:1.3} ~ ~1.3 ~ 0.5 0.8 0.5 0 60 force
particle minecraft:soul_fire_flame ~ ~0.1 ~ 0.5 0.1 0.5 0.04 40 force
particle minecraft:soul ~ ~0.2 ~ 0.4 0.2 0.4 0.08 25 force
particle minecraft:small_flame ~ ~0.1 ~ 1.2 0.05 1.2 0.01 24 force
particle minecraft:end_rod ~ ~0.5 ~ 0.15 1.2 0.15 0.03 30 force
particle minecraft:totem_of_undying ~ ~1 ~ 0.5 0.9 0.5 0.4 50 force
playsound minecraft:block.bell.use master @a[tag=muerte.participant] ~ ~ ~ 1.2 0.5
playsound minecraft:block.respawn_anchor.charge master @a[tag=muerte.participant] ~ ~ ~ 1 1.4
playsound minecraft:entity.allay.item_thrown master @a[tag=muerte.participant] ~ ~ ~ 1 0.6
playsound minecraft:item.totem.use master @a[tag=muerte.participant] ~ ~ ~ 0.8 1
