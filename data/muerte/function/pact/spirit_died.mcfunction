# @s = esprit qui meurt a nouveau : la tete est detruite, il devient spectateur normal
tag @s remove muerte.spirit
scoreboard players set @s muerte.target 0
execute at @s run kill @e[type=minecraft:item,distance=..4,nbt={Item:{id:"minecraft:wither_skeleton_skull"}}]
