# Dépannage et questions

[← Accueil](../README.md) · [English](../README.en.md#troubleshooting)

## Quand ça ne marche pas

| Ce que tu vois | Quoi faire |
|---|---|
| Pas de « Mod Loader active » dans le menu | `version.dll` n'est pas à côté de `dirttown.exe`, ou ton antivirus l'a mis en quarantaine. |
| Alpine Works n'est pas dans la liste des cartes | La carte est dans le mauvais dossier. Elle va dans le dossier **avec ton numéro**, pas dans celui du jeu. |
| La carte est refusée au chargement | Vérifie que le jeu est sur **staging5**, et que `mod_configs\mod_loader.ini` contient `extended luau = true`. |
| La carte est là, mais `X`, `P` et `F7` ne font rien | Les dossiers de scripts manquent dans le `mods` du jeu, ou le jeu n'a pas la bonne version. |
| « Building mod pictures » pendant un moment | Le jeu refait des photos de véhicules. Laisse-le finir, il ne le fait qu'une fois. |
| Il manque des bâtiments ou des véhicules | Un dossier n'a pas été copié. Relance INSTALLER, ou recopie `2_DOSSIER_APPDATA`. |
| Ça marchait, puis plus rien après une mise à jour de Steam | Le pack est fait pour une seule version du jeu. Attends la version suivante. |
| L'installateur dit « accès refusé » | Clic droit sur INSTALLER, **Exécuter en tant qu'administrateur**. |
| L'installateur ne trouve pas le jeu | Colle-lui le dossier du jeu : Steam, clic droit sur Dirt Town, Gérer, Parcourir les fichiers locaux. |

## Le jeu rame

- Garde la fenêtre du jeu **au premier plan** : derrière un autre programme, Windows la ralentit et les à-coups arrivent.
- En **hiver**, les images par seconde baissent. `P`, puis `S` pour changer le temps.
- Beaucoup d'engins posés au même endroit coûtent cher : range ceux qui ne servent pas.
- Dans les options du jeu, passer d'Ultra à **Élevé** fait gagner beaucoup.

## Questions

**Est-ce que je peux jouer à plusieurs ?**
La carte n'a jamais été essayée à plusieurs. Certains mods ne marchent que chez l'hôte, et la neige se met en pause.

**Est-ce que ça touche aux fichiers du jeu ?**
Non. Le pack ajoute des fichiers, il n'en modifie aucun.

**Mes parties sont perdues si je désinstalle ?**
Non, elles restent. Mais une partie commencée sur Alpine Works a besoin du pack pour se rouvrir.

**HeavyWorks, c'est quoi ?**
Le panneau de réglages (`F7`) : les touches de tous les mods au même endroit, et un trainer. Tu peux jouer sans jamais l'ouvrir.

**Les mods sont en français ou en anglais ?**
Ils suivent la langue du jeu : français si le jeu est en français, anglais sinon.

**Je peux utiliser tes véhicules sur une autre carte ?**
Oui, dans ton jeu. En revanche, ne les remets pas en ligne.

**J'ai déjà le Western Star 4964.**
Il contient déjà le Peterbilt, et le jeu refuse deux fois le même camion. L'installateur le voit et ne met pas le Peterbilt en double. À la main, n'installe pas le dossier `peterbilt389`.

## On le sait déjà

- Quelques sapins tombent tout seuls au chargement.
- Beaucoup de machines sont toutes neuves et ont peu roulé. Dis-moi celles qui se conduisent mal, qui tremblent ou qui ne font pas leur travail.

## Signaler un bug

1. Avant de relancer le jeu, double-clique sur **SIGNALER_UN_BUG** (dans le zip de l'installateur). Il met les journaux du jeu dans un zip sur ton Bureau, en effaçant ton nom Windows et ton numéro Steam.
2. [Ouvre une fiche de bug](https://github.com/L3irbag/alpine-works/issues/new/choose), avec une capture d'écran et le zip.
