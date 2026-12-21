# nsk-switcher

Sélecteur de fenêtres personnel, basé sur https://github.com/xadacka/omarchy-window-switcher (MIT).

- `Super + Tab` : liste toutes les fenêtres (tous les espaces, réduites comprises),
  dans le menu d'Omarchy. Une fenêtre réduite revient sur son espace d'origine.
  `Desktop`, toujours en dernier, réduit les fenêtres de l'espace actuel ; rechoisi
  tant que l'espace est vide, il les fait revenir.
- `Super + M` et le bouton « − » : la réduction d'Omarchy. Elle refuse de marcher
  si le réglage du dock est `off` : il reste donc sur `hidden`, et c'est le plugin
  `omarchy.dock` qui est désactivé.
- Script : `bin/nsk-switcher`.
- Raccourcis dans `~/.config/hypr/bindings.lua`. Pas de dépôt git : `omarchy plugin update` n'y touche pas.
