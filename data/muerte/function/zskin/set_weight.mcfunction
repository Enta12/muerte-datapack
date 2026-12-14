# Admin: relative odds of a skin among its player's own skins (default 1).
# /function muerte:zskin/set_weight {id:"enta12",weight:2}
$data modify storage muerte:config zombie_skins[{id:"$(id)"}].weight set value $(weight)
$tellraw @s {"text":"[Muerte] Poids de $(id) : $(weight).","color":"green"}
