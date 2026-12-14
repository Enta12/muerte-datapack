# Admin: unregister a skin. /function muerte:zskin/remove {id:"enta12"}
$data remove storage muerte:config zombie_skins[{id:"$(id)"}]
$tellraw @s {"text":"[Muerte] Skin de zombie retire : $(id)","color":"yellow"}
