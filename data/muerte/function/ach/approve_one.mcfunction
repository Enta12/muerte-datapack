# @s = demandeur
execute unless entity @s[tag=muerte.claim_pending] run return fail
tag @s remove muerte.claim_pending
tellraw @a[tag=muerte.admin] [{"text":"[Succes] Architecte valide pour ","color":"green"},{"selector":"@s"}]
function muerte:ach/try {id:"house",name:"Architecte",coins:2}
