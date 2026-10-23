# Affiche les kills de chaque participant, du plus haut au plus bas

tag @a[tag=muerte.participant] add muerte._recap
tag @a remove muerte._line
tellraw @a[tag=muerte.participant] {"text":"—— Récapitulatif des kills ——","color":"gold"}
function muerte:end/recap_next
