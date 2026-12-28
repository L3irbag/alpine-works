# Installation

[← Accueil](../README.md) · [English](../README.en.md#install)

## Avant de commencer

- **Dirt Town sur Steam**, sous Windows, version **0.2.0 (d92831bb5c11)**, branche **staging5**.
  Dans Steam : clic droit sur Dirt Town, **Propriétés**, **Bêtas**, puis **staging5**.
- **16 Go de mémoire.** Le pack prend 1,3 Go une fois installé ; prévois 4 Go libres pendant l'installation automatique.
- Le jeu a été **lancé au moins une fois**, puis fermé.

## Installation automatique

1. Télécharge [`AlpineWorks_Installateur.zip`](https://github.com/L3irbag/alpine-works/releases/latest/download/AlpineWorks_Installateur.zip).
2. **Extrais tout le zip** (clic droit, Extraire tout).
3. Double-clique sur **INSTALLER**.

Il trouve ton jeu, vérifie sa version, télécharge le pack (environ 500 Mo), contrôle le fichier et range tout au bon endroit. Si le téléchargement coupe, relance-le : il reprend là où il s'était arrêté.

> [!NOTE]
> Windows peut afficher « Windows a protégé votre ordinateur », parce que l'installateur n'est pas signé. Clique sur **Informations complémentaires**, puis **Exécuter quand même**. Son code se lit en clair dans le dossier [`installateur`](../installateur).

**Tes fichiers sont gardés.** Ce qui était déjà là (un autre `version.dll`, un mod du même nom) part dans un dossier `_avant_alpine_works`, et revient si tu désinstalles.

### Mettre à jour

Relance **INSTALLER**. Il te dit si tu as déjà la dernière version.

### Tout enlever

Lance **DESINSTALLER**. Il enlève le pack et remet tes anciens fichiers. Tes parties restent.

## Installation à la main

Télécharge le pack sur [Nexus Mods](https://www.nexusmods.com/dirttown/mods/806) ou dans les [versions](https://github.com/L3irbag/alpine-works/releases/latest), puis extrais-le.

1. **Le dossier du jeu.** Steam, clic droit sur Dirt Town, **Gérer**, **Parcourir les fichiers locaux**. Tu dois voir `dirttown.exe`.
2. Colle dedans tout ce qu'il y a **dans** `1_DOSSIER_DU_JEU`.
3. **Le dossier de tes données.** `Windows + R`, tape `%APPDATA%\Dirt Town`, puis ouvre le dossier qui porte un numéro.
4. Colle dedans tout ce qu'il y a **dans** `2_DOSSIER_APPDATA`.
5. Lance le jeu. En bas du menu, tu dois lire **Mod Loader active**. Commence une **nouvelle partie** sur Alpine Works.

> [!IMPORTANT]
> **Tu avais une bêta ?** Supprime d'abord `mods\Scripts_Map.zip` et `mods\.unpacked` dans le dossier du jeu, puis les dossiers `mods\agriculture_…` dans le dossier avec ton numéro. L'installateur automatique le fait pour toi.

### Est-ce que tout est au bon endroit ?

```text
Dirt Town\                        (le dossier du jeu)
├─ dirttown.exe
├─ version.dll
├─ mod_configs\mod_loader.ini
└─ mods\heavyworks\heavyworks.dll

%APPDATA%\Dirt Town\ton numéro\
├─ mods\buildwork_village\mod.toml
└─ sites\alpine_works\alpine_works.toml
```

L'erreur la plus courante : coller le dossier `2_DOSSIER_APPDATA` lui-même, au lieu de ce qu'il contient.

## Ça ne marche pas ?

Regarde la page [Dépannage et questions](depannage.md).
