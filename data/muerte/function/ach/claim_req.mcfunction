# @s = joueur — macro : ach, label
$execute if entity @s[advancements={muerte:$(ach)=true}] run tellraw @s {"text":"[Succes] Deja obtenu.","color":"red"}
$execute if entity @s[advancements={muerte:$(ach)=true}] run return fail
$execute if entity @s[tag=muerte.cp_$(ach)] run tellraw @s {"text":"[Succes] Ta demande est deja en attente.","color":"yellow"}
$execute if entity @s[tag=muerte.cp_$(ach)] run return fail
execute unless entity @a[tag=muerte.admin] run tellraw @s [{"text":"[Succes] Aucun admin en ligne pour valider. ","color":"red"},{"text":"Un op doit se declarer admin : /function muerte:admin/me (ou /tag <pseudo> add muerte.admin).","color":"gray"}]
execute unless entity @a[tag=muerte.admin] run return fail

execute unless score @s muerte.id matches 1.. run function muerte:death/assign_id
$tag @s add muerte.cp_$(ach)
tag @s add muerte._claimant
data modify storage muerte:temp claim set value {}
execute store result storage muerte:temp claim.id int 1 run scoreboard players get @s muerte.id
$data modify storage muerte:temp claim.ach set value "$(ach)"
$data modify storage muerte:temp claim.label set value "$(label)"
function muerte:ach/claim_notify with storage muerte:temp claim
tag @s remove muerte._claimant
tellraw @s {"text":"[Succes] Demande envoyee aux admins.","color":"green"}
