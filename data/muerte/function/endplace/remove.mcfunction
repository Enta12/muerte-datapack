# Usage : /function muerte:endplace/remove {index:0}   (voir endplace/list)
$data remove storage muerte:endplaces list[$(index)]
tellraw @s {"text":"[Muerte] Lieu de la Fin retire (si l'index existait).","color":"yellow"}
