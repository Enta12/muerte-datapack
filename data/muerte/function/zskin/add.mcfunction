# Admin: register a skin. A player can have several (same player, different id).
# /function muerte:zskin/add {id:"enta12",player:"Enta12",weight:1,health:100}
#   id     lowercase letters, digits, _ ; must be unique ; it becomes the team muerte.zs_<id>
#   player player name whose deaths on the island raise the odds of this skin
#   weight relative weight among that player's own skins
#   health max health of the zombie
# The texture itself is declared in the resource pack (coins-texture, tools/add_zombie_skin.py).
$team add muerte.zs_$(id)
$data remove storage muerte:config zombie_skins[{id:"$(id)"}]
$data modify storage muerte:config zombie_skins append value {id:"$(id)",player:"$(player)",weight:$(weight),health:$(health)}
$tellraw @s {"text":"[Muerte] Skin de zombie enregistre : $(id) ($(player))","color":"green"}
