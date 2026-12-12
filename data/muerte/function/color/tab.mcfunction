# @s — $(color) RRGGBB, $(id) int
# Tab vanilla : pas de hex sur le pseudo ; pastille via prefix (SNBT 1.21.5+)
# \u0023 = # (le caractere # coupe les lignes mcfunction)

$team add muerte.i$(id)
$team modify muerte.i$(id) color white
$team modify muerte.i$(id) prefix {text:"* ",color:"\u0023$(color)"}
$team join muerte.i$(id) @s
# La team vient d'etre recreee (pseudo visible) : nametag/update reappliquera le masquage
tag @s remove muerte.nohead
