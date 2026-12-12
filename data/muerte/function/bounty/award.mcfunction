# @s = tueur, #n muerte.wins = serie de la victime (>= 1), kill direct en partie.
# Le kill normal vaut deja 1 piece (muerte.kills) : on ajoute 2^min(serie, plafond) - 1 en muerte.bonus.
execute if score #n muerte.wins > #cap muerte.wins run scoreboard players operation #n muerte.wins = #cap muerte.wins
scoreboard players set #b muerte.wins 1
function muerte:bounty/pow
scoreboard players operation #total muerte.wins = #b muerte.wins
scoreboard players remove #b muerte.wins 1
scoreboard players operation @s muerte.bonus += #b muerte.wins
tag @s add muerte._bountier
tellraw @a[tag=muerte.participant] [{"text":"[Prime] ","color":"gold","bold":true},{"selector":"@a[tag=muerte._bountier,limit=1]","color":"yellow"},{"text":" a abattu un vainqueur en serie : ","color":"gray"},{"score":{"name":"#total","objective":"muerte.wins"},"color":"gold","bold":true},{"text":" pieces de netherite ! / killed a streak winner: ","color":"gray"},{"score":{"name":"#total","objective":"muerte.wins"},"color":"gold"},{"text":" netherite coins!","color":"gray"}]
execute at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1.5
tag @s remove muerte._bountier
