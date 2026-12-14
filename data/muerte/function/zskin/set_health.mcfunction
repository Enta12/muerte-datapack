# Admin: optional boss health for a skin (default: normal zombie health, nothing is set).
# /function muerte:zskin/set_health {id:"enta12",health:100}   |   reset: /function muerte:zskin/reset_health {id:"enta12"}
$data modify storage muerte:config zombie_skins[{id:"$(id)"}].health set value $(health)
$tellraw @s {"text":"[Muerte] Vie de $(id) : $(health).","color":"green"}
