# macro : n, s, l — seulement si @s porte ce Pacte (cellule + serie) avec un autre etat que l
$execute unless items entity @s container.* minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b,muerte_cell:$(n),muerte_serial:$(s)}] unless items entity @s weapon.offhand minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b,muerte_cell:$(n),muerte_serial:$(s)}] run return 0
$execute if items entity @s container.* minecraft:echo_shard[minecraft:custom_data~{muerte_state:$(l)}] run return 0
$execute if items entity @s weapon.offhand minecraft:echo_shard[minecraft:custom_data~{muerte_state:$(l)}] run return 0
$clear @s minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b,muerte_cell:$(n),muerte_serial:$(s)}] 1
function muerte:pact/fill_state with storage muerte:temp sale
function muerte:shop/give with storage muerte:temp sale
playsound minecraft:entity.item.break player @s ~ ~ ~ 1 1
