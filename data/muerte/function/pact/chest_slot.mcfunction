# macro : i — remplace par un sceau brise le Pacte de cet emplacement s'il est perime
$execute unless items block ~ ~ ~ container.$(i) minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b}] run return 0
$data modify storage muerte:temp ci set from block ~ ~ ~ Items[{Slot:$(i)b}].components."minecraft:custom_data"
execute store result score #sx muerte.cell run data get storage muerte:temp ci.muerte_serial
$data modify storage muerte:temp ci.i set value $(i)
data modify storage muerte:temp ci.n set from storage muerte:temp ci.muerte_cell
function muerte:pact/chest_check with storage muerte:temp ci
