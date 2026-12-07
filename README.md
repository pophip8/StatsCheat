# StatsCheat pour Original War

StatsCheat ajoute un panneau aux missions solo d’Original War. Sélectionnez un personnage vivant pour modifier ses quatre compétences, sa santé, son endurance et sa dextérité. Utilisez **MAX** pour une statistique ou **all max** pour les sept. Le panneau se déplace et se redimensionne.

La version **1.0.0** reprend la dernière version de développement, la 0.0.10. Elle est distribuée sous forme de sources. L’installation nécessite Original War sous Windows avec le moteur OpenGL/SGUI, Python 3 et l’éditeur du jeu pour compiler les missions. Le build Steam de référence utilise le moteur 3.0.15.360.

- [Installer StatsCheat 1.0.0 et compiler les missions](mods/StatsCheat/versions/1.0.0/README.md)
- [Historique des versions](mods/StatsCheat/README.md)

## English

StatsCheat 1.0.0 adds a movable, resizable panel to single-player missions in Original War. Edit a living character’s four skills, health, stamina, and dexterity, or use **MAX** and **all max** to raise stats to their limits.

[Install from source and compile the missions](mods/StatsCheat/versions/1.0.0/README.en.md)

## Русский

StatsCheat 1.0.0 добавляет в одиночные миссии Original War панель, которую можно перемещать и менять в размере. Выберите живого персонажа, чтобы изменить четыре навыка, здоровье, выносливость и ловкость. Кнопка **MAX** повышает одну характеристику до максимума, а **all max** — все семь.

[Установка из исходников и компиляция миссий](mods/StatsCheat/versions/1.0.0/README.ru.md)

## Atelier de modding

Double-cliquez sur [Atelier-Original-War.cmd](Atelier-Original-War.cmd) pour ouvrir le menu. Le lanceur retrouve Original War dans les bibliothèques Steam et ouvre chaque outil depuis le dossier du jeu. L’installation détectée est en français, build Steam `21128094`, avec l’éditeur `3.0.15.360`.

| Pour | Entrée du menu |
|---|---|
| Créer un mod ou une carte, placer des unités et écrire ou compiler du SAIL | `Editeur` |
| Ouvrir directement la variante OpenGL à interface simplifiée | `EditeurGL` |
| Sélectionner un mod et le lancer dans le jeu | `Mods` |
| Examiner ou extraire des ressources OWP | `Archives` |
| Consulter la syntaxe et les fichiers d’exemple fournis avec le jeu | `AideSAIL` et `SourcesSAIL` |
| Retrouver les mods en cours dans l’installation | `DossierMods` |
| Ouvrir le dossier des utilitaires graphiques fournis | `OutilsGraphiques` |
| Préparer une publication lorsqu’un mod aura été testé | `Workshop` |

Steam fournit aussi `OWPPak.exe` et `OWP_Validator.exe` pour les archives, `GM_Editor.exe` et `GM_Factory.exe` pour les modèles, `XichtEd.exe` pour les portraits, `buded.exe` pour les bâtiments et `grndsec.exe` pour le sol. Le diagnostic inventorie ces exécutables.

## Vérifier l’atelier dans PowerShell

```powershell
.\Atelier-Original-War.cmd -Action Diagnostic
.\Atelier-Original-War.cmd -Action Diagnostic -GamePath 'C:\Steam\steamapps\common\Original War'
```

Le fichier CMD applique `RemoteSigned` uniquement au processus PowerShell qu’il crée. Il accepte aussi les actions du tableau, par exemple `.\Atelier-Original-War.cmd -Action Editeur`.

## Premier test local

1. Dans `Create Mod`, créez un mod d’essai, par exemple `OWAtelierTest`. Choisissez `Select Mod`, puis créez une carte dans le `Wizard`.
2. Ouvrez l’éditeur SAIL de la carte depuis le menu `Windows`. Sauvegardez le code et lancez `Commands → Compile`.
3. Passez en mode jeu avec `Ctrl+E`. Ouvrez ensuite `Mods` pour tester la détection du mod et la mission hors de l’éditeur. Consignez le type de carte, le résultat de compilation et le résultat en jeu.
4. Conservez dans ce projet une copie de `Mods\OWAtelierTest\` et du fichier voisin `Mods\OWAtelierTest.ini` avant les itérations suivantes.

## Vérification du 4 décembre 2026

Le menu et le diagnostic ont été testés. Windows a signalé une fenêtre de l’éditeur OpenGL, de Pak View et d’Original War Workshop. Le lancement du sélecteur a ouvert Original War Launcher. La commande documentée d’OWPPak a généré une archive d’essai à partir d’un fichier temporaire. La compilation d’une carte, son chargement en jeu et l’envoi Workshop restent à tester.

[Sources et procédures de Péon1-outils](docs/SOURCES-OUTILS.md) · [Workshop Original War](https://steamcommunity.com/app/235320/workshop/)
