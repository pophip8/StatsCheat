# StatsCheat 0.0.4

StatsCheat affiche les noms du jeu dans la liste des personnages vivants et dans le titre de la fiche sélectionnée. Le camp reste indiqué entre crochets. Le menu utilise le numéro du personnage si le jeu ne fournit pas de nom. Chaque ligne de statistiques a son propre bouton **Appliquer**.

L’emblème de faction apparaît à droite du numéro de camp. Le menu utilise les textures natives d’Original War et choisit l’emblème selon la faction de l’unité. Le joueur a validé le rendu de l’emblème américain sur AM01, pour les camps `[1]` et `[4]`. Le rendu des emblèmes russe et arabe reste à vérifier en jeu.

| Statistique | Saisie |
|---|---|
| Soldat, ingénieur, mécanicien et scientifique | Niveaux 0 à 10 |
| Santé | 1 à 1 000, où 1 000 représente la pleine santé |
| Endurance et dextérité | Entiers de 1 à 20 dans cette première version |

Les changements ciblent une partie solo. Les niveaux de compétence utilisent `SetSkill`, qui peut recalculer l’expérience à l’intérieur du niveau choisi. La persistance à travers les sauvegardes et changements de mission reste à vérifier.

## Compilation et essai

La [version 0.0.1](../0.0.1/README.md) a été retirée du sélecteur après le blocage des événements des premières missions américaine et russe. Les campagnes se lancent depuis le jeu de base pendant la correction.

L’installateur génère les sources de 60 cartes en vérification locale par défaut. L’option `--install-test` crée le mod séparé **StatsCheat 0.0.4 [TEST SAIL]** (`OWCT_0_0_4`). Sur une nouvelle installation, une compilation SAIL est nécessaire avant d’utiliser le panneau. Le SAIL du mod est identique à la 0.0.2.

```powershell
uv run --no-project --python 3.12 python .\mods\StatsCheat\versions\0.0.4\install.py 'C:\Steam\steamapps\common\Original War' --install-test
```

1. Ouvrir `ow_editor.exe`, sélectionner le mod de test puis **Select Mod**.
2. Compiler d’abord le SAIL des premières missions américaine et russe via **Commands → Compile**. Vérifier que les `code.bin` dans le dossier du mod ont été régénérés. Compiler ensuite les autres cartes avec les commandes du `Wizard`.
3. Dans une nouvelle partie de test, vérifier le déroulement des événements d’origine sur les deux premières missions. Ouvrir **StatsCheat**, choisir un personnage, appliquer une valeur puis cliquer sur **Actualiser** pour confirmer que le jeu la restitue.

## Validation en jeu du 5 décembre 2026

L’installation locale de la 0.0.4 réutilise les 58 binaires de campagne compilés pour la 0.0.2. Les copies binaires ont été vérifiées par empreinte SHA-256. Le tutoriel et l’escarmouche de la copie locale nécessitent leur propre compilation SAIL.

Lors de l’essai de la 0.0.3 sur AM01, l’objectif « Rendez-vous à l’EONIS » s’est affiché et les huit personnages vivants apparaissaient par leur nom. L’endurance de Joan Fergusson est passée de 8 à 9 et la valeur 9 a été relue après **Actualiser**.
