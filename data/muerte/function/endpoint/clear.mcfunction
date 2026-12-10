# Supprime le point de teleportation de fin (plus aucun message au dernier vivant)
# Usage : /function muerte:endpoint/clear

data modify storage muerte:endpoint {} set value {}
tellraw @a[tag=muerte.participant] {"text":"[Muerte] Point de teleportation de fin supprime.","color":"yellow"}
