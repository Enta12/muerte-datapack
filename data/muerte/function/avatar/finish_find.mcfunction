data modify storage muerte:zskin cur set from storage muerte:zskin rest[0]
function muerte:avatar/finish_match with storage muerte:zskin cur
data remove storage muerte:zskin rest[0]
execute unless data storage muerte:zskin v if data storage muerte:zskin rest[0] run function muerte:avatar/finish_find
