# @s = participant qui devient non suivable

tag @s add muerte.invisible
tellraw @s {"text":"Tu n'es plus suivable.","color":"gray"}

# Spectateurs qui le suivaient → autre vivant + message
tag @s add muerte._inv_src
execute as @a[tag=muerte.dead] if score @s muerte.follow = @a[tag=muerte._inv_src,limit=1] muerte.id run function muerte:invisible/reassign_follower
tag @s remove muerte._inv_src
