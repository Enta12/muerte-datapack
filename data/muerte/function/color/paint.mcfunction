# API externe (entre inscription et start) :
#   /execute as <joueur> run function muerte:color/paint {color:"gold"}
# Couleurs : yellow, gold, aqua, green, red, light_purple, blue, white

$data modify storage muerte:color name set value "$(color)"
scoreboard players set @s muerte.hue -1
execute if data storage muerte:color {name:"yellow"} run scoreboard players set @s muerte.hue 0
execute if data storage muerte:color {name:"gold"} run scoreboard players set @s muerte.hue 1
execute if data storage muerte:color {name:"aqua"} run scoreboard players set @s muerte.hue 2
execute if data storage muerte:color {name:"green"} run scoreboard players set @s muerte.hue 3
execute if data storage muerte:color {name:"red"} run scoreboard players set @s muerte.hue 4
execute if data storage muerte:color {name:"light_purple"} run scoreboard players set @s muerte.hue 5
execute if data storage muerte:color {name:"blue"} run scoreboard players set @s muerte.hue 6
execute if data storage muerte:color {name:"white"} run scoreboard players set @s muerte.hue 7
function muerte:color/apply
