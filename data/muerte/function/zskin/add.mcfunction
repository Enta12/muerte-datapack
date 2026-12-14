# Admin: register a skin. A player can have several (same player, different id).
# /function muerte:zskin/add {id:"enta12",player:"Enta12"}
#   id     lowercase letters, digits, _ ; must be unique ; it becomes the team muerte.zs_<id>
#   player player name whose deaths on the island raise the odds of this skin
# The zombie keeps normal zombie health. Optional extras:
#   /function muerte:zskin/set_weight {id:"enta12",weight:2}   relative odds among that player's skins (default 1)
#   /function muerte:zskin/set_health {id:"enta12",health:100} boss health (default: normal zombie health)
# The texture itself is declared in the resource pack (coins-texture, tools/add_zombie_skin.py).
$team add muerte.zs_$(id)
$data remove storage muerte:config zombie_skins[{id:"$(id)"}]
$data modify storage muerte:config zombie_skins append value {id:"$(id)",player:"$(player)",weight:1}
$tellraw @s {"text":"[Muerte] Skin de zombie enregistre : $(id) ($(player))","color":"green"}
