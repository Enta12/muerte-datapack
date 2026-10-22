# @s = joueur à afficher (tag muerte._line)

scoreboard players operation #msg muerte.kills = @s muerte.kills
function muerte:color/to_temp
data modify storage muerte:temp c set from storage muerte:temp color
function muerte:end/recap_announce with storage muerte:temp
