# macro : rn (Cellule) — remplace le Pacte de la Cellule rn de @s si son etat (muerte_state = bail) est perime
$execute unless score #c$(rn) muerte.cell matches 3 run return 0
$execute store result storage muerte:temp sale.l int 1 run scoreboard players get #c$(rn) muerte.lease
$execute store result storage muerte:temp sale.s int 1 run scoreboard players get #c$(rn) muerte.gen
data modify storage muerte:temp sale.n set from storage muerte:temp rn
function muerte:pact/refresh_do with storage muerte:temp sale
