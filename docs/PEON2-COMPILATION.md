# Compilation et contrôle des premières missions

Essais du 4 décembre 2026 avec Original War 3.0.15.360, OpenGL/SGUI, dans `OWCheatMenuTest` et sous un nouveau profil de test `OWCheatTest`. Aucune sauvegarde utilisateur n'a été chargée, effacée ou écrasée.

## AM01

- Sans `code.bin`, la copie initiale affiche le bouton StatsCheat et le terrain est presque entièrement noir. Les personnages et le premier objectif ne s'affichent pas.
- En ajoutant le `code.bin` d'origine extrait de `Patch1.OWP` dans le même dossier de test, la scène d'ouverture montre les personnages et les installations, puis le jeu affiche l'objectif « Rendez-vous à l'EONIS ».
- Le panneau affiche ensuite « Module SAIL indisponible ». Le binaire témoin contient le scénario d'origine. Le module StatsCheat reste à compiler avant de vérifier une modification de statistique.

## RU01

- Avec son `code.bin` d'origine, la scène dans la neige montre la formation et son mouvement vers le TAWAR. La transition atteint l'écran de briefing de la suite, situé deux millions d'années dans le passé.
- Le scénario source d'origine `main.src` a été comparé octet pour octet à `Patch1.OWP`, comme `main.src` et `sa.src` pour AM01. Dans les deux `sources.txt`, la seule différence constatée est l'ajout de `ENABLED OWCheat`.

## Binaires de contrôle

| Carte | Octets | SHA-256 du binaire d'origine |
|---|---:|---|
| AM01 | 11 175 | `4a35784706cd3b580c806769174e268195ab4e6f4a9cfa8c0c31d901821a6a19` |
| RU01 | 4 794 | `f1dd29892d5e486dee37896f677867f67b457a4750395fbe6c8f0a3fa8e57d2d` |

## Blocage de compilation

Le parcours officiel passe par le Wizard ou par **Commands → Compile** dans l'éditeur SAIL. Sur cette installation, `ow_editor.exe`, `ow_editorOGL.exe` et `ow_editorDD.exe` délèguent tous à `ow_editorOGL_SGUI.exe`. Lancé depuis le dossier du jeu, le processus SGUI a répondu avec une fenêtre Win32 intitulée `Original War Ed`, absente des inventaires de fenêtres de Computer Use et de CUA. Le jeu SGUI était ciblable avec le même outil. Aucun résultat du compilateur et aucun nouveau `code.bin` contenant `OWCheat` n'ont été obtenus. [Historique OWSupport](https://original-war.net/articles/patcheshistory/) · [Commandes de l'éditeur SAIL](https://danielgabrys.eu/wp-content/uploads/files/zone_edytor_kurs_v1.1.pdf#page=34)

## État de la copie de test

L'installation de travail `OWCheatMenuTest` contient 60 modules `OWCheat.src` au même SHA-256 que les sources projet, le Lua synchronisé, les 60 binaires d'origine et 40 index `libarysources.txt` d'origine, dont 39 référencent `GlobalSA`. Son libellé est **StatsCheat [TEST SAIL]**. Le descripteur du mod initial `OWCheatMenu.ini` était absent du répertoire `Mods` au dernier contrôle.

La validation doit compiler AM01 et RU01 avec leurs sources de scénario, relever le résultat de compilation et les nouveaux hachages, puis vérifier les événements d'ouverture et l'application d'une statistique sur une nouvelle partie. Les hachages ci-dessus identifient les témoins issus des archives.
