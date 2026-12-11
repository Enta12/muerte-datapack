# @s = joueur — exige le succes parent muerte:join (sinon ach/try refuse)
execute unless entity @s[advancements={muerte:join=true}] run return fail
return 1
