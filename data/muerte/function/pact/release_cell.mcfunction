# macro : n — le Pacte est utilise : la Cellule repasse « a remplir »
$scoreboard players set #c$(n) muerte.cell 1
$scoreboard players set #c$(n) muerte.lease 0
$data modify storage muerte:temp cell set from storage muerte:cells c$(n)
