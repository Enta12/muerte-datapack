# @s = participant — $(color) RRGGBB, $(id) int
# Locator bar (hex) + pastille coloree dans le tab

attribute @s minecraft:waypoint_transmit_range base set 60000000
attribute @s minecraft:waypoint_receive_range base set 60000000

$waypoint modify @s color hex $(color)

$team add muerte.i$(id)
$team modify muerte.i$(id) color white
$team modify muerte.i$(id) prefix {"text":"● ","color":"#$(color)"}
$team join muerte.i$(id) @s
