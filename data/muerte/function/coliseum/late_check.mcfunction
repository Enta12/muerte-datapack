# @s = duelliste en attente (tag coli_wait) : teleporte seulement une fois respawn
# (vivant : plus de DeathTime ni de vie a 0). Sur l'ecran de mort, la tick de la mort a encore
# DeathTime 0 mais Health 0, d'ou les deux tests.
execute if data entity @s {Health:0.0f} run return 0
execute unless data entity @s {DeathTime:0s} run return 0
function muerte:coliseum/late_arrive
