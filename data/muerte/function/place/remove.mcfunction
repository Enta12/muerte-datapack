# Usage : /function muerte:place/remove {id:"temple"}  — retire le lieu et son Lieu de la Fin
$data remove storage muerte:places list[{id:"$(id)"}]
$data remove storage muerte:endplaces list[{id:"$(id)"}]
tellraw @s {"text":"[Muerte] Lieu retire (s'il existait).","color":"yellow"}
