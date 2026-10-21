# @s = mort reclaimable

execute if score @s muerte.slot < #min muerte.slot run scoreboard players operation #min muerte.slot = @s muerte.slot
