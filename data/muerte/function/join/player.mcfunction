# @s = joueur a inscrire — $(color) = hex (avec ou sans #)
# Deja inscrit : on remet quand meme la couleur (locator + tab)

scoreboard players set #new muerte.id 0
execute unless entity @s[tag=muerte.participant] run scoreboard players set #new muerte.id 1
execute if score #new muerte.id matches 1 run tag @s add muerte.participant
execute if score #new muerte.id matches 1 run scoreboard players add $count muerte.participants 1
execute unless score @s muerte.id matches 1.. run function muerte:death/assign_id
scoreboard players operation @s muerte.meta = $epoch muerte.meta

# Couleur : retire un # eventuel, stocke, applique
$data modify storage muerte:temp color set value "$(color)"
data modify storage muerte:temp first set string storage muerte:temp color 0 1
execute if data storage muerte:temp {first:"#"} run data modify storage muerte:temp color set string storage muerte:temp color 1
execute store result storage muerte:temp id int 1 run scoreboard players get @s muerte.id
function muerte:color/store with storage muerte:temp
function muerte:color/locator with storage muerte:temp
function muerte:color/tab with storage muerte:temp

# Retour visible
execute if score #new muerte.id matches 1 run tellraw @s [{text:"[Muerte] ",color:"yellow"},{text:"Tu es inscrit a la partie.",color:"yellow"}]
execute if score #new muerte.id matches 0 run tellraw @s [{text:"[Muerte] ",color:"yellow"},{text:"Deja inscrit — couleur mise a jour.",color:"yellow"}]
function muerte:join/feedback with storage muerte:temp

tag @s add muerte._joiner
execute if score #new muerte.id matches 1 run function muerte:join/announce with storage muerte:temp
tag @s remove muerte._joiner
