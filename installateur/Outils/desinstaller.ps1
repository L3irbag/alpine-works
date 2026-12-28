# Alpine Works - enleve le pack et remet ce qui etait la avant. (c) 2026 L3IRBAG
# Removes the pack and puts back what was there before.
param([string]$Donnees='', [switch]$Oui)
$ErrorActionPreference='Stop'
$FR=(Get-UICulture).TwoLetterISOLanguageName -eq 'fr'
function T($f,$e){ if($FR){ $f }else{ $e } }
function Dire($t,$c='White'){ Write-Host $t -ForegroundColor $c }
function Fin($t){ Dire ''; Dire $t 'Red'; exit 1 }
function Lire($f){ [IO.File]::ReadAllText($f).TrimStart([char]0xFEFF) | ConvertFrom-Json }
Dire ''; Dire (T '  ALPINE WORKS - desinstallation' '  ALPINE WORKS - uninstall') 'Cyan'; Dire ''
if(-not $Donnees -and (Get-Process -Name 'dirttown' -ErrorAction SilentlyContinue)){ Fin (T 'Dirt Town est ouvert. Ferme le jeu, puis relance DESINSTALLER.' 'Dirt Town is running. Close the game, then run DESINSTALLER again.') }
if($Donnees){ $j=@(Join-Path $Donnees 'alpine_works_beta.json') }else{ $j=@(Get-ChildItem -Path (Join-Path $env:APPDATA 'Dirt Town\*\alpine_works_beta.json') -ErrorAction SilentlyContinue | ForEach-Object FullName) }
$j=@($j | Where-Object { Test-Path -LiteralPath $_ })
if($j.Count -eq 0){ Fin (T 'Alpine Works n''a pas ete installe avec INSTALLER sur ce PC. Installe a la main : suis la page Installation, partie Tout enlever.' 'Alpine Works was not installed with INSTALLER on this PC. Installed by hand: see the Installation page.') }
if(-not $Oui -and (Read-Host (T 'Enlever Alpine Works et remettre tes anciens fichiers ? Tes parties sauvegardees restent. (o/n)' 'Remove Alpine Works and put your previous files back? Your saves stay. (y/n)')) -notmatch '^[oOyY]'){ Fin (T 'Rien n''a ete change.' 'Nothing was changed.') }
foreach($f in $j){
    $d=Lire $f
    foreach($e in @($d.elements)){
        if(Test-Path -LiteralPath $e.dst){ Remove-Item -LiteralPath $e.dst -Recurse -Force }
        if($e.avant -and (Test-Path -LiteralPath $e.avant)){ Move-Item -LiteralPath $e.avant -Destination $e.dst; Dire "  $(T 'remis ' 'restored') $(Split-Path $e.dst -Leaf)" 'DarkGray' }else{ Dire "  $(T 'enleve' 'removed ') $(Split-Path $e.dst -Leaf)" 'DarkGray' }
    }
    foreach($x in 'Scripts_Map','Scripts_Map.stamp'){ $y=Join-Path $d.jeu "mods\.unpacked\$x"; if(Test-Path -LiteralPath $y){ Remove-Item -LiteralPath $y -Recurse -Force } }
    # le petit mod que HeavyWorks fabrique tout seul (caisse en bois), s'il ne sert plus
    $o=Join-Path (Split-Path $f) 'mods\objets_perso'
    if((Test-Path -LiteralPath (Join-Path $o 'mod.toml')) -and -not (Test-Path -LiteralPath (Join-Path $d.jeu 'mods\heavyworks')) -and ((Get-Content -LiteralPath (Join-Path $o 'mod.toml') -Raw) -match 'Fait par HeavyWorks')){ Remove-Item -LiteralPath $o -Recurse -Force }
    Remove-Item -LiteralPath $f
}
Dire ''; Dire (T 'C''est fait. Tes parties et tes reglages n''ont pas ete touches.' 'Done. Your saves and settings were not touched.') 'Green'
exit 0
