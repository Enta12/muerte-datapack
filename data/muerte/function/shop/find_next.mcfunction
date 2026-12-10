# Cherche la premiere Cellule prete (#found = id)
execute if score #i muerte.cell matches 17.. run return 0
execute if score #found muerte.cell matches 1.. run return 0
execute store result storage muerte:temp n int 1 run scoreboard players get #i muerte.cell
function muerte:shop/find_one with storage muerte:temp
scoreboard players add #i muerte.cell 1
function muerte:shop/find_next
