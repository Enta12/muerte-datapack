# @s = participant avec where >= 1 : distance et direction vers le Lieu de la Fin (bouton « Ou est-ce ? »)
scoreboard players set @s where 0
execute unless score $match muerte.state matches 2 run tellraw @s {"text":"[Muerte] Aucune partie en cours.","color":"red"}
execute unless score $match muerte.state matches 2 run return fail
execute unless score $revealed muerte.state matches 1 run tellraw @s {"text":"[Muerte] Le Lieu de la Fin n'est pas encore revele. / Not revealed yet.","color":"red"}
execute unless score $revealed muerte.state matches 1 run return fail
function muerte:endplace/where_dim with storage muerte:match endplace
