# Etat des 16 Cellules : 0 non definie, 1 a remplir, 2 prete, 3 vendue (bail = parties restantes)
scoreboard players set #i muerte.cell 1
tellraw @s {"text":"[Muerte] Cellules (0 non definie, 1 a remplir, 2 prete, 3 vendue) :","color":"yellow"}
function muerte:cell/list_next
