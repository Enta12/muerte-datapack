# @s = participant avec une serie >= 1
scoreboard players operation #n muerte.wins = @s muerte.wins
execute if score #n muerte.wins > #cap muerte.wins run scoreboard players operation #n muerte.wins = #cap muerte.wins
scoreboard players set #b muerte.wins 1
function muerte:bounty/pow
tellraw @a[tag=muerte.participant] [{"text":"[Prime] ","color":"gold","bold":true},{"selector":"@s","color":"yellow"},{"text":" (serie : ","color":"gray"},{"score":{"name":"@s","objective":"muerte.wins"},"color":"white"},{"text":") vaut ","color":"gray"},{"score":{"name":"#b","objective":"muerte.wins"},"color":"gold","bold":true},{"text":" pieces de netherite ! / is worth ","color":"gray"},{"score":{"name":"#b","objective":"muerte.wins"},"color":"gold"},{"text":" netherite coins!","color":"gray"}]
