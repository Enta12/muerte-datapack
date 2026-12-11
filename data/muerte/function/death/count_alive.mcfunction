# Compte les vivants restants ($alive)

scoreboard players set $alive muerte.participants 0
execute as @a[tag=muerte.alive,tag=!muerte.spirit] run scoreboard players add $alive muerte.participants 1
