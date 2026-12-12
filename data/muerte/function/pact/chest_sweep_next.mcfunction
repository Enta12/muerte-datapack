execute if score #si muerte.cell matches 27.. run return 0
execute store result storage muerte:temp ci.i int 1 run scoreboard players get #si muerte.cell
function muerte:pact/chest_slot with storage muerte:temp ci
scoreboard players add #si muerte.cell 1
function muerte:pact/chest_sweep_next
