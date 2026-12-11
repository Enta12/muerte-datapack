# @s = joueur — exige le succes parent muerte:resurrect (sinon ach/try refuse)
execute unless entity @s[advancements={muerte:resurrect=true}] run return fail
return 1
