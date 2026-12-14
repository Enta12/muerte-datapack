data modify storage muerte:zskin cur set from storage muerte:zskin rest[0]
function muerte:zskin/init_team with storage muerte:zskin cur
data remove storage muerte:zskin rest[0]
execute if data storage muerte:zskin rest[0] run function muerte:zskin/init_teams_one
