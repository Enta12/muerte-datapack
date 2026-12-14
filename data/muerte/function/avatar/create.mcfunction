# @s = buyer (at @s). Macro: $(player) of the skin. Places the avatar: invulnerable and without AI
# in the Hub (so it cannot attack), but it picks up dropped gear.
$summon minecraft:zombie ~ ~ ~ {Tags:["muerte.avatar","muerte.zrolled","muerte._new"],NoAI:1b,Invulnerable:1b,CanPickUpLoot:1b,PersistenceRequired:1b,CustomNameVisible:1b,CustomName:{text:"Avatar de $(player)",color:"light_purple"}}
execute as @e[type=minecraft:zombie,tag=muerte._new,limit=1] at @s run function muerte:avatar/setup
