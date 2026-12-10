# @s = joueur avec claim >= 1 : demande de Succes manuel (Architecte), validee par un admin
scoreboard players set @s claim 0

execute if score @s muerte.a_house matches 1.. run tellraw @s {"text":"[Succes] Tu as deja obtenu Architecte.","color":"red"}
execute if score @s muerte.a_house matches 1.. run return fail
execute if entity @s[tag=muerte.claim_pending] run tellraw @s {"text":"[Succes] Ta demande est deja en attente.","color":"yellow"}
execute if entity @s[tag=muerte.claim_pending] run return fail
execute unless entity @a[tag=muerte.admin] run tellraw @s {"text":"[Succes] Aucun admin en ligne : reessaie plus tard.","color":"red"}
execute unless entity @a[tag=muerte.admin] run return fail

execute unless score @s muerte.id matches 1.. run function muerte:death/assign_id
tag @s add muerte.claim_pending
tag @s add muerte._claimant
execute store result storage muerte:temp id int 1 run scoreboard players get @s muerte.id
function muerte:ach/claim_notify with storage muerte:temp
tag @s remove muerte._claimant
tellraw @s {"text":"[Succes] Demande envoyee aux admins.","color":"green"}
