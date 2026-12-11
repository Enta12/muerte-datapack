# Usage : /function muerte:cell/clear {id:1}
$scoreboard players set #c$(id) muerte.cell 0
$data remove storage muerte:cells c$(id)
$tellraw @s {"text":"[Muerte] Cellule $(id) supprimee.","color":"yellow"}
