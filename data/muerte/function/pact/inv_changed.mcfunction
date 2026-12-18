# Reward of the hidden advancement muerte:internal_pact_inv: fires when a Pacte enters/changes in the inventory.
# Tags the player as a holder (only holders pay for the per-tick Pacte checks) and refreshes the seal once.
advancement revoke @s only muerte:internal_pact_inv
tag @s add muerte.pactholder
function muerte:pact/refresh
