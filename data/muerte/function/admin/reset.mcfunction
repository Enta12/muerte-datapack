# Admin : remettre la partie a zero (en cours, en pause ou test). Garde la config,
# les Succes, les pieces en attente et les series de victoires.
# Usage : /function muerte:admin/reset
function muerte:cleanup/run
tellraw @a {"text":"[Muerte] Partie remise a zero par un admin.","color":"green"}
