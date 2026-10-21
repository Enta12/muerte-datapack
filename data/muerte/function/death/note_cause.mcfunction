# Dernier type de dégât reçu (pour l'annonce de mort indirecte)
# 1 = chute, 2 = lave, 3 = feu, 4 = piège / autre

scoreboard players set @s muerte.cause 4
execute if entity @s[advancements={muerte:detect_cause={fall=true}}] run scoreboard players set @s muerte.cause 1
execute if entity @s[advancements={muerte:detect_cause={fire=true}}] run scoreboard players set @s muerte.cause 3
# Lave après feu : la lave matche souvent aussi is_fire
execute if entity @s[advancements={muerte:detect_cause={lava=true}}] run scoreboard players set @s muerte.cause 2
advancement revoke @s only muerte:detect_cause
