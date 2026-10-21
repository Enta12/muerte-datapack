# @s = spectateur — si la cible n'est plus suivable, en choisit une autre

tag @s add muerte._spec
scoreboard players set #ok muerte.id 0
execute as @a[tag=muerte.alive,tag=!muerte.invisible] if score @s muerte.id = @a[tag=muerte._spec,limit=1] muerte.follow run scoreboard players set #ok muerte.id 1
tag @s remove muerte._spec
execute unless score #ok muerte.id matches 1 run function muerte:death/pick_target
