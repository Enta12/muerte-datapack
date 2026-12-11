# Au go : annonce les primes sur la tete des vainqueurs en serie (participants uniquement)
execute as @a[tag=muerte.participant,scores={muerte.wins=1..}] run function muerte:bounty/announce_one
