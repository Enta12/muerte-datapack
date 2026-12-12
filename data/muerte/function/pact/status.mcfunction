# @s = participant : si un Pacte de Balca est tenu en main, met a jour son etat (nom du sceau, modele)
# selon le bail restant et le dit en roleplay.
function muerte:pact/scan
execute unless score @s muerte.pact_cell matches 1.. run return 0
data modify storage muerte:temp sale set value {}
execute store result storage muerte:temp sale.n int 1 run scoreboard players get @s muerte.pact_cell
function muerte:pact/fill_state with storage muerte:temp sale
function muerte:pact/status_s with storage muerte:temp sale
function muerte:pact/status_msg with storage muerte:temp sale
