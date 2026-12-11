# Macro : id (temple, tomb, tower, catacomb, station_<couleur>) — @s = joueur, op
# Enregistre le lieu a la position de l'executant, remplace un lieu de meme id, et l'ajoute aux Lieux de la Fin.
# Config : survit a cleanup / fin de partie. Preferer les raccourcis muerte:place/at_<id>.

execute unless entity @s[type=player] run tellraw @a {"text":"[Muerte] Lieu refuse : l'executant n'est pas un joueur (utilise execute as @p run function ...).","color":"red"}
execute unless entity @s[type=player] run return fail

$data remove storage muerte:places list[{id:"$(id)"}]
$data remove storage muerte:endplaces list[{id:"$(id)"}]
execute unless data storage muerte:places list run data modify storage muerte:places list set value []
execute unless data storage muerte:endplaces list run data modify storage muerte:endplaces list set value []
data modify storage muerte:temp pl set value {}
$data modify storage muerte:temp pl.id set value "$(id)"
data modify storage muerte:temp pl.dim set from entity @s Dimension
data modify storage muerte:temp pl.x set from entity @s Pos[0]
data modify storage muerte:temp pl.y set from entity @s Pos[1]
data modify storage muerte:temp pl.z set from entity @s Pos[2]
function muerte:place/name
data modify storage muerte:places list append from storage muerte:temp pl
data modify storage muerte:endplaces list append from storage muerte:temp pl
$tellraw @s [{"text":"[Muerte] Lieu enregistre : ","color":"green"},{"text":"$(id)","color":"white"},{"text":" (aussi Lieu de la Fin).","color":"green"}]
