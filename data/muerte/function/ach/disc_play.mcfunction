# @s = participant dont le compteur « disque joue » vient d'augmenter, en partie
scoreboard players set @s muerte.rec 0
execute store result storage muerte:temp k int 1 run scoreboard players get @s muerte.id
function muerte:ach/disc_get with storage muerte:temp
data modify storage muerte:temp d set string storage muerte:temp disc 21
function muerte:ach/disc_grant with storage muerte:temp
