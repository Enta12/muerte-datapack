# macro : n, s — #ok = nombre de Pactes valides (cellule + serie) dans l'inventaire de @s
$execute store result score #ok muerte.cell run clear @s minecraft:echo_shard[minecraft:custom_data~{muerte_pact:1b,muerte_cell:$(n),muerte_serial:$(s)}] 0
