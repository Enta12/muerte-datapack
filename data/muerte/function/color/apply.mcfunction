# @s = participant — reapplique couleur stockee

execute store result storage muerte:temp id int 1 run scoreboard players get @s muerte.id
function muerte:color/fetch with storage muerte:temp
execute store result storage muerte:temp id int 1 run scoreboard players get @s muerte.id
function muerte:color/locator with storage muerte:temp
function muerte:color/tab with storage muerte:temp
