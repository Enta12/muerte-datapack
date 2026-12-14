# Macro : $(id) $(health) d'une variante de muerte:config zombie_skins.
$team join muerte.zs_$(id) @s
$attribute @s minecraft:max_health base set $(health)
$data modify entity @s Health set value $(health)f
# Equipement propre a la variante : {mainhand:{id:"iron_sword",count:1},head:{...}} (comme le champ equipment)
execute if data storage muerte:zskin v.equipment run data modify entity @s equipment merge from storage muerte:zskin v.equipment
# Zombie et mannequin dans une equipe sans collision
team join muerte.zskin @s
