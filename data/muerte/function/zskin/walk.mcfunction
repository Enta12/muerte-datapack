# Walks muerte:zskin rest and stops on the variant that contains the draw (#r).
data modify storage muerte:zskin cur set from storage muerte:zskin rest[0]
function muerte:zskin/weight with storage muerte:zskin cur
execute if score #r muerte.zskin < #w muerte.zskin run return run data modify storage muerte:zskin v set from storage muerte:zskin cur
scoreboard players operation #r muerte.zskin -= #w muerte.zskin
data remove storage muerte:zskin rest[0]
execute if data storage muerte:zskin rest[0] run function muerte:zskin/walk
