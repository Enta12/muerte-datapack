# Aide admin (langue du joueur : muerte.lang 1 = anglais, sinon francais)
execute unless score @s muerte.lang matches 1 run function muerte:admin/help_fr
execute if score @s muerte.lang matches 1 run function muerte:admin/help_en
