# @s = mort non reclamee a temps

tag @s remove muerte.reclaimable
execute if entity @s[tag=muerte.pact_wait] run function muerte:pact/wasted
scoreboard players set @s muerte.reclaim_t 0
function muerte:color/to_temp
function muerte:reclaim/announce_expire with storage muerte:temp
