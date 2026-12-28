# Alpine Works - installation automatique. (c) 2026 L3IRBAG
# 1. lit la derniere version sur github.com/L3irbag/alpine-works   2. trouve Dirt Town   3. telecharge le pack et controle son empreinte
# 4. copie la carte et les mods aux bons endroits, en gardant une copie de ce qui etait la avant. Rien n'est envoye sur internet.
# Automatic install: reads the latest version, finds Dirt Town, downloads and checks the pack, copies it, keeps a backup. Nothing is sent.
param([string]$Jeu='', [string]$Donnees='', [string]$Source='', [string]$Travail='', [switch]$Oui)
$ErrorActionPreference='Stop'
$Adresse='https://github.com/L3irbag/alpine-works/releases/latest/download'
$FR=(Get-UICulture).TwoLetterISOLanguageName -eq 'fr'
function T($f,$e){ if($FR){ $f }else{ $e } }
function Dire($t,$c='White'){ Write-Host $t -ForegroundColor $c }
function Fin($t){ Dire ''; Dire $t 'Red'; exit 1 }
function Demander($q){ if($Oui){ return $true }; return ((Read-Host "$q $(T '(o/n)' '(y/n)')") -match '^[oOyY]') }
function Ouvert { return (-not $Jeu -and (Get-Process -Name 'dirttown' -ErrorAction SilentlyContinue)) }

Dire ''; Dire '  ALPINE WORKS' 'Cyan'; Dire (T '  Carte de L3IRBAG pour Dirt Town : installation et mise a jour' '  A Dirt Town map by L3IRBAG: install and update'); Dire ''
if(Ouvert){ Fin (T 'Dirt Town est ouvert. Ferme le jeu, puis relance INSTALLER.' 'Dirt Town is running. Close the game, then run INSTALLER again.') }

# 1. la derniere version
try{
    if($Source){ $texte=[IO.File]::ReadAllText((Join-Path $Source 'version.json')) }
    else{
        [Net.ServicePointManager]::SecurityProtocol=[Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        $web=New-Object Net.WebClient; $web.Encoding=[Text.Encoding]::UTF8; $web.Proxy.Credentials=[Net.CredentialCache]::DefaultCredentials
        $texte=$web.DownloadString("$Adresse/version.json")
    }
    $v=$texte.TrimStart([char]0xFEFF) | ConvertFrom-Json
}catch{ Fin ((T 'Impossible de lire la derniere version sur GitHub. Verifie ta connexion, puis relance. ' 'Cannot read the latest version on GitHub. Check your connection, then try again. ')+$_.Exception.Message) }
if("$($v.fichier)" -notmatch '^[A-Za-z0-9._-]+\.zip$' -or "$($v.sha256)" -notmatch '^[0-9A-Fa-f]{64}$'){ Fin (T 'La fiche de version est abimee. Previens L3IRBAG.' 'The version file is damaged. Please tell L3IRBAG.') }
Dire "$(T 'Version  ' 'Version  '): $($v.version) ($($v.date))"

# 2. le dossier du jeu (bibliotheques Steam)
$aLaMain=[bool]$Jeu
if(-not $Jeu){
    $racines=@()
    foreach($r in @(@('HKCU:\Software\Valve\Steam','SteamPath'),@('HKLM:\SOFTWARE\WOW6432Node\Valve\Steam','InstallPath'))){
        try{ $x=(Get-ItemProperty -Path $r[0] -ErrorAction Stop).($r[1]); if($x){ $racines+=($x -replace '/','\') } }catch{}
    }
    $racines+='C:\Program Files (x86)\Steam'
    $toutes=@($racines)
    foreach($r in $racines){
        $f=Join-Path $r 'steamapps\libraryfolders.vdf'
        if(Test-Path -LiteralPath $f){ foreach($m in [regex]::Matches((Get-Content -LiteralPath $f -Raw -Encoding UTF8),'"path"\s+"([^"]+)"')){ $toutes+=$m.Groups[1].Value.Replace('\\','\') } }
    }
    foreach($r in $toutes){ $p=Join-Path $r 'steamapps\common\Dirt Town'; if(Test-Path -LiteralPath (Join-Path $p 'dirttown.exe')){ $Jeu=$p; break } }
    if(-not $Jeu){
        Dire (T 'Je ne trouve pas Dirt Town.' 'Dirt Town was not found.') 'Yellow'
        $Jeu=(Read-Host (T 'Colle ici le dossier du jeu (Steam > clic droit sur Dirt Town > Gerer > Parcourir les fichiers locaux)' 'Paste the game folder here (Steam > right-click Dirt Town > Manage > Browse local files)')).Trim('"',' ')
    }
}
if(-not $Jeu -or -not (Test-Path -LiteralPath (Join-Path $Jeu 'dirttown.exe'))){ Fin "$(T 'dirttown.exe n''est pas dans' 'dirttown.exe is not in') : $Jeu" }
Dire "$(T 'Jeu      ' 'Game     '): $Jeu"

# 3. la version du jeu
$h=(Get-FileHash -LiteralPath (Join-Path $Jeu 'dirttown.exe') -Algorithm SHA256).Hash
if($h -ne $v.jeu_sha256){
    Dire ''
    Dire (T 'ATTENTION : ton jeu n''est pas dans la version prevue pour ce pack.' 'WARNING: your game is not the version this pack was made for.') 'Yellow'
    Dire "  $(T 'Version attendue' 'Expected version') : $($v.jeu), $(T 'branche Steam' 'Steam branch') $($v.branche)"
    Dire (T '  Steam : clic droit sur Dirt Town > Proprietes > Betas, choisis cette branche, laisse la mise a jour se faire.' '  Steam: right-click Dirt Town > Properties > Betas, choose this branch, let it update.')
    Dire (T '  Si ton jeu est plus recent que le pack, attends la prochaine version : la carte et les scripts risquent de ne pas marcher.' '  If your game is newer than the pack, wait for the next version: the map and scripts may not work.')
    if(-not (Demander (T 'Installer quand meme ?' 'Install anyway?'))){ Fin (T 'Rien n''a ete installe.' 'Nothing was installed.') }
}else{ Dire (T 'Le jeu est dans la bonne version.' 'Your game is the right version.') 'DarkGray' }

# 4. le dossier des donnees (un par compte Steam)
if(-not $Donnees){
    $base=Join-Path $env:APPDATA 'Dirt Town'
    $c=@(); if(Test-Path -LiteralPath $base){ $c=@(Get-ChildItem -LiteralPath $base -Directory | Where-Object { $_.Name -match '^\d{4,}$' }) }
    if($c.Count -eq 0){ Fin (T 'Le jeu n''a pas encore cree ses dossiers. Lance Dirt Town une fois, quitte-le, puis relance INSTALLER.' 'The game has not created its folders yet. Run Dirt Town once, quit, then run INSTALLER again.') }
    $actif=0; try{ $actif=(Get-ItemProperty 'HKCU:\Software\Valve\Steam\ActiveProcess' -ErrorAction Stop).ActiveUser }catch{}
    $x=$c | Where-Object { $_.Name -eq "$actif" } | Select-Object -First 1
    if(-not $x){ $x=$c | Sort-Object LastWriteTime -Descending | Select-Object -First 1 }
    $Donnees=$x.FullName
}
Dire "$(T 'Donnees  ' 'Data     '): $Donnees"

# 5. ce qui est deja installe
$journal=Join-Path $Donnees 'alpine_works_beta.json'; $ancien=@{}; $avantV=''
if(Test-Path -LiteralPath $journal){ try{ $j=[IO.File]::ReadAllText($journal).TrimStart([char]0xFEFF) | ConvertFrom-Json; $avantV="$($j.version)"; foreach($l in $j.elements){ $ancien[$l.dst]=$l.avant } }catch{ Fin (T "Le journal de l'installation precedente est illisible : $journal" "The previous install record cannot be read: $journal") } }
if($avantV -eq $v.version){ Dire ''; Dire (T 'Tu as deja la derniere version.' 'You already have the latest version.') 'Green'; if(-not (Demander (T 'La reinstaller ?' 'Install it again?'))){ exit 0 } }
elseif($avantV){ Dire "$(T 'Installee' 'Installed'): $avantV" }

# 6. la place sur le disque : le zip et sa copie ouverte, puis les fichiers installes
if(-not $Travail){ $Travail=Join-Path $env:LOCALAPPDATA 'AlpineWorks_installation' }
New-Item -ItemType Directory -Force -Path $Travail | Out-Null
$zip=Join-Path $Travail $v.fichier; $partiel="$zip.partiel"; $ouvert=Join-Path $Travail 'contenu'
$mo=[math]::Round($v.taille/1MB); $besoin=@{}
foreach($q in @(@($Travail,($v.taille+$v.installe)),@($Donnees,$v.installe))){ $d=[IO.Path]::GetPathRoot($q[0]); $besoin[$d]=[double]$besoin[$d]+$q[1] }
foreach($d in $besoin.Keys){ try{ $libre=(New-Object IO.DriveInfo $d).AvailableFreeSpace }catch{ continue }; if($libre -lt $besoin[$d]){ Fin "$(T 'Pas assez de place sur' 'Not enough space on') $d : $([math]::Round($besoin[$d]/1GB,1)) Go / GB $(T 'necessaires' 'needed'), $([math]::Round($libre/1GB,1)) $(T 'libres' 'free')." } }
Dire ''
if(-not (Demander "$(T 'Telecharger et installer' 'Download and install') ($mo $(T 'Mo' 'MB')) ?")){ Fin (T 'Rien n''a ete installe.' 'Nothing was installed.') }

# 7. le telechargement ; coupe, il reprend ou il s'etait arrete
function Bon($f){ return ((Test-Path -LiteralPath $f) -and (Get-Item -LiteralPath $f).Length -eq $v.taille -and (Get-FileHash -LiteralPath $f -Algorithm SHA256).Hash -eq $v.sha256) }
if(-not (Bon $zip)){
    if(Test-Path -LiteralPath $zip){ Remove-Item -LiteralPath $zip -Force }
    if($Source){ Copy-Item -LiteralPath (Join-Path $Source $v.fichier) -Destination $partiel -Force }
    else{
        Dire (T 'Telechargement...' 'Downloading...')
        if((Test-Path -LiteralPath $partiel) -and (Get-Item -LiteralPath $partiel).Length -ge $v.taille){ Remove-Item -LiteralPath $partiel -Force }
        $curl=Join-Path $env:SystemRoot 'System32\curl.exe'
        if(Test-Path -LiteralPath $curl){
            & $curl -L --fail --retry 5 --retry-delay 3 -C - -# -o $partiel "$Adresse/$($v.fichier)"
            if($LASTEXITCODE -ne 0){ Fin (T 'Le telechargement s''est arrete. Relance INSTALLER : il reprendra au meme endroit.' 'The download stopped. Run INSTALLER again: it will resume.') }
        }else{ try{ $web.DownloadFile("$Adresse/$($v.fichier)",$partiel) }catch{ Fin ((T 'Le telechargement a echoue. ' 'The download failed. ')+$_.Exception.Message) } }
    }
    Dire (T 'Controle du fichier...' 'Checking the file...')
    if(-not (Bon $partiel)){ Remove-Item -LiteralPath $partiel -Force; Fin (T 'Le fichier telecharge est abime, je l''ai efface. Relance INSTALLER.' 'The downloaded file is damaged and was deleted. Run INSTALLER again.') }
    Move-Item -LiteralPath $partiel -Destination $zip
}
Dire (T 'Ouverture du pack...' 'Extracting...')
if(Test-Path -LiteralPath $ouvert){ Remove-Item -LiteralPath $ouvert -Recurse -Force }
Add-Type -AssemblyName System.IO.Compression.FileSystem; [IO.Compression.ZipFile]::ExtractToDirectory($zip,$ouvert)
$racine=@($ouvert)+@(Get-ChildItem -LiteralPath $ouvert -Directory | ForEach-Object FullName) | Where-Object { Test-Path -LiteralPath (Join-Path $_ '1_DOSSIER_DU_JEU') } | Select-Object -First 1
if(-not $racine){ Fin (T 'Le pack est incomplet. Previens L3IRBAG.' 'The pack is incomplete. Please tell L3IRBAG.') }
$D1=Join-Path $racine '1_DOSSIER_DU_JEU'; $D2=Join-Path $racine '2_DOSSIER_APPDATA'
if(-not (Test-Path -LiteralPath (Join-Path $D1 'version.dll')) -or -not (Test-Path -LiteralPath (Join-Path $D2 'sites\alpine_works\alpine_works.toml'))){ Fin (T 'Le pack est incomplet. Previens L3IRBAG.' 'The pack is incomplete. Please tell L3IRBAG.') }
if(-not $aLaMain -and (Get-Process -Name 'dirttown' -ErrorAction SilentlyContinue)){ Fin (T 'Dirt Town est ouvert. Ferme le jeu, puis relance INSTALLER (le pack est deja telecharge).' 'Dirt Town is running. Close it, then run INSTALLER again (the pack is already downloaded).') }

# 8. ce qu'il y a a copier
$plan=@()
function Ajouter($src,$dst){ $script:plan+=[pscustomobject]@{Src=$src;Dst=$dst} }
Ajouter (Join-Path $D1 'version.dll') (Join-Path $Jeu 'version.dll')
Get-ChildItem -LiteralPath (Join-Path $D1 'mods') | ForEach-Object { Ajouter $_.FullName (Join-Path $Jeu "mods\$($_.Name)") }
Get-ChildItem -LiteralPath (Join-Path $D2 'sites') -Directory | ForEach-Object { Ajouter $_.FullName (Join-Path $Donnees "sites\$($_.Name)") }
$ws=Test-Path -LiteralPath (Join-Path $Donnees 'mods\westernstar4964')      # il contient deja le Peterbilt : le jeu refuse deux fois le meme camion
Get-ChildItem -LiteralPath (Join-Path $D2 'mods') -Directory | Where-Object { -not ($ws -and $_.Name -eq 'peterbilt389') } | ForEach-Object { Ajouter $_.FullName (Join-Path $Donnees "mods\$($_.Name)") }

# 9. copie ; ce qui existait deja part dans un dossier de sauvegarde
$date=Get-Date -Format 'yyyy-MM-dd_HHmmss'; $svJ=Join-Path $Jeu "_avant_alpine_works\$date"; $svD=Join-Path $Donnees "_avant_alpine_works\$date"
$script:lignes=@(); $n=0; $ini=Join-Path $Jeu 'mod_configs\mod_loader.ini'; $hw=Join-Path $Jeu 'mod_configs\heavyworks.ini'
function DeCote($p){                                                        # met de cote ce que le joueur avait, rend l'endroit de la copie
    $dansJeu=$p.StartsWith($Jeu); $sv=if($dansJeu){$svJ}else{$svD}; $rac=if($dansJeu){$Jeu}else{$Donnees}
    $avant=Join-Path $sv $p.Substring($rac.Length).TrimStart('\','/')
    New-Item -ItemType Directory -Force -Path (Split-Path $avant) | Out-Null; Move-Item -LiteralPath $p -Destination $avant; return $avant
}
function Noter($dst,$avant){ $script:lignes+=[pscustomobject]@{dst=$dst;avant=$avant} }
try{
    # des mods renommes ou reunis depuis : laisses en place, le jeu les chargerait en double
    $vieux=@($v.perimes_jeu | Where-Object { $_ } | ForEach-Object { Join-Path $Jeu "mods\$_" })+@($v.perimes_donnees | Where-Object { $_ } | ForEach-Object { Join-Path $Donnees "mods\$_" })
    foreach($p in $vieux){
        if(-not (Test-Path -LiteralPath $p)){ continue }
        if($ancien.ContainsKey($p)){ Remove-Item -LiteralPath $p -Recurse -Force }else{ Noter $p (DeCote $p) }
    }
    foreach($p in $plan){
        $avant=''; $n++; Write-Progress -Activity (T 'Copie en cours' 'Copying') -Status (Split-Path $p.Dst -Leaf) -PercentComplete (100*$n/$plan.Count)
        if($ancien.ContainsKey($p.Dst)){                                    # pose par une version precedente : on remplace, la vraie copie d'avant reste la premiere
            $avant=$ancien[$p.Dst]; if(Test-Path -LiteralPath $p.Dst){ Remove-Item -LiteralPath $p.Dst -Recurse -Force }
        }elseif(Test-Path -LiteralPath $p.Dst){ $avant=DeCote $p.Dst }
        New-Item -ItemType Directory -Force -Path (Split-Path $p.Dst) | Out-Null
        Noter $p.Dst $avant                                                 # note avant de copier : coupe au milieu, DESINSTALLER sait quoi enlever
        Copy-Item -LiteralPath $p.Src -Destination $p.Dst -Recurse -Force
    }
    Write-Progress -Activity (T 'Copie en cours' 'Copying') -Completed; Dire "  $n $(T 'elements copies' 'items copied')" 'DarkGray'
    # l'eclairage regle pour la carte, seulement si HeavyWorks n'a jamais tourne ici
    if($ancien.ContainsKey($hw)){ Noter $hw $ancien[$hw] }
    elseif(-not (Test-Path -LiteralPath $hw)){ New-Item -ItemType Directory -Force -Path (Split-Path $hw) | Out-Null; Copy-Item -LiteralPath (Join-Path $D1 'mod_configs\heavyworks.ini') -Destination $hw; Noter $hw '' }
    # trois reglages du Mod Loader dont la carte a besoin (l'ancien fichier est garde)
    New-Item -ItemType Directory -Force -Path (Split-Path $ini) | Out-Null
    $texte=''; if(Test-Path -LiteralPath $ini){ $texte=[IO.File]::ReadAllText($ini) }
    if($ancien.ContainsKey($ini)){ Noter $ini $ancien[$ini] }
    else{
        $avant=''
        if(Test-Path -LiteralPath $ini){ $avant=Join-Path $svJ 'mod_configs\mod_loader.ini'; New-Item -ItemType Directory -Force -Path (Split-Path $avant) | Out-Null; Copy-Item -LiteralPath $ini -Destination $avant }
        Noter $ini $avant
    }
    foreach($k in 'extended luau','spawner','no machine limit'){
        $re="(?im)^[ \t]*$k[ \t]*=[^\r\n]*"
        if($texte -match $re){ $texte=[regex]::Replace($texte,$re,"$k = true") }else{ if($texte -and -not $texte.EndsWith("`n")){ $texte+="`r`n" }; $texte+="$k = true`r`n" }
    }
    [IO.File]::WriteAllText($ini,$texte,(New-Object Text.UTF8Encoding($false)))
    # la copie que le Mod Loader avait faite des anciens scripts de la beta
    foreach($x in 'Scripts_Map','Scripts_Map.stamp'){ $y=Join-Path $Jeu "mods\.unpacked\$x"; if(Test-Path -LiteralPath $y){ Remove-Item -LiteralPath $y -Recurse -Force } }
    # ce qu'une version d'avant avait pose et qui n'est plus dans celle-ci : enleve ; s'il y avait un fichier du joueur, il revient
    foreach($k in @($ancien.Keys)){
        if($script:lignes | Where-Object { $_.dst -eq $k }){ continue }
        if($vieux -contains $k){ if($ancien[$k]){ Noter $k $ancien[$k] }; continue }
        if(Test-Path -LiteralPath $k){ Remove-Item -LiteralPath $k -Recurse -Force }
        if($ancien[$k] -and (Test-Path -LiteralPath $ancien[$k])){ Move-Item -LiteralPath $ancien[$k] -Destination $k }
    }
    $fini=$true
}catch [System.UnauthorizedAccessException]{
    Dire ''; Dire $_.Exception.Message 'Yellow'
    Fin (T 'Windows refuse d''ecrire dans le dossier du jeu. Clic droit sur INSTALLER > Executer en tant qu''administrateur.' 'Windows refuses to write in the game folder. Right-click INSTALLER > Run as administrator.')
}finally{
    # le journal est ecrit meme si la copie s'arrete au milieu ; ce qui n'a pas encore ete touche y reste
    if(-not $fini){ foreach($k in @($ancien.Keys)){ if(-not ($script:lignes | Where-Object { $_.dst -eq $k })){ Noter $k $ancien[$k] } } }
    [pscustomobject]@{version=$(if($fini){$v.version}else{'incomplete'});jeu=$Jeu;elements=$script:lignes} | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath $journal -Encoding UTF8
}
try{ Remove-Item -LiteralPath $ouvert -Recurse -Force; Remove-Item -LiteralPath $zip -Force; if(-not (Get-ChildItem -LiteralPath $Travail -Force)){ Remove-Item -LiteralPath $Travail -Force } }catch{}

Dire ''; Dire (T 'C''est installe.' 'Installed.') 'Green'
Dire (T '  1. Lance Dirt Town. En bas du menu il doit y avoir : Mod Loader active.' '  1. Start Dirt Town. The bottom of the menu must say: Mod Loader active.')
Dire (T '  2. Lance une NOUVELLE partie sur Alpine Works (dans tes cartes). Le premier lancement est un peu plus long.' '  2. Start a NEW game on Alpine Works (in your maps). The first launch takes a little longer.')
Dire (T '  Pour mettre a jour plus tard : relance INSTALLER. Pour tout enlever : DESINSTALLER.' '  To update later: run INSTALLER again. To remove everything: DESINSTALLER.')
if(Test-Path -LiteralPath $svJ){ Dire "  $(T 'Tes anciens fichiers du jeu' 'Your previous game files') : $svJ" 'DarkGray' }
if(Test-Path -LiteralPath $svD){ Dire "  $(T 'Tes anciens mods' 'Your previous mods') : $svD" 'DarkGray' }
exit 0
