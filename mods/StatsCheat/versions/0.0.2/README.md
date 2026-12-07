# StatsCheat 0.0.2

StatsCheat ajoute un petit panneau dans l’interface OpenGL/SGUI. La version d’essai liste les personnages humains vivants par identifiant de jeu et par camp, y compris les unités des autres camps. Chaque ligne de statistiques a son propre bouton **Appliquer**.

| Statistique | Saisie |
|---|---|
| Soldat, ingénieur, mécanicien et scientifique | Niveaux 0 à 10 |
| Santé | 1 à 1 000, où 1 000 représente la pleine santé |
| Endurance et dextérité | Entiers de 1 à 20 dans cette première version |

Les changements ciblent une partie solo. Les niveaux de compétence utilisent `SetSkill`, qui peut recalculer l’expérience à l’intérieur du niveau choisi. La persistance à travers les sauvegardes et changements de mission reste à vérifier.

## Compilation et essai

La [version 0.0.1](../0.0.1/README.md) a été retirée du sélecteur après le blocage des événements des premières missions américaine et russe. Les campagnes se lancent depuis le jeu de base pendant la correction.

L’installateur génère les sources de 60 cartes en vérification locale par défaut. L’option `--install-test` crée le mod séparé **StatsCheat 0.0.2 [TEST SAIL]** (`OWCT_0_0_2`), réservé à la compilation et aux essais sur de nouvelles parties. Chaque carte conserve le `code.bin` d’origine jusqu’à la compilation du SAIL modifié. La génération s’arrête si un scénario compilé d’origine manque.

```powershell
uv run --no-project --python 3.12 python .\mods\StatsCheat\versions\0.0.2\install.py 'C:\Steam\steamapps\common\Original War' --install-test
```

1. Ouvrir `ow_editor.exe`, sélectionner le mod de test puis **Select Mod**.
2. Compiler d’abord le SAIL des premières missions américaine et russe via **Commands → Compile**. Vérifier que les `code.bin` dans le dossier du mod ont été régénérés. Compiler ensuite les autres cartes avec les commandes du `Wizard`.
3. Dans une nouvelle partie de test, vérifier le déroulement des événements d’origine sur les deux premières missions. Ouvrir **StatsCheat**, choisir un personnage, appliquer une valeur puis cliquer sur **Actualiser** pour confirmer que le jeu la restitue.

## Validation en jeu du 5 décembre 2026

L’éditeur a compilé les 58 cartes de campagne, soit 29 américaines et 29 russes. Les binaires produits diffèrent des binaires d’origine sur les 58 cartes.

Sur AM01, l’objectif « Rendez-vous à l’EONIS » s’est affiché et le menu a listé huit personnages vivants. Le niveau Soldat du personnage 15 est passé de 3 à 8 et a été relu après **Actualiser**. Le test utilisateur a ensuite porté les quatre compétences de John Macmillan à 10. L’interface d’Original War affiche aussi « Soldat Niveau 10 ».

Les modifications de santé, d’endurance et de dextérité, la persistance entre les missions et le test en jeu avec le module compilé sur RU01 restent à vérifier. [Documentation SAIL](https://original-war.net/sailbase/functions/categories/) · [Historique de l’éditeur OWSupport](https://original-war.net/articles/patcheshistory/)
