# @s = nouvel inscrit — couleur barre de localisation + team (noms colores dans le chat)

scoreboard players add $hue muerte.meta 1
execute if score $hue muerte.meta matches 8.. run scoreboard players set $hue muerte.meta 0

# Cycle aligne sur les couleurs nommees de la locator bar (jaune = bossbar temps)
execute if score $hue muerte.meta matches 0 run team join muerte.yellow @s
execute if score $hue muerte.meta matches 0 run waypoint modify @s color yellow
execute if score $hue muerte.meta matches 1 run team join muerte.gold @s
execute if score $hue muerte.meta matches 1 run waypoint modify @s color gold
execute if score $hue muerte.meta matches 2 run team join muerte.aqua @s
execute if score $hue muerte.meta matches 2 run waypoint modify @s color aqua
execute if score $hue muerte.meta matches 3 run team join muerte.green @s
execute if score $hue muerte.meta matches 3 run waypoint modify @s color green
execute if score $hue muerte.meta matches 4 run team join muerte.red @s
execute if score $hue muerte.meta matches 4 run waypoint modify @s color red
execute if score $hue muerte.meta matches 5 run team join muerte.purple @s
execute if score $hue muerte.meta matches 5 run waypoint modify @s color light_purple
execute if score $hue muerte.meta matches 6 run team join muerte.blue @s
execute if score $hue muerte.meta matches 6 run waypoint modify @s color blue
execute if score $hue muerte.meta matches 7 run team join muerte.white @s
execute if score $hue muerte.meta matches 7 run waypoint modify @s color white
