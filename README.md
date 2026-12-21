# nsk-switcher

Sélecteur de fenêtres personnel, basé sur https://github.com/xadacka/omarchy-window-switcher (MIT).

Il liste toutes les fenêtres (tous les espaces, réduites comprises). Une fenêtre
réduite revient sur son espace d'origine. `Desktop`, toujours en dernier, réduit
les fenêtres de l'espace actuel ; rechoisi, il fait revenir celles qui sont encore
réduites. Entre les deux, une fenêtre choisie revient seule.

## Accès

- `Super + Tab` : le sélecteur seul. Raccourci dans `~/.config/hypr/bindings.lua`.
- `Windows` dans le menu d'Omarchy : un sous-menu, déclaré dans
  `~/.config/omarchy/extensions/omarchy-menu.jsonc`.

## Fonctionnement

- `bin/nsk-switcher` : toute la logique, pour les deux accès.
- `Menu.qml` : charge le menu d'Omarchy installé (`/usr/share/omarchy`), sans le
  copier, et lui ajoute la liste du sous-menu `Windows`. Les mises à jour du menu
  arrivent donc toutes seules.
- `BarWidget.qml` : l'icône du menu dans la barre, chargée de la même façon.
- Le plugin remplace `omarchy.menu`, comme le ferait `omarchy plugin clone`. Le
  dossier est lié depuis `~/.config/omarchy/plugins/nsk-switcher`.

Si le menu ne s'ouvre plus après une mise à jour d'Omarchy :
`omarchy plugin disable nsk-switcher` rend le menu d'origine.

Après l'ajout d'un fichier QML ici : `omarchy restart shell`, sinon le shell ne le
voit pas (« File name case mismatch »).

## Réduction des fenêtres

`Super + M` et le bouton « − » : la réduction d'Omarchy. Elle refuse de marcher si
le réglage du dock est `off` : il reste donc sur `hidden`, et c'est le plugin
`omarchy.dock` qui est désactivé.
