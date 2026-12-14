# Macro: $(id) of a variant in muerte:config zombie_skins.
$team join muerte.zs_$(id) @s
# Optional boss health: only when the variant has a health field
execute if data storage muerte:zskin v.health run function muerte:zskin/set_hp with storage muerte:zskin v
# Variant gear, same format as the entity "equipment" field: {mainhand:{id:"iron_sword",count:1},head:{...}}
execute if data storage muerte:zskin v.equipment run data modify entity @s equipment merge from storage muerte:zskin v.equipment
