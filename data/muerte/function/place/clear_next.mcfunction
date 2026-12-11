execute unless data storage muerte:temp ids[0] run return 0
data modify storage muerte:temp pl set from storage muerte:temp ids[0]
function muerte:place/clear_one with storage muerte:temp pl
data remove storage muerte:temp ids[0]
function muerte:place/clear_next
