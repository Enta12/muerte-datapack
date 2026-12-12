execute if score #i muerte.cell matches 17.. run return 0
execute store result storage muerte:temp rn int 1 run scoreboard players get #i muerte.cell
function muerte:pact/refresh_one with storage muerte:temp
scoreboard players add #i muerte.cell 1
function muerte:pact/refresh_next
