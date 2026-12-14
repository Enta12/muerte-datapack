# @s = joueur avec claim >= 1 : 1 = menu, 2 = Architecte, 4 = Guilde, 5 = Piege maison, 6 = Piegeur (3 : ancien Avatar, maintenant automatique) (valides par un admin)
scoreboard players operation #v muerte.coli = @s claim
scoreboard players set @s claim 0
execute if score #v muerte.coli matches 1 run function muerte:ach/claim_menu
execute if score #v muerte.coli matches 2 run function muerte:ach/claim_req {ach:"house",label:"Architecte (maison construite)"}
execute if score #v muerte.coli matches 4 run function muerte:ach/claim_req {ach:"guild",label:"Guilde (alliance formee)"}
execute if score #v muerte.coli matches 5 run function muerte:ach/claim_req {ach:"own_trap",label:"Piege maison (mort dans ton propre piege)"}
execute if score #v muerte.coli matches 6 run function muerte:ach/claim_req {ach:"trap",label:"Piegeur (point pris sur une mort-piege)"}
