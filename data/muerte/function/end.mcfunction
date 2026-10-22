# Fin de partie — gagnant = joueur en survie qui déclenche (bloc de commande / bouton)
# Usage CB : execute as @p[gamemode=survival,tag=muerte.participant] run function muerte:end
# @s = gagnant
# Les refus sont affichés à tout le monde (sinon invisibles si @s n'est pas celui qui regarde le log)

execute unless score $match muerte.state matches 2 run tellraw @a {"text":"[Muerte] Fin refusee : aucune partie en cours.","color":"red"}
execute unless score $match muerte.state matches 2 run return fail

execute unless entity @s[type=player] run tellraw @a {"text":"[Muerte] Fin refusee : l'executant n'est pas un joueur (utilise execute as @p[...]).","color":"red"}
execute unless entity @s[type=player] run return fail

execute unless entity @s[tag=muerte.participant] run tellraw @a [{"text":"[Muerte] Fin refusee : ","color":"red"},{"selector":"@s"},{"text":" n'est pas participant.","color":"red"}]
execute unless entity @s[tag=muerte.participant] run return fail

execute unless entity @s[gamemode=survival] run tellraw @a [{"text":"[Muerte] Fin refusee : ","color":"red"},{"selector":"@s"},{"text":" doit etre en survie.","color":"red"}]
execute unless entity @s[gamemode=survival] run return fail

# Il ne doit rester qu'un seul participant en vie (le gagnant)
function muerte:death/count_alive
execute if score $alive muerte.participants matches 2.. run tellraw @a [{"text":"[Muerte] Fin refusee : il reste ","color":"red"},{"score":{"name":"$alive","objective":"muerte.participants"},"color":"white"},{"text":" participants en vie.","color":"red"}]
execute if score $alive muerte.participants matches 2.. run return fail

function muerte:end/go
