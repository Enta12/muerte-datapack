# Affiche le prochain joueur encore dans muerte._recap (max kills)

execute unless entity @a[tag=muerte._recap] run return 0

scoreboard players set #max muerte.kills -2147483648
execute as @a[tag=muerte._recap] run scoreboard players operation #max muerte.kills > @s muerte.kills

tag @a remove muerte._cand
execute as @a[tag=muerte._recap] if score @s muerte.kills = #max muerte.kills run tag @s add muerte._cand
tag @a[tag=muerte._cand,limit=1] add muerte._line
tag @a[tag=muerte._cand] remove muerte._cand

execute as @a[tag=muerte._line,limit=1] run function muerte:end/recap_line
tag @a[tag=muerte._line] remove muerte._recap
tag @a[tag=muerte._line] remove muerte._line

function muerte:end/recap_next
