# @s = joueur — exige le succes parent muerte:win (sinon ach/try refuse)
execute unless entity @s[advancements={muerte:win=true}] run return fail
return 1
