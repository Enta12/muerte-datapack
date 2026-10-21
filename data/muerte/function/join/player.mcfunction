# @s = joueur a inscrire — $(color) = hex RRGGBB sans #

execute if entity @s[tag=muerte.participant] run tellraw @s [{text:"[Muerte] ",color:"yellow"},{text:"Tu es deja inscrit a la partie.",color:"yellow"}]
execute if entity @s[tag=muerte.participant] run return fail

tag @s add muerte.participant
scoreboard players add $count muerte.participants 1
function muerte:death/assign_id
scoreboard players operation @s muerte.meta = $epoch muerte.meta

$data modify storage muerte:temp color set value "$(color)"
execute store result storage muerte:temp id int 1 run scoreboard players get @s muerte.id
function muerte:color/store with storage muerte:temp

# Locator bar d'abord (critique), tab ensuite
function muerte:color/locator with storage muerte:temp
function muerte:color/tab with storage muerte:temp

tellraw @s [{text:"[Muerte] ",color:"yellow"},{text:"Tu es inscrit a la partie.",color:"yellow"}]
tag @s add muerte._joiner
function muerte:join/announce with storage muerte:temp
tag @s remove muerte._joiner
