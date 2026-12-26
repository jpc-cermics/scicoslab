# scicoslab

## The git was moved to the organisation nsp-project 

You must update your git clone with 

     git remote set-url origin git@github.com:nsp-project/scicoslab.git

## Download

A Windows installer of ScicosLab 4.4.2 (October 2015) is available from the
[v4.4.2 release](https://github.com/jpc-cermics/scicoslab/releases/tag/v4.4.2):
[scicoslab4.4.2-install.exe](https://github.com/jpc-cermics/scicoslab/releases/download/v4.4.2/scicoslab4.4.2-install.exe).

## Windows 64 bit (cross-compiled from Linux)

### Build

Needed on the Linux machine:

- a mingw-w64 gcc/gfortran using the **UCRT** runtime (`/opt/mingw-ucrt`);
- the MSYS2 `ucrt64` packages (`/opt/msys2-ucrt/ucrt64`): gtk3, tcl, tk, zlib,
  expat, and for the toolboxes lpsolve and glpk;
- `llvm-dlltool` (import library for Visual C++).

`config/configure-ucrt` expects these locations and the script
`/usr/local/src/mingw64-build/scripts/withmsys2-ucrt`, which is not part of
this repository.

    autoconf
    ./config/configure-ucrt
    make
    make contribs

The configure summary is kept in `config/summary.txt`. The MSYS2 dlls needed at
run time are copied in `bin/` by `make` (`make cross-populate`), those needed by
the toolboxes by `make contribs` (`config/crosscopy-contrib`).

Toolboxes are loaded in ScicosLab with `exec(SCI+'/contrib/loader.sce')`.

### Compiling user code on Windows

`link`, `ilib_for_link`, Scicos blocks... need a compiler on the Windows
machine:

- **mingw-w64** (for example MSYS2): used when `gcc.exe` is in the `PATH`;
- **Visual C++** 2017 or more recent ("Desktop development with C++"): used when
  no gcc is found. It can be forced, from a `cmd` prompt:

        set SCI_COMPILER=VC++
        bin\wscilex.exe

Visual C++ support (64 bit) is **experimental**: it has not yet been tried with a
real Visual installation. Visual has no Fortran compiler, `bin\f2c.exe` is used
(Fortran 77 only).

A first test:

    disp(COMPILER)   // VC++
    chdir(TMPDIR)
    mputl('void foo(double *a, double *b) { *b = 2*(*a); }','foo.c')
    ilib_for_link('foo','foo.o',[],'c')
    exec('loader.sce')
    call('foo',3,1,'d','out',[1,1],2,'d')   // 6

## GTK 3 port

ScicosLab is now built with **GTK 3** (`gtk+-3.0`, `gthread-2.0`) instead of
GTK 2. The GTK 1 code has been removed.

### Dependencies

- `gtk+-3.0` and `libtirpc` (required);
- `vte-2.91` (optional): without it, `configure` prints a warning and the
  `zterm` terminal is not built (use `scilab -nw`).

Build: `NOCONFIGURE=1 ./autogen.sh && ./configure && make`.

### What changed

- **Graphics driver** (`src/graphics/periGtk.c`, `bcg.h`): rewritten on top
  of cairo/pango. `GdkGC`, `GdkPixmap`, `GdkDrawable` and `GdkFont` are replaced
  by a small layer (`SciGC`, `SciDrawable`, `SciFont`, `sci_draw_*` functions).
  The window is painted from a backing store (`ScilabXgc->pixmap`) copied in the
  `draw` callback; `Cdrawable == SCI_WINDOW` means "draw directly", otherwise it
  is an animation surface (`xset("pixmap",1)`). XOR mode (rubber band, block
  moves in Scicos) is emulated pixel by pixel. X11 font names are converted to
  Pango fonts and the `plot2d` marks are Unicode characters (the Symbol font is
  no longer used).
- **Menus** (`src/gtksci/menus.c`): `GtkItemFactory` is replaced by
  `GtkMenuBar` / `GtkMenuItem`.
- **Dialogs** (`src/menusX/`): `GtkFileSelection`, `GtkCombo`, `GtkList` and
  `GtkOptionMenu` are replaced by `GtkFileChooserDialog`, `GtkComboBoxText` and
  `GtkTreeView`. `gtk_signal_*` calls became `g_signal_*`, `gtk_vbox_new` and
  friends became `gtk_box_new`.
- **`zterm` terminal** (`src/gzvt2/vte3.c`): ported to vte-2.91. It is still
  a separate process embedded in the main window through XEMBED
  (GtkPlug/GtkSocket).
- **Help**: the built-in help browser (GTK1/GtkHtml/WebKit1) is gone. Pages are
  opened in the system browser (`xdg-open`, "System browser" mode) or in the Tk
  "Scilab Browser", which offers a search in the manuals. The choice is made
  with Help -> Configure.
- **X11 backend**: `gdk_set_allowed_backends("x11")` is called at startup
  (X11 window ids and XEMBED), including under Wayland through Xwayland.
- **Build system**: libtool 2.5, updated auxiliary scripts (`config.guess`,
  `config.sub`, `install-sh`, ...), old Unix variants (alpha, hpux, sgi, solaris,
  sunos, aix, ultrix) and the GTK1 detection removed from `configure.ac` and
  `config/`. The option `--without-gtk2` keeps its historical name.

### How it was done

This port was done with the help of [Claude Code](https://claude.com/claude-code)
(Anthropic's AI coding assistant): the audit of the GTK 2 code, the rewrite of the
graphics driver on cairo/pango, the menus and dialogs, the `zterm` port to
vte-2.91, and the autotools modernisation. The result was reviewed and tested
by the maintainer (graphics, Scicos, dialogs, help, clean build).

### Status

Tested on Ubuntu 26.04 (Wayland/Xwayland session): graphics, menus, dialogs,
Scicos, help, clean build after `make distclean`. Not tested: a pure X11 session,
and `configure` without vte-2.91.

### Remaining

Some GTK 3 APIs that are deprecated but still work are used (the build uses
`-Wno-deprecated-declarations`), for example `GTK_STOCK_*`, `gtk_window_set_wmclass`,
`gtk_scrolled_window_add_with_viewport` and `gdk_window_process_updates`. They
should be replaced one day, before moving to a later GTK version.
