execute unless data storage muerte:temp scan[0] run return 0
data modify storage muerte:temp pl set from storage muerte:temp scan[0]
function muerte:place/scan_one with storage muerte:temp pl
data remove storage muerte:temp scan[0]
function muerte:place/scan_next
