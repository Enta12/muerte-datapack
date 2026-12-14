# Macro: $(player) $(weight) of the current variant (muerte:zskin cur). Result in #w:
#   #w = (#base + deaths of the player; 1 for everyone while nobody has a death) * 1000 * weight / (sum of the weights of that player's skins)
# so a player with several skins is no more likely than one with a single skin.
scoreboard players set #d muerte.zskin 0
$execute if score $(player) muerte.zdeaths matches 0.. run scoreboard players operation #d muerte.zskin = $(player) muerte.zdeaths
scoreboard players operation #share muerte.zskin = #base muerte.zskin
scoreboard players operation #share muerte.zskin += #d muerte.zskin
# Nobody has any death yet: every player counts the same
execute if score #flat muerte.zskin matches 1 run scoreboard players set #share muerte.zskin 1
scoreboard players set #sumw muerte.zskin 0
data modify storage muerte:zskin tgt set value {}
data modify storage muerte:zskin tgt.player set from storage muerte:zskin cur.player
data modify storage muerte:zskin all set from storage muerte:config zombie_skins
execute if data storage muerte:zskin all[0] run function muerte:zskin/sumw
$scoreboard players set #w muerte.zskin $(weight)
scoreboard players operation #w muerte.zskin *= #share muerte.zskin
scoreboard players operation #w muerte.zskin *= #1000 muerte.zskin
execute if score #sumw muerte.zskin matches 0 run scoreboard players set #sumw muerte.zskin 1
scoreboard players operation #w muerte.zskin /= #sumw muerte.zskin
execute if score #w muerte.zskin matches ..0 run scoreboard players set #w muerte.zskin 1
