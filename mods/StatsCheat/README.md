# StatsCheat pour Original War

StatsCheat vise à modifier les statistiques des personnages vivants depuis un panneau en jeu, dans les missions solo d’Original War sous OpenGL/SGUI.

| Version | État | Changements |
|---|---|---|
| [1.0.0](versions/1.0.0/README.md) | Sources préparées pour publication | Reprend la 0.0.10 avec un guide d’installation et de compilation. |
| [0.0.10](versions/0.0.10/README.md) | En test | Bouton « all max » pour les sept statistiques du personnage sélectionné. |
| [0.0.9](versions/0.0.9/README.md) | En test | Corrige les textes trop grands en prenant la taille native de chaque police comme référence. |
| [0.0.8](versions/0.0.8/README.md) | En test | Réduction du panneau, du titre, des textes et des commandes jusqu’à environ 65 %. |
| [0.0.7](versions/0.0.7/README.md) | En test | Icônes de réinitialisation de la position et de la taille, poignée triangulaire et bouton MAX par statistique. |
| [0.0.6](versions/0.0.6/README.md) | En test | Déplacement par le titre, redimensionnement par le coin inférieur droit et deux boutons de réinitialisation. |
| [0.0.5](versions/0.0.5/README.md) | Tri validé sur RU01 | Burlak et les autres personnages du camp contrôlé apparaissent en tête de la première page. Le logo arabe utilise la texture transparente d’origine du jeu. |
| [0.0.4](versions/0.0.4/README.md) | Rendu validé sur AM01 | Les emblèmes de faction apparaissent à droite du numéro de camp. Le rendu de l’emblème américain a été validé par le joueur. |
| [0.0.3](versions/0.0.3/README.md) | Testée sur AM01 | Les noms du jeu apparaissent dans la liste et dans la fiche sélectionnée. L’endurance modifiée après sélection par nom a été confirmée en jeu. |
| [0.0.2](versions/0.0.2/README.md) | Testée sur AM01 | 58 cartes de campagne compilées. Le premier objectif et la modification des quatre compétences ont été vérifiés en jeu sur AM01. |
| [0.0.1](versions/0.0.1/README.md) | Archivée | Premier panneau visible en jeu. Retirée après le blocage des événements d’ouverture des campagnes. L’installation d’essai affichait alors le numéro `0.1.0`. |

## Nouvelle version

1. Copier le dernier dossier de sources dans le prochain dossier, par exemple `versions/0.0.3/`.
2. Apporter les modifications dans le nouveau dossier et compléter son README avec les changements et les essais réalisés.
3. Ajouter la version à ce tableau. Le nom du dossier détermine le numéro du mod de test généré par `install.py`.

Le dépôt Git suit les sources du mod et la documentation. Les archives locales, les missions extraites et les binaires du jeu sont exclus. L’installateur génère les fichiers nécessaires à partir d’une installation d’Original War.
