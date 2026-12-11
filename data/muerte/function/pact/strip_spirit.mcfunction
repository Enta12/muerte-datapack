# @s = esprit encore en jeu au nettoyage : tete retiree, mode survie
execute if items entity @s armor.head minecraft:wither_skeleton_skull run item replace entity @s armor.head with minecraft:air
gamemode survival @s
