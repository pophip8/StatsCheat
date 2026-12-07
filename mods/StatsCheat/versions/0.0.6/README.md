# StatsCheat 0.0.6

Le panneau est déplaçable et redimensionnable en mission solo sous OpenGL/SGUI.

- **Déplacer**. Maintenir le bouton gauche n’importe où sur l’encadré **StatsCheat** et le faire glisser. Un clic simple ouvre ou ferme le panneau.
- **Redimensionner**. Faire glisser la poignée **//** en bas à droite. En augmentant la hauteur, on peut afficher davantage de personnages par page.
- **Réinitialiser la position**. Cliquer sur **Position initiale**, à droite du titre.
- **Réinitialiser la taille**. Cliquer sur **Taille initiale**, à gauche de la poignée. La taille d’origine de 482 × 320 unités d’interface sert aussi de minimum.

Les réglages sont conservés pendant la session du jeu. Le menu continue de présenter en premier les personnages du camp contrôlé.

## Installation d’essai

```powershell
uv run --no-project --python 3.12 python .\mods\StatsCheat\versions\0.0.6\install.py 'C:\Steam\steamapps\common\Original War' --install-test
```

Le mod apparaît sous **StatsCheat 0.0.6 [TEST SAIL]** (`OWCT_0_0_6`). Pour une nouvelle installation, compiler les cartes SAIL dans l’éditeur Original War. L’installation locale réutilise les 58 binaires de campagne déjà compilés. Le tutoriel et l’escarmouche nécessitent leur propre compilation.

## Vérification

Sur la première mission américaine, l’objectif de départ, l’ouverture du panneau, les noms et la sélection de John Macmillan ont été observés. Le test Lua 5.2 couvre les deux glissements, les deux boutons de réinitialisation, les limites de l’écran et l’ajustement du nombre de lignes. La simulation seule ne valide pas les gestes de souris dans le jeu.
