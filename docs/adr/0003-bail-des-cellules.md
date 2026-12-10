# Une Cellule est libérée par un bail de 4 parties, pas par la destruction du Pacte

Détecter un objet détruit (lave, vide, despawn) est peu fiable. Le Pacte porte un bail de 4 parties décrémenté à chaque fin de partie ; à zéro le Pacte est nul et la Cellule libre. Utilisé, la Cellule passe « à remplir » jusqu'à un nouveau `cell/seal`. Les pièces d'un Pacte expiré ne sont pas remboursées.
