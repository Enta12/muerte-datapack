# @s = participant mort cette tick sans tueur joueur (at @s). Tue par un Avatar proche ?
# Le kill va au proprietaire (muerte.pk +1 : kill/direct fait le reste) ; la victime obtient le Succes.
execute unless entity @e[type=minecraft:zombie,tag=muerte.avatar,distance=..6] run return fail
execute as @e[type=minecraft:zombie,tag=muerte.avatar,distance=..6,limit=1,sort=nearest] run scoreboard players operation #o muerte.zskin = @s muerte.owner
execute if score @s muerte.avatar = #o muerte.zskin run return fail
function muerte:ach/try {id:"avatar"}
execute as @a[tag=muerte.participant,tag=muerte.alive,tag=!muerte.duelist] if score @s muerte.avatar = #o muerte.zskin run scoreboard players add @s muerte.pk 1
