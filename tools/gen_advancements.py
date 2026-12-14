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
 ('trap', 'Piégeur', 'Prendre un point sur une mort-piège (à réclamer)', 'minecraft:tripwire_hook', 2, False),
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
 ('avatar', 'Avatar', "Se faire tuer par l'avatar d'un autre joueur", 'minecraft:zombie_head', 3, False),
 ('guild', 'Guilde', 'Former une guilde (à réclamer)', 'minecraft:white_banner', 3, False),
 # Secrets
 ('revenant', 'Revenant vainqueur', 'Gagner après être revenu en Esprit', 'minecraft:soul_lantern', 4, True),
 ('exterminator', 'Exterminateur', 'Gagner en ayant tué tous les autres participants', 'minecraft:netherite_sword', 4, True),
 ('kamikaze', 'Kamikaze', 'Mourir en même temps que ton adversaire', 'minecraft:tnt_minecart', 3, True),
 ('pacifist', 'Pacifiste', 'Gagner sans aucun kill', 'minecraft:white_tulip', 4, True),
 ('brumeux', 'Brumeux', 'Revenir sur l\'île après plus de 10 s dans la Brume', 'minecraft:soul_sand', 2, True),
 ('lastlaugh', 'Le dernier rire', 'Tuer un joueur avec ton dernier demi-cœur', 'minecraft:poppy', 3, True),
 ('own_trap', 'Piège maison', 'Mourir dans ton propre piège (à réclamer)', 'minecraft:dispenser', 2, True),
 ('odd_cactus', 'Câlin', 'Mourir piqué par un cactus', 'minecraft:cactus', 1, True),
 ('odd_berry', 'Baies amères', 'Mourir dans un buisson de baies', 'minecraft:sweet_berries', 1, True),
 ('odd_magma', 'Le sol est de la lave', 'Mourir sur un bloc de magma', 'minecraft:magma_block', 1, True),
 ('odd_campfire', 'Bien cuit', 'Mourir sur un feu de camp', 'minecraft:campfire', 1, True),
 ('odd_freeze', 'Congelé', 'Mourir de froid', 'minecraft:powder_snow_bucket', 1, True),
 ('odd_misc', 'Mort ridicule', 'Mourir foudroyé, dans le vide, étouffé ou de faim', 'minecraft:bone_meal', 2, True),
]

# Lieux (détectés par muerte:place/tick, positions posées par commande)
A += [
 ('place_tower', 'Tout en haut', 'Atteindre la plus haute tour du château', 'minecraft:spyglass', 2, False),
 ('place_temple', 'Temple de Dwayne', 'Trouver le Temple de Dwayne', 'minecraft:chiseled_sandstone', 2, True),
 ('place_tomb', 'Tombeau de Baptiste', 'Trouver le Tombeau de Baptiste', 'minecraft:bone_block', 2, True),
 ('place_catacomb', 'Sous le moulin', 'Trouver la catacombe du moulin', 'minecraft:deepslate_bricks', 3, True),
]

COLORS = [('white','blanche'),('orange','orange'),('magenta','magenta'),('light_blue','bleu clair'),('yellow','jaune'),('lime','vert clair'),
          ('pink','rose'),('gray','grise'),('light_gray','gris clair'),('cyan','cyan'),('purple','violette'),('blue','bleue'),
          ('brown','marron'),('green','verte'),('red','rouge'),('black','noire')]
for c, fr in COLORS:
    A.append(('place_station_' + c, 'Station ' + fr, 'Explorer la station de métro ' + fr, 'minecraft:%s_wool' % c, 1, False))

A.append(('place_stations_all', 'Usager du métro', 'Explorer les 16 stations de métro', 'minecraft:rail', 3, False))

DISCS = ['13','cat','blocks','chirp','far','mall','mellohi','stal','strad','ward','11','wait','otherside','5','pigstep','relic','creator','creator_music_box','precipice']
for d in DISCS:
    A.append(('disc_' + d, 'Disque ' + d.replace('_', ' '), 'Jouer ce disque pendant une partie', 'minecraft:music_disc_' + d, 1, False))

# Disques rares : cachés tant qu'ils ne sont pas joués
RARE_DISCS = {'otherside', '5', 'pigstep', 'relic', 'creator', 'creator_music_box', 'precipice'}
A = [(i, t, d, ic, tier, secret or i[5:] in RARE_DISCS if i.startswith('disc_') else secret)
     for (i, t, d, ic, tier, secret) in A]

# Visibilité : presque tout est secret (caché jusqu'à l'obtention). Seul le minimum reste visible.
# Les Succès « à réclamer » (house, guild, trap, own_trap) restent toujours visibles ; avatar est secret et automatique.
VISIBLE = {'join', 'win', 'cat_weapons', 'cat_music', 'cat_places', 'cat_subway', 'house', 'guild', 'trap', 'own_trap', 'cat_indirect'}
A = [(i, t, d, ic, tier, i not in VISIBLE) for (i, t, d, ic, tier, secret) in A]

# Catégories : noeuds sans pièces ni toast, accordés en silence par ach/gate/<enfant> au premier succès enfant.
# (id, titre, description, icône, caché jusqu'au premier enfant)
CATS = [
 ('cat_weapons', 'Armurerie', 'Tuer avec toutes sortes d\'armes', 'minecraft:iron_sword', False),
 ('cat_indirect', 'Morts indirectes', 'Profiter des morts indirectes', 'minecraft:tripwire_hook', False),
 ('cat_music', 'Mélomane', 'Jouer des disques pendant une partie', 'minecraft:jukebox', False),
 ('cat_places', 'Explorateur', 'Découvrir les lieux de l\'île', 'minecraft:compass', False),
 ('cat_subway', 'Métro', 'Explorer les 16 stations de métro, une par couleur de laine', 'minecraft:minecart', False),
 ('cat_odd', 'Morts ridicules', 'Mourir de façon pour le moins surprenante', 'minecraft:bone_meal', True),
]

# Arbre : parent de chaque succès (défaut : muerte:join). Un parent « catégorie » est accordé en silence ;
# un parent « succès » (win, resurrect) doit déjà être obtenu, sinon ach/try refuse d'accorder l'enfant.
ROOT_CHILDREN = {'join', 'house', 'guild', 'avatar'}
PARENT = {}
for (i, *_r) in A:
    if i.startswith('w_') and i not in ('w_netherite', 'w_halfheart') or i == 'potion':
        PARENT[i] = 'cat_weapons'
    elif i in ('trap', 'w_tnt', 'w_wolf', 'publicenemy', 'own_trap'):
        PARENT[i] = 'cat_indirect'
    elif i.startswith('disc_'):
        PARENT[i] = 'cat_music'
    elif i.startswith('place_station'):
        PARENT[i] = 'cat_subway'
    elif i.startswith('place_'):
        PARENT[i] = 'cat_places'
    elif i.startswith('odd_'):
        PARENT[i] = 'cat_odd'
    elif i in ('naked', 'w_netherite', 'w_halfheart', 'speedrun', 'pacifist', 'exterminator'):
        PARENT[i] = 'win'
    elif i in ('vengeful', 'revenant'):
        PARENT[i] = 'resurrect'
    elif i in ROOT_CHILDREN:
        PARENT[i] = 'root'
    else:
        PARENT[i] = 'join'
# w_trap catégorie : trap passe sous cat_indirect ; w_wolf / w_tnt idem
CAT_IDS = {c[0] for c in CATS}
GATE = os.path.join(os.path.dirname(__file__), '..', 'data', 'muerte', 'function', 'ach', 'gate')

os.makedirs(OUT, exist_ok=True)
os.makedirs(GATE, exist_ok=True)
for f in os.listdir(GATE):
    if f.endswith('.mcfunction'):
        os.remove(os.path.join(GATE, f))
HANDWRITTEN = {'chest_open.json'}  # advancements ecrits a la main : ne pas supprimer
for f in os.listdir(OUT):
    if f.endswith('.json') and f not in HANDWRITTEN:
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

for (i, title, desc, icon, secret) in CATS:
    adv = {
        'parent': 'muerte:root',
        'display': {
            'icon': {'id': icon}, 'title': {'text': title}, 'description': {'text': desc},
            'frame': 'task', 'show_toast': False, 'announce_to_chat': False, 'hidden': i not in VISIBLE,
        },
        'criteria': {'done': {'trigger': 'minecraft:impossible'}},
    }
    json.dump(adv, open(os.path.join(OUT, i + '.json'), 'w'), ensure_ascii=False, indent=2)

for (i, title, desc, icon, tier, secret) in A:
    par = PARENT[i]
    if par == 'root':
        gate = '# Succes directement sous la racine : aucune condition\nreturn 1\n'
    elif par in CAT_IDS:
        gate = ('# @s = joueur — categorie %s accordee en silence au premier succes enfant\n'
                'advancement grant @s only muerte:%s\nreturn 1\n' % (par, par))
    else:
        gate = ('# @s = joueur — exige le succes parent muerte:%s (sinon ach/try refuse)\n'
                'execute unless entity @s[advancements={muerte:%s=true}] run return fail\nreturn 1\n' % (par, par))
    open(os.path.join(GATE, i + '.mcfunction'), 'w', encoding='utf-8', newline='\n').write(gate)
    adv = {
        'parent': 'muerte:' + par,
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
PLACE = os.path.join(os.path.dirname(__file__), '..', 'data', 'muerte', 'function', 'place')
os.makedirs(PLACE, exist_ok=True)
for f in os.listdir(PLACE):
    if f.startswith('at_'):
        os.remove(os.path.join(PLACE, f))
for (i, *_r) in A:
    if i.startswith('place_') and i != 'place_stations_all':
        pid = i[6:]
        open(os.path.join(PLACE, 'at_%s.mcfunction' % pid), 'w', encoding='utf-8', newline='\n').write(
            '# Enregistre ce lieu a ta position (et comme Lieu de la Fin) — @s = joueur, op\n'
            'function muerte:place/set {id:"%s"}\n' % pid)
cond = ','.join('muerte:place_station_%s=true' % c for c, _ in COLORS)
open(os.path.join(PLACE, 'check_all.mcfunction'), 'w', encoding='utf-8', newline='\n').write(
    '# Une fois par seconde (place/scan) : le joueur qui a les 16 succes de station gagne le succes final\n'
    'execute as @a[tag=muerte.alive,tag=!muerte.spirit,advancements={%s}] run function muerte:ach/try {id:"place_stations_all"}\n'
    % cond.replace('muerte:', 'muerte:'))
print(len(A), 'succès +', len(CATS), 'catégories générés')
