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

## Dépendance

`coin-datapack` doit être chargé dans le même monde. Format de pack aligné sur celui des pièces : `min_format` 88, `max_format` 101.1.

## CI/CD

- `CI` (`.github/workflows/ci.yml`) tourne sur chaque PR et chaque push sur `main` : `python3 scripts/validate.py` vérifie `pack.mcmeta`, les JSON, les fichiers `.mcfunction` (fins de ligne, espaces) et que chaque `function muerte:…` et chaque tag pointent vers une fonction existante. Il vérifie aussi que le zip se construit.
- `Release` (`.github/workflows/release.yml`) : pousser un tag `vX.Y.Z` valide, construit `muerte-datapack-vX.Y.Z.zip` (`scripts/package.py`) et l'attache à une release GitHub.
