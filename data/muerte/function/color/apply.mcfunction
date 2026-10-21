# @s = participant — reprend muerte.hue (defini en externe entre join et start)
# 0 yellow / 1 gold / 2 aqua / 3 green / 4 red / 5 light_purple / 6 blue / 7 white

execute unless score @s muerte.hue matches 0..7 run return fail

execute if score @s muerte.hue matches 0 run team join muerte.yellow @s
execute if score @s muerte.hue matches 0 run waypoint modify @s color yellow
execute if score @s muerte.hue matches 1 run team join muerte.gold @s
execute if score @s muerte.hue matches 1 run waypoint modify @s color gold
execute if score @s muerte.hue matches 2 run team join muerte.aqua @s
execute if score @s muerte.hue matches 2 run waypoint modify @s color aqua
execute if score @s muerte.hue matches 3 run team join muerte.green @s
execute if score @s muerte.hue matches 3 run waypoint modify @s color green
execute if score @s muerte.hue matches 4 run team join muerte.red @s
execute if score @s muerte.hue matches 4 run waypoint modify @s color red
execute if score @s muerte.hue matches 5 run team join muerte.purple @s
execute if score @s muerte.hue matches 5 run waypoint modify @s color light_purple
execute if score @s muerte.hue matches 6 run team join muerte.blue @s
execute if score @s muerte.hue matches 6 run waypoint modify @s color blue
execute if score @s muerte.hue matches 7 run team join muerte.white @s
execute if score @s muerte.hue matches 7 run waypoint modify @s color white
