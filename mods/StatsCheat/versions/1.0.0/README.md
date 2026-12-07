# StatsCheat 1.0.0 pour Original War

[English](README.en.md) · [Русский](README.ru.md)

StatsCheat permet de sélectionner un personnage humain vivant dans une mission solo et de modifier ses statistiques. La liste affiche les noms et emblèmes disponibles et place le camp contrôlé en tête. Déplacez le panneau en tirant son titre et redimensionnez-le avec la poignée en bas à droite.

| Statistique | Valeurs acceptées |
|---|---|
| Soldat, ingénieur, mécanicien et scientifique | 0 à 10 |
| Santé | 1 à 1 000 |
| Endurance et dextérité | 1 à 20 |

Chaque ligne permet d’appliquer une valeur ou d’atteindre son maximum avec **MAX**. Le bouton **all max** enchaîne les sept modifications pour le personnage sélectionné. Il attend la confirmation de chaque écriture et s’arrête si le jeu rejette une valeur ou ne répond pas.

## Installer depuis les sources

Prérequis Windows, Original War avec le moteur OpenGL/SGUI et son éditeur, et Python 3. La version Steam avec le moteur 3.0.15.360 sert de référence.

1. Extrayez l’archive et ouvrez PowerShell dans le dossier `1.0.0` qui contient `install.py`. Si vous avez cloné le dépôt, ce dossier se trouve sous `mods/StatsCheat/versions`. Gardez son nom `1.0.0`, que l’installateur utilise pour identifier la version.
2. Adaptez le chemin au dossier du jeu, puis exécutez la commande suivante. Elle crée une copie distincte sous `Mods\OWCT_1_0_0` et le descripteur `Mods\OWCT_1_0_0.ini` à partir des archives locales du jeu.

   ```powershell
   python .\install.py 'C:\Steam\steamapps\common\Original War' --install-test
   ```

   Pour vérifier la génération sans créer de mod dans le jeu, remplacez `--install-test` par `--check`.

3. Lancez `ow_editor.exe` depuis le dossier d’Original War. Choisissez **StatsCheat 1.0.0 [TEST SAIL]**, puis **Select Mod**. Pour une première vérification, ouvrez AM01 et compilez le SAIL via **Commands → Compile**. Compilez les autres cartes de campagne avec les commandes du **Wizard**. Le menu utilise le module SAIL compilé pour lire et écrire les statistiques.
4. Lancez le mod depuis `ModLauncher.exe` ou le sélecteur du jeu et commencez une nouvelle partie solo sur une mission compilée. Une fois la mission lancée, ouvrez **StatsCheat**, choisissez un personnage, appliquez une valeur puis cliquez sur **Actualiser** pour la relire.

Pour retirer cette installation, fermez le jeu et l’éditeur, puis retirez `Mods\OWCT_1_0_0` et `Mods\OWCT_1_0_0.ini` du dossier du jeu.

## État des essais

La 1.0.0 reprend le Lua et le module SAIL de la 0.0.10. Le test simulé de la 0.0.10 couvre les sept écritures successives de **all max**, les réglages individuels et l’arrêt en cas de rejet ou d’absence de réponse. Les essais en jeu des versions antérieures ont confirmé la modification des quatre compétences sur AM01 et le tri du camp contrôlé sur RU01. La validation de **all max** en jeu et la persistance des modifications entre les missions restent à faire.
