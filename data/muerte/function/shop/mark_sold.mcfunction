# macro : n
$scoreboard players set #c$(n) muerte.cell 3
$scoreboard players set #c$(n) muerte.lease 4
$scoreboard players add #c$(n) muerte.gen 1
$execute store result storage muerte:temp sale.s int 1 run scoreboard players get #c$(n) muerte.gen
