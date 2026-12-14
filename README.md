# Muerte — datapack

Partie **Île de la Muerte** pour Minecraft Java : une partie façon hunger games, en datapack.

Le palmarès et les pièces restent dans [coin-datapack](https://github.com/Enta12/coin-datapack). Ce dépôt appelle `coins:winner` et `coins:draw` ; il ne réécrit pas ces fonctions.

Le découpage du travail est dans le jalon [Partie](https://github.com/Enta12/muerte-datapack/milestone/1), dans l’ordre d’une partie.

1. [Socle du datapack](https://github.com/Enta12/muerte-datapack/issues/1)
2. [Inscrire le joueur le plus proche](https://github.com/Enta12/muerte-datapack/issues/2)
3. [Démarrer la partie](https://github.com/Enta12/muerte-datapack/issues/3)
4. [Compter les kills directs](https://github.com/Enta12/muerte-datapack/issues/4)
5. [Son de mort et spectateur verrouillé](https://github.com/Enta12/muerte-datapack/issues/5)
6. [Invisibilité](https://github.com/Enta12/muerte-datapack/issues/6)
7. [Réclamer une mort indirecte](https://github.com/Enta12/muerte-datapack/issues/7)
8. [Fin de partie, récompense et nettoyage](https://github.com/Enta12/muerte-datapack/issues/8)
9. [Point de téléportation de fin et résurrection](https://github.com/Enta12/muerte-datapack/issues/17)

## Déroulé

1. Un bloc de commande inscrit le joueur le plus proche.
2. Le start remet le jour dans l’overworld, lance un court décompte, puis la barre de boss des vivants.
3. Un kill direct donne le point tout de suite. Tout le monde le voit dans le chat.
4. Chaque mort joue `minecraft:entity.lightning_bolt.impact` pour tous les participants. Le mort suit un vivant en spectateur. L’accroupissement change de cible. Le vol libre est rattrapé.
5. `/trigger invisible` retire le joueur des cibles, puis le remet. Lui seul voit la confirmation.
6. Une mort indirecte (chute, lave, feu, piège) est annoncée à tous les participants, avec un bouton pour prendre le point. Aucun coup n’est exigé. Le premier qui le prend l’a. Passé le délai, le point est perdu.
7. Point de téléportation de fin : `/function muerte:endpoint/set` le définit à ta position (`/function muerte:endpoint/clear` le supprime). Quand il ne reste qu’un vivant, il reçoit un message cliquable pour s’y téléporter (particules et son d’enderman au départ et à l’arrivée).
8. La commande de fin téléporte tout le monde sur le dernier vivant, le repasse en survie (effet de résurrection façon totem pour les ex-spectateurs), appelle `coins:winner` puis `coins:draw` (`count` = participants + kills du gagnant), affiche le récap, puis efface l’état de la partie. Les victoires déjà enregistrées dans `coin-datapack` restent.

## Fonctions ajoutées (glossaire : [CONTEXT.md](CONTEXT.md), décisions : [docs/adr](docs/adr))

Procédure de test complète : [docs/TESTING.md](docs/TESTING.md).

| Fonction | Commandes admin | Joueur |
|---|---|---|
| **Brume** (bordure carrée lore) | `muerte:border/set {radius:N}` au centre de l'île, `border/clear` | 10 blocs d'avertissement, puis effets, mort réclamable après 15 s dehors |
| **Lieux** (Temple de Dwayne, Tombeau de Baptiste, tour du château, catacombe du moulin, 16 stations de métro, + un succès final « toutes les stations ») | `place/at_temple`, `at_tomb`, `at_tower`, `at_catacomb`, `at_station_<couleur>` (à ta position), `place/remove {id}`, `place/list`, `place/clear` | Chaque lieu est aussi un Lieu de la Fin ; l'atteindre (8 blocs, en partie) donne son succès |
| **Lieu de la Fin** | `endplace/add`, `endplace/add_named {name_fr,name_en}`, `endplace/remove {index:N}`, `endplace/list`, `endplace/clear` | Tiré au sort au start, révélé à T-10 min, le premier vivant dedans (3 blocs) à 0 gagne puis clique le message pour se téléporter au point final (résurrection, pièces netherite, fin) |
| **Succès** (83 advancements natifs en arbre : catégories et parents, onglet « Île de la Muerte ») | tag `muerte.admin` pour recevoir les demandes ; `python3 tools/gen_advancements.py` régénère les fichiers | Armes, victoires, disques, morts ridicules, secrets ; Architecte / Avatar / Guilde à réclamer via `/trigger claim` |
| **Colisée** | `coliseum/set_a`, `set_b`, `set_return` (retour du gagnant, optionnel), `enable`, `disable` | Les 2 premiers morts (≥ 4 participants) s'affrontent, le gagnant revient |
| **Pacte / Esprit** | `cell/set {id}`, `cell/seal {id}` (tête de wither squelette en main), `cell/list`, `cell/clear {id}`, `shop/create`, `shop/remove` | Acheter un Pacte (3 pièces netherite), le tenir en main : à la mort il est détruit et le joueur revient en Esprit (mort directe, immédiat ; mort indirecte, dès qu'on réclame sa mort) |
| **Skin zombies** | `admin/zombie_chance {value:N}` (per mille, default 20 = 2 %), `admin/zombie_base {value:N}`, `zskin/add {id,player}`, `zskin/set_weight`, `zskin/set_health`, `zskin/reset_health`, `zskin/remove {id}`, `zskin/list`, `zskin/clear` | At any time (in or out of a game) a spawned zombie may get a registered skin: a real visible zombie in team `muerte.zs_<id>`, with normal zombie health (optional boss health per skin) and optional gear. The ETF client mod shows the skin (textures in `coins-texture`); without ETF it is a vanilla zombie. A player can have several skins; a player's odds are proportional to their vanilla `Deaths` scoreboard |
| **Avatars** | `shop/create_avatar` (comptoir, prix `#aprice muerte.cell`, défaut 3 pièces netherite), `shop/remove` | Avant la partie, clic droit : tu achètes ton Avatar (un seul, skin de zombie à ton nom), immobile près du comptoir ; jette-lui de l'équipement, il le ramasse. Reclic : il est téléporté à un Lieu de la Fin tiré au hasard et devient un zombie normal. Il reste pour les parties suivantes. Ses kills te reviennent ; Succès secret « Avatar » automatique |

### Admin, aide, prime de série

| Fonction | Commandes |
|---|---|
| **Admin** | `muerte:admin/help`, `start`, `test` (dry-run : ni pièces, ni Succès, ni victoire/série enregistrée, ni bail consommé), `pause`, `resume`, `reset`, `status`, `wins_set {player,value}`, `wins_reset`, `wins_cap {value}` |
| **Aide joueur** | `/trigger help` (français par défaut), boutons `[English]` / `[Français]` (`/trigger help set 2` / `set 3`, mémorisé) |
| **Prime de série** | Le vainqueur d'une partie gagne +1 victoire consécutive, les autres participants retombent à 0. Tuer (kill direct) un joueur à `n` victoires rapporte `2^n` pièces au lieu de 1 (plafond `2^6`, réglable). La prime est consommée : le joueur tué repasse à 0 immédiatement. Annoncée au début de la partie. |

Configuration conservée entre les parties : Brume, Lieux de la Fin, points du Colisée, Cellules, comptoirs, Succès et pièces en attente. Modèle du Pacte : `/data modify storage muerte:config pact_model set value "muerte:pact"` quand le resource pack est prêt.

## Dépendance

`coin-datapack` doit être chargé dans le même monde. Format de pack aligné sur celui des pièces : `min_format` 88, `max_format` 101.1.

## CI/CD

- `CI` (`.github/workflows/ci.yml`) tourne sur chaque PR et chaque push sur `main` : `python3 scripts/validate.py` vérifie `pack.mcmeta`, les JSON, les fichiers `.mcfunction` (fins de ligne, espaces) et que chaque `function muerte:…` et chaque tag pointent vers une fonction existante. Il vérifie aussi que le zip se construit.
- `Release` (`.github/workflows/release.yml`) : pousser un tag `vX.Y.Z` valide, construit `muerte-datapack-vX.Y.Z.zip` (`scripts/package.py`) et l'attache à une release GitHub.
