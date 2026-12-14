# Sums the weights of the skins of muerte:zskin tgt.player.
data modify storage muerte:zskin e set from storage muerte:zskin all[0]
scoreboard players set #t muerte.zskin 0
function muerte:zskin/sumw_one with storage muerte:zskin tgt
scoreboard players operation #sumw muerte.zskin += #t muerte.zskin
data remove storage muerte:zskin all[0]
execute if data storage muerte:zskin all[0] run function muerte:zskin/sumw
