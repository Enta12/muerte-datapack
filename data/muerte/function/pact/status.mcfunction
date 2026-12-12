# @s = participant : si un Pacte de Balca est tenu en main, rappelle combien de veillees il lui reste
function muerte:pact/scan
execute unless score @s muerte.pact_cell matches 1.. run return 0
execute store result storage muerte:temp n int 1 run scoreboard players get @s muerte.pact_cell
function muerte:pact/status_say with storage muerte:temp
