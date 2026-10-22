# 1 pièce par kill pour chaque participant (portrait dans muerte:reward)

execute as @a[tag=muerte.participant,scores={muerte.kills=1..}] run function muerte:end/reward_one
