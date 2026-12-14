# Adds up the weights of the variants left in muerte:zskin rest.
data modify storage muerte:zskin cur set from storage muerte:zskin rest[0]
function muerte:zskin/weight with storage muerte:zskin cur
scoreboard players operation #total muerte.zskin += #w muerte.zskin
data remove storage muerte:zskin rest[0]
execute if data storage muerte:zskin rest[0] run function muerte:zskin/sum
