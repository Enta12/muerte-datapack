# macro : n, s
$execute if items entity @s weapon.* minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b,muerte_cell:$(n),muerte_serial:$(s)}] run scoreboard players set @s muerte.pact_cell $(n)
