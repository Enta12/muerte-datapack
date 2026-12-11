# Au start : tire un Lieu de la Fin au hasard parmi ceux enregistres (secret jusqu'a T-10 min)
data remove storage muerte:match endplace
execute store result score #n muerte.time run data get storage muerte:endplaces list
execute unless score #n muerte.time matches 1.. run return 0
scoreboard players remove #n muerte.time 1
execute store result storage muerte:temp max int 1 run scoreboard players get #n muerte.time
function muerte:endplace/pick_roll with storage muerte:temp
