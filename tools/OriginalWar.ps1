[CmdletBinding()]
param(
    [ValidateSet('Menu', 'Diagnostic', 'Editeur', 'EditeurGL', 'Mods', 'Archives', 'Workshop', 'AideSAIL', 'SourcesSAIL', 'DossierMods', 'OutilsGraphiques')]
    [string] $Action = 'Diagnostic',
    [string] $GamePath
)

$ErrorActionPreference = 'Stop'

function Get-OriginalWarPath {
    if ($GamePath) {
        return (Resolve-Path -LiteralPath $GamePath).ProviderPath
    }

    $steam = Get-ItemPropertyValue -Path 'HKCU:\Software\Valve\Steam' -Name SteamPath -ErrorAction SilentlyContinue
    if (-not $steam) {
        throw 'Steam introuvable. Indiquez le dossier du jeu avec -GamePath.'
    }

    $libraries = @($steam)
    $libraryIndex = Join-Path $steam 'steamapps\libraryfolders.vdf'
    if (Test-Path -LiteralPath $libraryIndex -PathType Leaf) {
        $libraries += [regex]::Matches((Get-Content -LiteralPath $libraryIndex -Raw), '(?im)^\s*"path"\s+"([^"]+)"') |
            ForEach-Object { $_.Groups[1].Value.Replace('\\', '\') }
    }

    foreach ($library in ($libraries | Select-Object -Unique)) {
        $steamApps = Join-Path $library 'steamapps'
        $manifest = Join-Path $steamApps 'appmanifest_235320.acf'
        if (-not (Test-Path -LiteralPath $manifest -PathType Leaf)) {
            continue
        }

        $folder = [regex]::Match((Get-Content -LiteralPath $manifest -Raw), '(?im)^\s*"installdir"\s+"([^"]+)"')
        if ($folder.Success) {
            $candidate = Join-Path (Join-Path $steamApps 'common') $folder.Groups[1].Value
            if (Test-Path -LiteralPath (Join-Path $candidate 'Owar.exe') -PathType Leaf) {
                return (Resolve-Path -LiteralPath $candidate).ProviderPath
            }
        }
    }

    throw 'Original War (AppID 235320) introuvable dans les bibliotheques Steam. Vous pouvez preciser -GamePath.'
}

$game = Get-OriginalWarPath
if (-not (Test-Path -LiteralPath (Join-Path $game 'Owar.exe') -PathType Leaf)) {
    throw "Le dossier ne contient pas Owar.exe : $game"
}

$actions = [ordered]@{
    Editeur = 'ow_editor.exe'
    EditeurGL = 'ow_editorOGL_SGUI.exe'
    Mods = 'ModLauncher.exe'
    Archives = 'PakView.exe'
    Workshop = 'OWorkshop.exe'
    AideSAIL = 'Help\English\Index.htm'
    SourcesSAIL = 'SAIL\Libraries'
    DossierMods = 'Mods'
    OutilsGraphiques = 'Utils'
}

if ($Action -eq 'Menu') {
    $choices = @('Diagnostic') + @($actions.Keys)
    Write-Host "`nOriginal War - $game`n"
    for ($index = 0; $index -lt $choices.Count; $index++) {
        Write-Host ('  {0}. {1}' -f ($index + 1), $choices[$index])
    }
    $selection = Read-Host 'Choisir un numero (Entree pour quitter)'
    if (-not $selection) {
        return
    }
    $number = 0
    if (-not [int]::TryParse($selection, [ref]$number) -or $number -lt 1 -or $number -gt $choices.Count) {
        throw 'Choix invalide.'
    }
    $Action = $choices[$number - 1]
    if ($Action -eq 'Diagnostic') {
        $pauseAfterDiagnostic = $true
    }
}

if ($Action -eq 'Diagnostic') {
    Write-Output "Original War : $game"
    $manifestPath = Join-Path (Split-Path (Split-Path $game)) 'appmanifest_235320.acf'
    if (Test-Path -LiteralPath $manifestPath -PathType Leaf) {
        $build = [regex]::Match((Get-Content -LiteralPath $manifestPath -Raw), '(?im)^\s*"buildid"\s+"([^"]+)"')
        if ($build.Success) {
            Write-Output "Build Steam : $($build.Groups[1].Value)"
        }
    }
    $paths = @($actions.Values) + @('OWPPak.exe','OWP_Validator.exe','GM_Editor.exe','GM_Factory.exe','XichtEd.exe','buded.exe','grndsec.exe')
    $missing = foreach ($relative in $paths) {
        $path = Join-Path $game $relative
        $item = Get-Item -LiteralPath $path -ErrorAction SilentlyContinue
        if ($item) {
            $version = $item.VersionInfo.FileVersion
            if ($version) {
                Write-Host "  OK       $relative ($version)"
            } else {
                Write-Host "  OK       $relative"
            }
        } else {
            Write-Host "  ABSENT   $relative"
            $relative
        }
    }
    if ($pauseAfterDiagnostic) {
        $null = Read-Host 'Entree pour fermer'
    }
    if ($missing) {
        throw ('Outils ou fichiers absents : ' + ($missing -join ', '))
    }
    return
}

$target = Join-Path $game $actions[$Action]
if (-not (Test-Path -LiteralPath $target)) {
    throw "Introuvable : $target"
}
Start-Process -FilePath $target -WorkingDirectory $game
