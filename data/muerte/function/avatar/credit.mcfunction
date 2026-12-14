# @s = participant who died this tick with no player killer (at @s). Killed by a nearby Avatar?
# The kill goes to the owner (muerte.pk +1: kill/direct does the rest); the victim gets the achievement.
execute unless entity @e[type=minecraft:zombie,tag=muerte.avatar,distance=..6] run return fail
execute as @e[type=minecraft:zombie,tag=muerte.avatar,distance=..6,limit=1,sort=nearest] run scoreboard players operation #o muerte.zskin = @s muerte.owner
execute if score @s muerte.avatar = #o muerte.zskin run return fail
function muerte:ach/try {id:"avatar"}
execute as @a[tag=muerte.participant,tag=muerte.alive,tag=!muerte.duelist] if score @s muerte.avatar = #o muerte.zskin run scoreboard players add @s muerte.pk 1
