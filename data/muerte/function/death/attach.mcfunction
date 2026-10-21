# @s = spectateur — vision 1re personne sur muerte.follow
# Si on est loin, /spectate ne fait qu'un suivi 3e personne : il faut tp d'abord.
# Sans cible suivable : verrouillage sur un point fixe (écran noir).

tag @s add muerte._spec
tag @a[tag=muerte._tgt] remove muerte._tgt
execute as @a[tag=muerte.alive,tag=!muerte.invisible] if score @s muerte.id = @a[tag=muerte._spec,limit=1] muerte.follow run tag @s add muerte._tgt

execute if entity @a[tag=muerte._tgt,limit=1] run function muerte:death/attach_living
execute unless entity @a[tag=muerte._tgt,limit=1] run function muerte:death/lock_no_target

tag @a[tag=muerte._tgt] remove muerte._tgt
tag @s remove muerte._spec
