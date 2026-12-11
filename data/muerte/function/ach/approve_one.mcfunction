# @s = demandeur — macro : ach
$execute unless entity @s[tag=muerte.cp_$(ach)] run return fail
$tag @s remove muerte.cp_$(ach)
$execute unless function muerte:ach/gate/$(ach) run return fail
$advancement grant @s only muerte:$(ach)
$tellraw @a[tag=muerte.admin] [{"text":"[Succes] Valide pour ","color":"green"},{"selector":"@s"},{"text":" ($(ach))","color":"gray"}]
