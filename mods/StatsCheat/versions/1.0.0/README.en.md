# StatsCheat 1.0.0 for Original War

[Français](README.md) · [Русский](README.ru.md)

StatsCheat lets you select a living human character and edit their stats during a single-player mission. The roster displays available character names and faction emblems, with the player’s side listed first. Drag the title to move the panel or the bottom-right handle to resize it.

| Stat | Accepted values |
|---|---|
| Soldier, engineer, mechanic, and scientist | 0 to 10 |
| Health | 1 to 1,000 |
| Stamina and dexterity | 1 to 20 |

Use the apply button to set a value or **MAX** to set an individual stat to its maximum. The **all max** button handles all seven stats for the selected character. It waits for the game to confirm each update and stops if the game rejects a value or fails to respond.

## Install from source

You need Windows, Original War with the OpenGL/SGUI engine and the game editor, and Python 3. The reference build is the Steam edition with engine version 3.0.15.360.

1. Extract the archive and open PowerShell in the `1.0.0` folder containing `install.py`. If you cloned the repository, look under `mods/StatsCheat/versions`. Keep the folder named `1.0.0` so the installer can identify the version.
2. Replace the example path with your game folder and run the command below. It uses your local game archives to create `Mods\OWCT_1_0_0` and `Mods\OWCT_1_0_0.ini`.

   ```powershell
   python .\install.py 'C:\Steam\steamapps\common\Original War' --install-test
   ```

   Use `--check` in place of `--install-test` to verify generation without installing the mod.

3. Run `ow_editor.exe` from the Original War folder. Choose **StatsCheat 1.0.0 [TEST SAIL]**, then click **Select Mod**. Open AM01 first and compile its SAIL through **Commands → Compile**. Use the **Wizard** commands to compile the other campaign maps. The menu uses the compiled SAIL module to read and update stats.
4. Open the mod through `ModLauncher.exe` or the in-game mod selector and start a new single-player game on a compiled mission. Open **StatsCheat**, select a character, apply a value, then click **Actualiser** to read it back.

To uninstall, close the game and editor, then remove `Mods\OWCT_1_0_0` and `Mods\OWCT_1_0_0.ini` from the game folder.

## Test status

Version 1.0.0 uses the same Lua and SAIL modules as 0.0.10. Simulated tests cover the seven sequential **all max** updates, individual adjustments, and stopping after rejection or a timeout. In-game tests of earlier builds confirmed changes to all four skills in AM01 and roster ordering in RU01. In-game testing of **all max** and whether stat changes carry over between missions is still pending.
