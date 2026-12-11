#!/usr/bin/env python3
"""Génère data/muerte/advancement/*.json (succès natifs) à partir de la liste ci-dessous.

Usage : python3 tools/gen_advancements.py
Chaque succès est un critère `impossible` : seul le datapack l'accorde (advancement grant).
La récompense (pièces netherite) est la fonction muerte:ach/coins_<tier>.
"""
import json, os

OUT = os.path.join(os.path.dirname(__file__), '..', 'data', 'muerte', 'advancement')
FRAME = {1: 'task', 2: 'goal', 3: 'challenge', 4: 'challenge'}

# (id, titre, description, icône, pièces, secret)
A = [
 # Base
 ('mortnee', 'Mort-née', 'Mourir dans les 3 premières minutes', 'minecraft:skeleton_skull', 1, False),
 ('join', "Bienvenue sur l'île", 'Participer à une partie', 'minecraft:oak_boat', 1, False),
 ('win', 'Survivant', 'Gagner une partie', 'minecraft:golden_apple', 3, False),
 ('trap', 'Piégeur', 'Prendre un point sur une mort-piège', 'minecraft:tripwire_hook', 2, False),
 ('potion', 'Alchimiste', 'Tuer un joueur avec une potion', 'minecraft:splash_potion', 2, False),
 ('house', 'Architecte', 'Construire une maison (à réclamer)', 'minecraft:oak_door', 2, False),
 ('naked', 'À poil', 'Gagner sans jamais porter d\'armure', 'minecraft:leather_chestplate', 4, False),
 # Armes
 ('w_mace', 'Masse d\'armes', 'Tuer un joueur à la masse', 'minecraft:mace', 3, False),
 ('w_trident', 'Poséidon', 'Tuer un joueur au trident', 'minecraft:trident', 2, False),
 ('w_bow', 'Robin des îles', 'Tuer un joueur à l\'arc', 'minecraft:bow', 2, False),
 ('w_crossbow', 'Arbalétrier', 'Tuer un joueur à l\'arbalète', 'minecraft:crossbow', 2, False),
 ('w_firework', "Feu d'artifice", 'Tuer un joueur avec une arbalète chargée de fusée', 'minecraft:firework_rocket', 2, False),
 ('w_axe', 'Bûcheron', 'Tuer un joueur à la hache', 'minecraft:iron_axe', 2, False),
 ('w_sword', 'Bretteur', "Tuer un joueur à l'épée", 'minecraft:iron_sword', 2, False),
 ('w_fist', 'Poings nus', 'Tuer un joueur à mains nues', 'minecraft:leather', 3, False),
 ('w_lance', 'Lancier', 'Tuer un joueur à la lance', 'minecraft:iron_spear', 2, False),
 ('w_wolf', 'Meute', 'Prendre un point sur une mort où ton loup rôdait', 'minecraft:bone', 2, False),
 ('w_tnt', 'Dynamiteur', 'Prendre un point sur une mort par explosion', 'minecraft:tnt', 2, False),
 # Victoires et exploits
 ('w_netherite', 'Netherite', 'Gagner en portant une pièce d\'armure en netherite', 'minecraft:netherite_chestplate', 4, False),
 ('w_halfheart', '0,5 cœur', 'Gagner avec un demi-cœur', 'minecraft:red_dye', 4, False),
 ('speedrun', 'Speedrun', 'Gagner en moins de 20 minutes', 'minecraft:clock', 3, False),
 ('gladiator', 'Gladiateur', 'Gagner le duel du Colisée', 'minecraft:iron_sword', 3, False),
 ('endplace_win', 'La Fin justifie les moyens', 'Gagner en atteignant le Lieu de la Fin', 'minecraft:ender_eye', 3, False),
 ('firstblood', 'Premier sang', 'Faire le premier kill de la partie', 'minecraft:redstone', 1, False),
 ('marathon', 'Marathonien', 'Être encore en vie quand le temps est écoulé', 'minecraft:leather_boots', 2, False),
 ('vengeful', 'Esprit vengeur', 'Tuer ta cible en tant qu\'Esprit', 'minecraft:wither_skeleton_skull', 2, False),
 ('resurrect', 'Résurrection', 'Revenir en Esprit grâce à un Pacte', 'minecraft:totem_of_undying', 2, False),
 ('publicenemy', 'Ennemi public', 'Prendre 3 points de morts indirectes dans une partie', 'minecraft:crossbow', 2, False),
 # Manuels
 ('avatar', 'Avatar', "Se faire tuer par un avatar (à réclamer)", 'minecraft:zombie_head', 3, False),
 ('guild', 'Guilde', 'Former une guilde (à réclamer)', 'minecraft:white_banner', 3, False),
 # Secrets
 ('revenant', 'Revenant vainqueur', 'Gagner après être revenu en Esprit', 'minecraft:soul_lantern', 4, True),
 ('exterminator', 'Exterminateur', 'Gagner en ayant tué tous les autres participants', 'minecraft:netherite_sword', 4, True),
 ('kamikaze', 'Kamikaze', 'Mourir en même temps que ton adversaire', 'minecraft:tnt_minecart', 3, True),
 ('pacifist', 'Pacifiste', 'Gagner sans aucun kill', 'minecraft:white_tulip', 4, True),
 ('brumeux', 'Brumeux', 'Revenir sur l\'île après plus de 10 s dans la Brume', 'minecraft:soul_sand', 2, True),
 ('lastlaugh', 'Le dernier rire', 'Tuer un joueur avec ton dernier demi-cœur', 'minecraft:poppy', 3, True),
 ('own_trap', 'Piège maison', 'Mourir dans ton propre piège', 'minecraft:dispenser', 2, True),
 ('odd_cactus', 'Câlin', 'Mourir piqué par un cactus', 'minecraft:cactus', 1, True),
 ('odd_berry', 'Baies amères', 'Mourir dans un buisson de baies', 'minecraft:sweet_berries', 1, True),
 ('odd_magma', 'Le sol est de la lave', 'Mourir sur un bloc de magma', 'minecraft:magma_block', 1, True),
 ('odd_campfire', 'Bien cuit', 'Mourir sur un feu de camp', 'minecraft:campfire', 1, True),
 ('odd_freeze', 'Congelé', 'Mourir de froid', 'minecraft:powder_snow_bucket', 1, True),
 ('odd_misc', 'Mort ridicule', 'Mourir foudroyé, dans le vide, étouffé ou de faim', 'minecraft:bone_meal', 2, True),
]

DISCS = ['13','cat','blocks','chirp','far','mall','mellohi','stal','strad','ward','11','wait','otherside','5','pigstep','relic','creator','creator_music_box','precipice']
for d in DISCS:
    A.append(('disc_' + d, 'Disque ' + d.replace('_', ' '), 'Jouer ce disque pendant une partie', 'minecraft:music_disc_' + d, 1, False))

os.makedirs(OUT, exist_ok=True)
for f in os.listdir(OUT):
    if f.endswith('.json'):
        os.remove(os.path.join(OUT, f))

root = {
    'display': {
        'icon': {'id': 'minecraft:wither_skeleton_skull'},
        'title': {'text': "Île de la Muerte"},
        'description': {'text': 'Les succès de la partie'},
        'background': 'minecraft:gui/advancements/backgrounds/adventure',
        'show_toast': False, 'announce_to_chat': False, 'hidden': False,
    },
    'criteria': {'start': {'trigger': 'minecraft:tick'}},
}
json.dump(root, open(os.path.join(OUT, 'root.json'), 'w'), ensure_ascii=False, indent=2)

for (i, title, desc, icon, tier, secret) in A:
    adv = {
        'parent': 'muerte:root',
        'display': {
            'icon': {'id': icon},
            'title': {'text': title},
            'description': {'text': desc},
            'frame': FRAME[tier],
            'show_toast': True,
            'announce_to_chat': True,
            'hidden': secret,
        },
        'criteria': {'done': {'trigger': 'minecraft:impossible'}},
        'rewards': {'function': 'muerte:ach/coins_%d' % tier},
    }
    json.dump(adv, open(os.path.join(OUT, i + '.json'), 'w'), ensure_ascii=False, indent=2)
print(len(A), 'succès générés')
