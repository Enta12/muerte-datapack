$execute if score #c$(n) muerte.cell matches 3 run scoreboard players remove #c$(n) muerte.lease 1
$execute if score #c$(n) muerte.cell matches 3 if score #c$(n) muerte.lease matches ..0 run scoreboard players set #c$(n) muerte.cell 2
