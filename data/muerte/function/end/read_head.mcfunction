# @s = support temporaire portant la tete de joueur — lit le pseudo puis le supprime

data modify storage muerte:temp portrait set from entity @s equipment.mainhand.components."minecraft:profile".name
# Profil stocké comme simple chaîne
execute unless data storage muerte:temp portrait run data modify storage muerte:temp portrait set string entity @s equipment.mainhand.components."minecraft:profile"
kill @s
