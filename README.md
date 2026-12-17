# scicoslab

## Port vers GTK3 (branche `gtk3`)

ScicosLab est maintenant construit avec **GTK 3** (`gtk+-3.0`, `gthread-2.0`)
au lieu de GTK 2. Le code GTK 1 a été supprimé.

### Dépendances

- `gtk+-3.0` et `libtirpc` (obligatoires) ;
- `vte-2.91` (optionnel) : sans lui, `configure` affiche un avertissement et le
  terminal `zterm` n'est pas construit (utiliser `scilab -nw`).

Construction : `NOCONFIGURE=1 ./autogen.sh && ./configure && make`.

### Ce qui a changé

- **Pilote graphique** (`routines/graphics/periGtk.c`, `bcg.h`) : réécrit sur
  cairo/pango. `GdkGC`, `GdkPixmap`, `GdkDrawable` et `GdkFont` sont remplacés par
  une petite couche (`SciGC`, `SciDrawable`, `SciFont`, fonctions `sci_draw_*`).
  La fenêtre est dessinée depuis un tampon mémoire (`ScilabXgc->pixmap`) recopié
  dans le callback `draw` ; `Cdrawable == SCI_WINDOW` signifie « dessin direct »,
  sinon c'est une surface d'animation (`xset("pixmap",1)`). Le mode XOR
  (élastique, déplacements dans Scicos) est émulé pixel par pixel. Les polices
  X11 sont converties en polices Pango, et les marques de `plot2d` sont des
  caractères Unicode (plus de police Symbol).
- **Menus** (`routines/gtksci/menus.c`) : `GtkItemFactory` est remplacé par
  `GtkMenuBar` / `GtkMenuItem`.
- **Dialogues** (`routines/menusX/`) : `GtkFileSelection`, `GtkCombo`, `GtkList`
  et `GtkOptionMenu` sont remplacés par `GtkFileChooserDialog`,
  `GtkComboBoxText` et `GtkTreeView`. Les signaux `gtk_signal_*` passent à
  `g_signal_*`.
- **Terminal `zterm`** (`routines/gzvt2/vte3.c`) : porté sur vte-2.91. Il reste
  un processus séparé, relié à la fenêtre principale par XEMBED
  (GtkPlug/GtkSocket).
- **Aide** : le navigateur d'aide intégré (GTK1/GtkHtml/WebKit1) est supprimé.
  Les pages s'ouvrent dans le navigateur du système (`xdg-open`, mode
  « System browser »), ou dans « Scilab Browser » (Tk) qui offre la recherche
  dans les manuels. Le choix se fait par Help → Configure.
- **Backend X11** : `gdk_set_allowed_backends("x11")` est appelé au démarrage
  (identifiants X11 et XEMBED), y compris sous Wayland via Xwayland.
- **Build** : libtool 2.5, scripts auxiliaires (`config.guess`, `config.sub`,
  `install-sh`, …) mis à jour, anciens Unix (alpha, hpux, sgi, solaris, sunos,
  aix, ultrix) retirés de `configure.ac` et de `config/`.

### État

Testé sous Ubuntu 26.04 (session Wayland/Xwayland) : graphiques, menus,
dialogues, Scicos, aide. Non testé : session X11 pure, construction sans vte.

### Reste à faire

- supprimer le bloc GTK1 `with_gtk` et l'option `--without-gtk2` de `configure.ac` ;
- supprimer le code mort (`gzvt2/gtkplug.c`, `gtksci/x_test_loop.c`, `Sci_Help`) ;
- remplacer les `gtk_vbox_new` / `gtk_hbox_new` dépréciés par `gtk_box_new`.
