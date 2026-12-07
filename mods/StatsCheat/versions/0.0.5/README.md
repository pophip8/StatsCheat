# StatsCheat 0.0.5

StatsCheat affiche les noms du jeu dans la liste des personnages vivants et dans le titre de la fiche sélectionnée. Le camp reste indiqué entre crochets. Le menu utilise le numéro du personnage si le jeu ne fournit pas de nom. Chaque ligne de statistiques a son propre bouton **Appliquer**.

À l’ouverture, le panneau revient à la première page et affiche en tête les personnages du camp actuellement contrôlé. Dans RU01, le camp de Burlak `[3]` est prioritaire sur les autres personnages russes du camp `[6]`. Si le camp contrôlé compte plus de huit personnages, ils occupent aussi le début de la page suivante.

L’emblème à droite du numéro de camp reste déterminé par la faction de l’unité. Les trois emblèmes utilisent les textures natives d’Original War, notamment le PNG arabe de 400 × 400 pixels avec transparence. Le joueur a confirmé en jeu les emblèmes américain et russe avec la 0.0.4.

| Statistique | Saisie |
|---|---|
| Soldat, ingénieur, mécanicien et scientifique | Niveaux 0 à 10 |
| Santé | 1 à 1 000, où 1 000 représente la pleine santé |
| Endurance et dextérité | Entiers de 1 à 20 dans cette première version |

Les changements ciblent une partie solo. Les niveaux de compétence utilisent `SetSkill`, qui peut recalculer l’expérience à l’intérieur du niveau choisi. La persistance à travers les sauvegardes et changements de mission reste à vérifier.

## Compilation et essai

La [version 0.0.1](../0.0.1/README.md) a été retirée du sélecteur après le blocage des événements des premières missions américaine et russe. Les campagnes se lancent depuis le jeu de base pendant la correction.

L’installateur génère les sources de 60 cartes en vérification locale par défaut. L’option `--install-test` crée le mod séparé **StatsCheat 0.0.5 [TEST SAIL]** (`OWCT_0_0_5`). Sur une nouvelle installation, une compilation SAIL est nécessaire avant d’utiliser le panneau. Le SAIL du mod est identique à la 0.0.2.

```powershell
uv run --no-project --python 3.12 python .\mods\StatsCheat\versions\0.0.5\install.py 'C:\Steam\steamapps\common\Original War' --install-test
```

1. Ouvrir `ow_editor.exe`, sélectionner le mod de test puis **Select Mod**.
2. Compiler d’abord le SAIL des premières missions américaine et russe via **Commands → Compile**. Vérifier que les `code.bin` dans le dossier du mod ont été régénérés. Compiler ensuite les autres cartes avec les commandes du `Wizard`.
3. Dans une nouvelle partie de test, vérifier le déroulement des événements d’origine sur les deux premières missions. Ouvrir **StatsCheat**, choisir un personnage, appliquer une valeur puis cliquer sur **Actualiser** pour confirmer que le jeu la restitue.

## Validation en jeu du 5 décembre 2026

L’installation locale de la 0.0.5 réutilise les 58 binaires de campagne compilés pour la 0.0.2. Les copies binaires ont été vérifiées par empreinte SHA-256. Le tutoriel et l’escarmouche de la copie locale nécessitent leur propre compilation SAIL.

Le test Lua reproduit la liste de 35 personnages et vérifie le tri par camp, le retour à la page 1 à la réouverture et le changement de camp contrôlé. Sur RU01, le joueur contrôlait d’abord Burlak Gorky seul. Après avoir récupéré cinq personnages en cours de mission, il a cliqué sur **Actualiser** et retrouvé les six membres du camp `[3]` en haut de la première page, avec Burlak en tête. L’endurance et la dextérité de Burlak affichent toutes deux 20. Le rendu de l’emblème arabe dans une mission reste à confirmer en jeu.
