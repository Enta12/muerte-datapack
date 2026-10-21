# @s = mort en spectateur — cycle, recolle, barre d'action

function muerte:death/ensure_target

# Accroupissement : front montant → vivant suivant
# (Shift quitte aussi le /spectate : on ne recolle pas tant que Shift est tenu)
execute if score @s muerte.sneak matches 1.. unless score @s muerte.sneak_was matches 1 run function muerte:death/cycle
execute if score @s muerte.sneak matches 1.. run scoreboard players set @s muerte.sneak_was 1
execute if score @s muerte.sneak matches 0 run scoreboard players set @s muerte.sneak_was 0

# Délai après un cycle / pendant Shift : sinon la caméra reste libre au niveau du joueur
execute if score @s muerte.attach_cd matches 1.. run scoreboard players remove @s muerte.attach_cd 1
execute if score @s muerte.sneak matches 0 unless score @s muerte.attach_cd matches 1.. run function muerte:death/attach

scoreboard players set @s muerte.sneak 0

# Barre d'action : qui il suit + vivants restants
function muerte:death/count_alive
tag @s add muerte._spec
tag @a[tag=muerte._tgt] remove muerte._tgt
execute as @a[tag=muerte.alive,tag=!muerte.invisible] if score @s muerte.id = @a[tag=muerte._spec,limit=1] muerte.follow run tag @s add muerte._tgt
execute if entity @a[tag=muerte._tgt,limit=1] run title @s actionbar [{"text":"Suivi : ","color":"gray"},{"selector":"@a[tag=muerte._tgt,limit=1]","color":"white"},{"text":" — ","color":"dark_gray"},{"score":{"name":"$alive","objective":"muerte.participants"},"color":"yellow"},{"text":" vivant(s)","color":"gray"}]
execute unless entity @a[tag=muerte._tgt,limit=1] run title @s actionbar [{"text":"Aucun joueur suivable — ","color":"red"},{"score":{"name":"$alive","objective":"muerte.participants"},"color":"yellow"},{"text":" vivant(s)","color":"gray"}]
tag @a[tag=muerte._tgt] remove muerte._tgt
tag @s remove muerte._spec
