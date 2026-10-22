# @s — $(color) = RRGGBB sans # (26.3 : waypoint modify … color hex)
# Fonction isolee : ne doit contenir QUE des commandes valides

attribute @s minecraft:waypoint_transmit_range base set 60000000
attribute @s minecraft:waypoint_receive_range base set 60000000
$waypoint modify @s color hex $(color)
