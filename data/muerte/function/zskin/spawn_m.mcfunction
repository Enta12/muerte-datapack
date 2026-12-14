# Macro: $(id) $(health) of a variant in muerte:config zombie_skins.
$team join muerte.zs_$(id) @s
$attribute @s minecraft:max_health base set $(health)
$data modify entity @s Health set value $(health)f
# Variant gear, same format as the entity "equipment" field: {mainhand:{id:"iron_sword",count:1},head:{...}}
execute if data storage muerte:zskin v.equipment run data modify entity @s equipment merge from storage muerte:zskin v.equipment
