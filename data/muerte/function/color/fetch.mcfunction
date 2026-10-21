# $(id) — charge la couleur dans muerte:temp.color (defaut jaune bossbar)

data modify storage muerte:temp color set value "FFFF55"
$data modify storage muerte:temp color set from storage muerte:hues.c$(id)
