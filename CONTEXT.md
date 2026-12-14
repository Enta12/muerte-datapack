# Île de la Muerte

Une partie façon hunger games sur une île, en datapack. Les joueurs s'éliminent, les pièces `coin-datapack` récompensent, et tout objet donné aux joueurs vient du farm en survie.

## Language

**Partie**:
Une manche entre participants, du start à la commande de fin.
_Avoid_: match, game

**Participant**:
Joueur inscrit à la partie en cours.
_Avoid_: joueur actif

**Île**:
Zone de jeu carrée délimitée par la Brume. Tout ce qui est hors de l'île (arène, boutiques, cellules) est le Hub.
_Avoid_: map, zone de jeu

**Hub**:
Zone hors île où se trouvent la Boutique, les Cellules et le Colisée. Reliée à l'île par des portails du Nether.
_Avoid_: lobby, spawn

**Brume**:
Bordure lore de l'île : avertissement, effets, puis mort réclamable (cause « brume »).
_Avoid_: world border, bordure

**Lieu de la Fin**:
Point enregistré où le premier participant vivant qui y entre une fois le timer à zéro gagne. Un lieu est tiré au hasard au start parmi ceux enregistrés, révélé à T-10 min.
_Avoid_: end point, arrivée

**Colisée**:
Fonction activable/désactivable. Les deux premiers morts de la partie s'y affrontent ; le vainqueur revient en jeu.
_Avoid_: arène (désigne le lieu), duel

**Duelliste**:
L'un des deux premiers morts, téléporté au Colisée.

**Esprit**:
Participant revenu après sa mort via un Pacte. Mode aventure, tête de wither. Ne peut pas gagner la partie.
_Avoid_: fantôme, ghost, vending spirit

**Pacte**:
Objet totem personnalisé lié à une Cellule. Actif uniquement en main (comme un vrai totem). À la mort de son porteur il est détruit et le ramène en Esprit sans choix : tout de suite si le tueur est connu, dès qu'un joueur réclame la mort sinon.
_Avoid_: totem, spell

**Cellule**:
Pièce du Hub contenant l'équipement de farm d'un Esprit. États : non définie, à remplir, prête (une tête de wither squelette de farm y est scellée), vendue (liée à un Pacte, bail de 4 parties).
_Avoid_: cell (en jeu : « cellule »)

**Bail**:
Durée de vie d'un Pacte : 4 parties. À zéro, le Pacte est nul et la Cellule libre.

**Succès**:
Advancement natif de l'onglet « Île de la Muerte » qui rapporte des pièces netherite (palier 1 à 4), une seule fois par joueur et par monde. En partie, les pièces sont versées après la fin ; hors partie, tout de suite. Certains sont secrets (cachés tant qu'ils ne sont pas obtenus).
_Avoid_: achievement

**Succès manuel**:
Succès qui ne se détecte pas (Architecte, Avatar, Guilde) : réclamé par `/trigger claim`, validé par un admin.

**Avatar**:
Zombie acheté avant la partie à la Boutique des Avatars (un par joueur), à skin de zombie du joueur, nommé « Avatar de X ». Immobile dans le Hub, il ramasse l'équipement jeté devant lui ; renvoyé au prêtre, il est téléporté à un Lieu de la Fin tiré au hasard et devient un zombie normal. Il survit aux parties suivantes. Ses kills reviennent à son propriétaire. Se faire tuer par l'avatar d'un autre est un Succès secret, automatique.

**Guilde**:
Alliance spéciale entre joueurs ; en former une est un Succès manuel.

**Mort réclamable**:
Mort indirecte dont le point peut être pris par un participant (existant : `reclaim`).

**Boutique**:
Comptoir du Hub (un prêtre du désert, villageois clerc) qui vend un Pacte par Cellule prête, contre des pièces netherite.
_Avoid_: shop, vending machine

**Série (de victoires)**:
Nombre de parties gagnées d'affilée par un joueur (`muerte.wins`). +1 au gagnant ; les autres participants repartent à 0 ; un absent garde la sienne. Conservée entre les parties.
_Avoid_: streak (en jeu : « série »)

**Prime**:
Valeur en pièces netherite d'un kill direct sur un joueur en série de `n` victoires : `2^min(n, plafond)` au lieu de 1. Non applicable aux points réclamés (morts indirectes). Une fois encaissée, la série de la victime retombe à 0.

**Mode test**:
Partie lancée par `muerte:admin/test` : fonctionne comme une vraie partie mais ne verse ni pièces ni Succès, n'enregistre ni victoire ni série et ne consomme aucun bail.
