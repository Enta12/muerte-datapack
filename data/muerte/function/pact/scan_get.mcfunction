# macro : n — serie courante de la Cellule n (si vendue)
$execute unless score #c$(n) muerte.cell matches 3 run return 0
$execute store result storage muerte:temp s int 1 run scoreboard players get #c$(n) muerte.gen
function muerte:pact/scan_match with storage muerte:temp
