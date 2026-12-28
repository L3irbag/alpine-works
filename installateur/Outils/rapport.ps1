# Alpine Works - range les journaux du jeu dans un zip sur le Bureau, a joindre a un bug sur GitHub. (c) 2026 L3IRBAG
param([string]$Jeu='', [string]$Base='', [string]$Sortie='')
$ErrorActionPreference='Stop'
if(-not $Base){ $Base=Join-Path $env:APPDATA 'Dirt Town' }
if(-not $Sortie){ $Sortie=[Environment]::GetFolderPath('Desktop') }
$j=Get-ChildItem -Path (Join-Path $Base '*\alpine_works_beta.json') -ErrorAction SilentlyContinue | Select-Object -First 1
$l=@('dirttown.log','dirttown.prev.log' | ForEach-Object { Join-Path $Base $_ })
$compte=if($j){ $j.DirectoryName }else{ Get-ChildItem -LiteralPath $Base -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '^\d{4,}$' } | Sort-Object LastWriteTime -Descending | Select-Object -First 1 | ForEach-Object FullName }
if($j -and -not $Jeu){ $Jeu=(Get-Content -LiteralPath $j.FullName -Raw | ConvertFrom-Json).jeu }
if(-not $Jeu){                                      # installe a la main : on cherche le jeu dans les bibliotheques Steam
    $racines=@(); foreach($r in @(@('HKCU:\Software\Valve\Steam','SteamPath'),@('HKLM:\SOFTWARE\WOW6432Node\Valve\Steam','InstallPath'))){ try{ $v=(Get-ItemProperty -Path $r[0] -ErrorAction Stop).($r[1]); if($v){ $racines+=($v -replace '/','\') } }catch{} }
    $racines+='C:\Program Files (x86)\Steam'; $toutes=@($racines)
    foreach($r in $racines){ $f=Join-Path $r 'steamapps\libraryfolders.vdf'; if(Test-Path -LiteralPath $f){ foreach($m in [regex]::Matches((Get-Content -LiteralPath $f -Raw),'"path"\s+"([^"]+)"')){ $toutes+=$m.Groups[1].Value.Replace('\\','\') } } }
    foreach($r in $toutes){ $p=Join-Path $r 'steamapps\common\Dirt Town'; if(Test-Path -LiteralPath (Join-Path $p 'dirttown.exe')){ $Jeu=$p; break } }
}
if($Jeu){ $l+=Join-Path $Jeu 'mods\modloader.log' }
if($compte){
    $l+=@(Get-ChildItem -Path (Join-Path $compte 'log\run.*.log') -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 2 | ForEach-Object FullName)
}
$l=@($l | Where-Object { Test-Path -LiteralPath $_ })
if($l.Count -eq 0){ Write-Host 'Aucun journal trouve : lance le jeu une fois. / No log found: run the game once.' -ForegroundColor Red; exit 1 }
$t=Join-Path ([IO.Path]::GetTempPath()) ('alpine_'+[guid]::NewGuid().ToString('N')); New-Item -ItemType Directory -Path $t | Out-Null
# GitHub est public : nom Windows, nom du PC et numeros de compte Steam sont effaces de la copie (les vrais journaux ne changent pas)
$cache=@($env:USERNAME,$env:COMPUTERNAME | Where-Object { $_ -and $_.Length -ge 3 }); if($compte){ $cache+=Split-Path $compte -Leaf }
foreach($f in $l){
    $s=New-Object IO.FileStream($f,[IO.FileMode]::Open,[IO.FileAccess]::Read,[IO.FileShare]'ReadWrite,Delete'); $r=New-Object IO.StreamReader($s,[Text.Encoding]::UTF8); $x=$r.ReadToEnd(); $r.Close()
    $x=[regex]::Replace($x,'7656119\d{10}','<steam>')
    foreach($c in $cache){ $x=[regex]::Replace($x,[regex]::Escape($c),'<masque>','IgnoreCase') }
    [IO.File]::WriteAllText((Join-Path $t (Split-Path $f -Leaf)),$x,(New-Object Text.UTF8Encoding($false)))
}
$z=Join-Path $Sortie ('Alpine_Works_bug_'+(Get-Date -Format 'yyyy-MM-dd_HHmm')+'.zip')
Compress-Archive -Path (Join-Path $t '*') -DestinationPath $z -Force
Remove-Item -LiteralPath $t -Recurse -Force
Write-Host ''; Write-Host "Zip pret / ready : $z" -ForegroundColor Green
Write-Host 'Ton nom Windows, le nom de ton PC et ton numero Steam y sont deja effaces. Joins-le a ton bug avec une capture.'
Write-Host 'Your Windows name, PC name and Steam number are already removed. Attach it to your bug with a screenshot.'
exit 0
