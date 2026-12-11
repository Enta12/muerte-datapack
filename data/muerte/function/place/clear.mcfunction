# Retire tous les lieux (et leurs Lieux de la Fin ; les Lieux de la Fin poses par endplace/add restent)
data modify storage muerte:temp ids set from storage muerte:places list
function muerte:place/clear_next
data modify storage muerte:places list set value []
tellraw @s {"text":"[Muerte] Tous les lieux ont ete retires.","color":"yellow"}
