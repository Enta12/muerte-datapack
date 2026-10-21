# @s — ecrit muerte:temp.color depuis le stockage du joueur

execute store result storage muerte:temp id int 1 run scoreboard players get @s muerte.id
function muerte:color/fetch with storage muerte:temp
