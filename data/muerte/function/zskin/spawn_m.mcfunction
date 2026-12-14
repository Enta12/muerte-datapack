# Macro : $(texture) $(model) $(health) d'une variante de muerte:config zombie_skins.
$attribute @s minecraft:max_health base set $(health)
$data modify entity @s Health set value $(health)f
# Equipement propre a la variante : {mainhand:{id:"iron_sword",count:1},head:{...}} (comme le champ equipment)
$summon minecraft:mannequin ~ ~ ~ {Tags:["muerte.zskin_m","muerte.zskin_new"],profile:{texture:"$(texture)",model:"$(model)"},hide_description:1b,immovable:1b,Invulnerable:1b,NoGravity:1b,Silent:1b}
scoreboard players operation @e[type=minecraft:mannequin,tag=muerte.zskin_new,limit=1] muerte.zskin = @s muerte.zskin
team join muerte.zskin @e[type=minecraft:mannequin,tag=muerte.zskin_new,limit=1]
tag @e[type=minecraft:mannequin,tag=muerte.zskin_new] remove muerte.zskin_new
execute if data storage muerte:zskin v.equipment run data modify entity @s equipment merge from storage muerte:zskin v.equipment
# Zombie et mannequin dans une equipe sans collision
team join muerte.zskin @s
