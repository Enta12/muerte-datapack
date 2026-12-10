# @s = demandeur
execute unless entity @s[tag=muerte.claim_pending] run return fail
tag @s remove muerte.claim_pending
tellraw @s {"text":"[Succes] Ta demande Architecte a ete refusee.","color":"red"}
tellraw @a[tag=muerte.admin] [{"text":"[Succes] Architecte refuse pour ","color":"red"},{"selector":"@s"}]
