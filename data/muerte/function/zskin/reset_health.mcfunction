# Admin: back to normal zombie health for a skin. /function muerte:zskin/reset_health {id:"enta12"}
$data remove storage muerte:config zombie_skins[{id:"$(id)"}].health
$tellraw @s {"text":"[Muerte] $(id) : vie normale.","color":"green"}
