# @s = spectateur — recolle la caméra sur muerte.follow

tag @s add muerte._spec
tag @a[tag=muerte._tgt] remove muerte._tgt
execute as @a[tag=muerte.alive,tag=!muerte.invisible] if score @s muerte.id = @a[tag=muerte._spec,limit=1] muerte.follow run tag @s add muerte._tgt
execute if entity @a[tag=muerte._tgt,limit=1] run spectate @a[tag=muerte._tgt,limit=1] @s
tag @a[tag=muerte._tgt] remove muerte._tgt
tag @s remove muerte._spec
