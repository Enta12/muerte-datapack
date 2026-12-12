# Te declare admin Muerte (tag muerte.admin) : tu recois les demandes de Succes a valider ([Valider] / [Refuser]).
# Usage (op) : /function muerte:admin/me      — retirer : /function muerte:admin/not_me
execute unless entity @s[type=player] run return fail
tag @s add muerte.admin
tellraw @s {"text":"[Muerte] Tu es admin : tu recevras les demandes de Succes (retirer : /function muerte:admin/not_me).","color":"green"}
