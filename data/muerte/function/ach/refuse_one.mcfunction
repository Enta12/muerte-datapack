# @s = demandeur — macro : ach
$execute unless entity @s[tag=muerte.cp_$(ach)] run return fail
$tag @s remove muerte.cp_$(ach)
$tellraw @s {"text":"[Succes] Ta demande ($(ach)) a ete refusee.","color":"red"}
$tellraw @a[tag=muerte.admin] [{"text":"[Succes] Refuse pour ","color":"red"},{"selector":"@s"},{"text":" ($(ach))","color":"gray"}]
