# @s = participant — reprend la couleur hex stockee au join → waypoint locator

execute store result storage muerte:temp id int 1 run scoreboard players get @s muerte.id
function muerte:color/fetch with storage muerte:temp
function muerte:color/waypoint with storage muerte:temp
