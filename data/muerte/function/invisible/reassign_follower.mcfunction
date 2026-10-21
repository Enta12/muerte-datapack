# @s = spectateur qui suivait le joueur devenu invisible

function muerte:death/pick_target
function muerte:death/attach

tag @s add muerte._spec
tag @a[tag=muerte._tgt] remove muerte._tgt
execute as @a[tag=muerte.alive,tag=!muerte.invisible] if score @s muerte.id = @a[tag=muerte._spec,limit=1] muerte.follow run tag @s add muerte._tgt
execute if entity @a[tag=muerte._tgt,limit=1] run tellraw @s [{"text":"Cible indisponible — tu suis maintenant ","color":"gray"},{"selector":"@a[tag=muerte._tgt,limit=1]","color":"white"},{"text":".","color":"gray"}]
execute unless entity @a[tag=muerte._tgt,limit=1] run tellraw @s {"text":"Cible indisponible — aucun joueur suivable.","color":"red"}
tag @a[tag=muerte._tgt] remove muerte._tgt
tag @s remove muerte._spec
