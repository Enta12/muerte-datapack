# @s = buyer. Walks the remaining skins looking for player == buyer's name.
data modify storage muerte:zskin cur set from storage muerte:zskin rest[0]
function muerte:avatar/match with storage muerte:zskin cur
data remove storage muerte:zskin rest[0]
execute unless data storage muerte:zskin av if data storage muerte:zskin rest[0] run function muerte:avatar/find
