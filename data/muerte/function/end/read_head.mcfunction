# @s = item entity (tête de joueur fraîchement spawn) — lit le pseudo puis la supprime

data modify storage muerte:temp portrait set from entity @s Item.components."minecraft:profile".name
# Profil stocké comme simple chaîne
execute unless data storage muerte:temp portrait run data modify storage muerte:temp portrait set string entity @s Item.components."minecraft:profile"
kill @s
