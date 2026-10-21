# @s = participant — reapplique couleur stockee (locator + tab)

execute store result storage muerte:temp id int 1 run scoreboard players get @s muerte.id
function muerte:color/fetch with storage muerte:temp
execute store result storage muerte:temp id int 1 run scoreboard players get @s muerte.id
function muerte:color/style with storage muerte:temp
