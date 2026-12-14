# On load: makes sure every registered skin has its team (recursive over muerte:zskin rest).
data modify storage muerte:zskin rest set from storage muerte:config zombie_skins
execute if data storage muerte:zskin rest[0] run function muerte:zskin/init_teams_one
