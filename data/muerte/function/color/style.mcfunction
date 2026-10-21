# @s = participant — $(color) RRGGBB, $(id) int
# Locator bar (hex) + pastille coloree dans le tab (prefix team)

# Emetteur locator (sinon waypoint modify peut echouer)
attribute @s minecraft:waypoint_transmit_range base set 6.0e7
attribute @s minecraft:waypoint_receive_range base set 6.0e7

# Couleur locator bar
$waypoint modify @s color hex $(color)

# Tab / nametag : team dediee + pastille hex (le tab vanilla ne colore pas le pseudo en hex)
$team add muerte.i$(id)
$team modify muerte.i$(id) color white
$team modify muerte.i$(id) prefix {"text":"● ","color":"#$(color)"}
$team join muerte.i$(id) @s
