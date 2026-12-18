# @s = support du waypoint — visible dans la barre de localisation de tous les participants
# Couleur rouge vif (FF0000), distincte du rouge laine (B02E26) hors des 16 couleurs de laine (celles des participants) + forme noeud papillon,
# pour ne jamais ressembler a un joueur.
tag @s add muerte.wpset
attribute @s minecraft:waypoint_transmit_range base set 60000000
waypoint modify @s color hex FF0000
waypoint modify @s style set minecraft:bowtie
