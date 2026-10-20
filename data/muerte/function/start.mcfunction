# Démarrer la partie (bloc de commande : /function muerte:start)

# Partie déjà lancée → refus
execute if score $match muerte.state matches 1.. run tellraw @a {"text":"La partie est déjà lancée.","color":"red"}
execute if score $match muerte.state matches 1.. run return fail

# Aucun inscrit → refus
execute unless entity @a[tag=muerte.participant] run tellraw @a {"text":"Aucun joueur inscrit. Impossible de démarrer.","color":"red"}
execute unless entity @a[tag=muerte.participant] run return fail

function muerte:start/begin
