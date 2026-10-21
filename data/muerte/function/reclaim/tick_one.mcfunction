# @s = mort reclaimable — décompte 10 s

scoreboard players remove @s muerte.reclaim_t 1
execute if score @s muerte.reclaim_t matches ..0 run function muerte:reclaim/expire
