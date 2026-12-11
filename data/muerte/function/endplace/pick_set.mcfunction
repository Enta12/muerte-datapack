$data modify storage muerte:match endplace set from storage muerte:endplaces list[$(i)]
execute unless data storage muerte:match endplace.name_fr run data modify storage muerte:match endplace.name_fr set value "Lieu mysterieux"
execute unless data storage muerte:match endplace.name_en run data modify storage muerte:match endplace.name_en set value "Mystery place"
