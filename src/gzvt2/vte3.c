/*
 * zterm for GTK3 + vte-2.91.
 *
 * Port of vte.c (GTK2 + vte 0.28) which cannot be compiled any more with
 * recent distributions. The program is a separate process: it opens a
 * window containing a GtkSocket (whose X11 id is given to the child
 * through the SCIWIN environment variable, XEMBED) and a vte terminal
 * which runs the command given after -e (or the user's shell).
 *
 * Options -B (background image), -T (transparent), -2 (double buffer),
 * -b (blink), -g (geometry hints) and -t (terminal type) are accepted but ignored: the
 * corresponding vte functions do not exist any more.
 *
 * Copyright (C) 2001,2002 Red Hat, Inc. (original vte.c)
 * This is free software; you can redistribute it and/or modify it under
 * the terms of the GNU Library General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 */

#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <locale.h>
#include <gtk/gtk.h>
#include <gtk/gtkx.h>
#include <gdk/gdkx.h>
#include <vte/vte.h>

static gint font_def_size = 0;

typedef struct _fsize_data
{
  GtkWidget *widget;
  gpointer data;
} fsize_data;

static void
window_title_changed(GtkWidget *widget, gpointer win)
{
  const char *title = vte_terminal_get_window_title(VTE_TERMINAL(widget));
  if (title != NULL)
    gtk_window_set_title(GTK_WINDOW(win), title);
}

static void
quit_cb(GtkWidget *widget, gpointer data)
{
  gtk_widget_destroy(GTK_WIDGET(data));
  gtk_main_quit();
}

static gboolean
deleted_and_quit(GtkWidget *widget, GdkEvent *event, gpointer data)
{
  quit_cb(widget, data);
  return TRUE;
}

static void
child_exited(VteTerminal *terminal, gint status, gpointer data)
{
  quit_cb(GTK_WIDGET(terminal), data);
}

static void
adjust_font_size(GtkWidget *widget, gpointer data, gint howmuch)
{
  VteTerminal *terminal = VTE_TERMINAL(widget);
  PangoFontDescription *desired;
  gint newsize, owidth, oheight;
  glong columns = vte_terminal_get_column_count(terminal);
  glong rows = vte_terminal_get_row_count(terminal);
  glong cw = vte_terminal_get_char_width(terminal);
  glong ch = vte_terminal_get_char_height(terminal);

  /* padding and border overhead */
  gtk_window_get_size(GTK_WINDOW(data), &owidth, &oheight);
  owidth -= cw * columns;
  oheight -= ch * rows;

  desired = pango_font_description_copy(vte_terminal_get_font(terminal));
  if (howmuch == 0)
    newsize = (font_def_size == 0) ? 10 : font_def_size;
  else
    newsize = pango_font_description_get_size(desired) / PANGO_SCALE + howmuch;
  pango_font_description_set_size(desired, CLAMP(newsize, 4, 144) * PANGO_SCALE);
  vte_terminal_set_font(terminal, desired);
  /* keep the same number of rows and columns */
  gtk_window_resize(GTK_WINDOW(data),
		    columns * vte_terminal_get_char_width(terminal) + owidth,
		    rows * vte_terminal_get_char_height(terminal) + oheight);
  pango_font_description_free(desired);
}

static void increase_font_size(GtkWidget *w, gpointer d) { adjust_font_size(w, d, 1); }
static void decrease_font_size(GtkWidget *w, gpointer d) { adjust_font_size(w, d, -1); }

static void
menu_font_size(GtkWidget *item, gpointer data)
{
  fsize_data *d = data;
  gint howmuch = GPOINTER_TO_INT(g_object_get_data(G_OBJECT(item), "howmuch"));
  adjust_font_size(d->widget, d->data, howmuch);
}

static void copy_cb(GtkWidget *item, gpointer w)
{ vte_terminal_copy_clipboard_format(VTE_TERMINAL(w), VTE_FORMAT_TEXT); }

static void paste_cb(GtkWidget *item, gpointer w)
{ vte_terminal_paste_clipboard(VTE_TERMINAL(w)); }

static GtkWidget *
add_item(GtkWidget *menu, const char *label, GCallback cb, gpointer data, int howmuch)
{
  GtkWidget *item = gtk_menu_item_new_with_label(label);
  gtk_menu_shell_append(GTK_MENU_SHELL(menu), item);
  gtk_widget_show(item);
  g_object_set_data(G_OBJECT(item), "howmuch", GINT_TO_POINTER(howmuch));
  g_signal_connect(item, "activate", cb, data);
  return item;
}

static gboolean
button_pressed(GtkWidget *widget, GdkEventButton *event, gpointer data)
{
  static fsize_data data1 = {NULL, NULL};
  GtkWidget *menu, *item;

  if (event->button != 3) return FALSE;
  data1.widget = widget;
  data1.data = data;
  menu = gtk_menu_new();
  item = add_item(menu, "Copy", G_CALLBACK(copy_cb), widget, 0);
  gtk_widget_set_sensitive(item, vte_terminal_get_has_selection(VTE_TERMINAL(widget)));
  add_item(menu, "Paste", G_CALLBACK(paste_cb), widget, 0);
  add_item(menu, "Zoom in", G_CALLBACK(menu_font_size), &data1, 1);
  add_item(menu, "Zoom out", G_CALLBACK(menu_font_size), &data1, -1);
  add_item(menu, "Normal size", G_CALLBACK(menu_font_size), &data1, 0);
  gtk_menu_attach_to_widget(GTK_MENU(menu), widget, NULL);
  gtk_menu_popup_at_pointer(GTK_MENU(menu), (GdkEvent *) event);
  return TRUE;
}

static void
spawn_done(VteTerminal *terminal, GPid pid, GError *error, gpointer data)
{
  if (error != NULL) {
    g_printerr("zterm: cannot start command: %s\n", error->message);
    g_error_free(error);
    gtk_main_quit();
  }
}

int
main(int argc, char **argv)
{
  GtkWidget *window, *hbox, *scrollbar, *widget, *vbox, *socket_button;
  char **command_argv = NULL;
  char **envp, *shell_argv[2];
  char buf[56];
  int cmdindex = 0;
  gboolean audible = TRUE, scroll = FALSE, keep = FALSE;
  long lines = 5000;
  const char *font = NULL, *name = NULL, *command = NULL, *working_directory = NULL;
  GdkRGBA fore = {0, 0, 0, 1}, back = {1, 1, 1, 1};
  const char *usage = "Usage: %s [-N name] [-a] [-f font] [-g] [-k] [-n lines] "
    "[-s] [-w dir] [-e command args]\n";
  int opt;

  /* Parse options: stop at -e, the rest of argv is the command. */
  while (cmdindex == 0 &&
	 (opt = getopt(argc, argv, "B:TN:2abe:df:ghikn:st:w:")) != -1) {
    switch (opt) {
    case 'N': name = optarg; break;
    case 'a': audible = !audible; break;
    case 'e': command = optarg; cmdindex = optind - 1; break;
    case 'f': font = optarg; break;
        case 'k': keep = !keep; break;
    case 'n': lines = atol(optarg); if (lines == 0) lines = 5000; break;
    case 's': scroll = !scroll; break;
    case 'w': working_directory = optarg; break;
    case 'g': case 'B': case 'T': case '2': case 'b': case 'd': case 'i': case 't':
      break;			/* ignored */
    case 'h':
    default:
      g_print(usage, argv[0]);
      exit(1);
    }
  }

  /* the socket/plug mechanism needs the X11 backend (also on Wayland) */
  gdk_set_allowed_backends("x11");
  gtk_init(&argc, &argv);

  window = gtk_window_new(GTK_WINDOW_TOPLEVEL);
  g_signal_connect(window, "delete-event", G_CALLBACK(deleted_and_quit), window);
  gtk_window_set_title(GTK_WINDOW(window), name != NULL ? name : "Scicoslab");
  gtk_window_set_wmclass(GTK_WINDOW(window), "nsp", "Scicoslab");

  vbox = gtk_box_new(GTK_ORIENTATION_VERTICAL, 2);
  gtk_container_set_border_width(GTK_CONTAINER(vbox), 2);
  gtk_container_add(GTK_CONTAINER(window), vbox);

  /* socket which will receive the plug of the menu program */
  socket_button = gtk_socket_new();
  gtk_box_pack_start(GTK_BOX(vbox), socket_button, FALSE, TRUE, 0);

  hbox = gtk_box_new(GTK_ORIENTATION_HORIZONTAL, 2);
  gtk_container_set_border_width(GTK_CONTAINER(hbox), 2);
  gtk_box_pack_start(GTK_BOX(vbox), hbox, TRUE, TRUE, 0);

  widget = vte_terminal_new();
  gtk_box_pack_start(GTK_BOX(hbox), widget, TRUE, TRUE, 0);

  g_signal_connect(widget, "window-title-changed", G_CALLBACK(window_title_changed), window);
  g_signal_connect(widget, "child-exited", G_CALLBACK(child_exited), window);
  g_signal_connect(widget, "button-press-event", G_CALLBACK(button_pressed), window);
  g_signal_connect(widget, "increase-font-size", G_CALLBACK(increase_font_size), window);
  g_signal_connect(widget, "decrease-font-size", G_CALLBACK(decrease_font_size), window);

  scrollbar = gtk_scrollbar_new(GTK_ORIENTATION_VERTICAL,
				gtk_scrollable_get_vadjustment(GTK_SCROLLABLE(widget)));
  gtk_box_pack_start(GTK_BOX(hbox), scrollbar, FALSE, FALSE, 0);

  vte_terminal_set_audible_bell(VTE_TERMINAL(widget), audible);
  vte_terminal_set_scroll_on_output(VTE_TERMINAL(widget), scroll);
  vte_terminal_set_scroll_on_keystroke(VTE_TERMINAL(widget), TRUE);
  vte_terminal_set_scrollback_lines(VTE_TERMINAL(widget), lines);
  vte_terminal_set_mouse_autohide(VTE_TERMINAL(widget), TRUE);
  vte_terminal_set_colors(VTE_TERMINAL(widget), &fore, &back, NULL, 0);

  {
    char *f_name = g_strdup(font != NULL ? font : "monospace 12");
    PangoFontDescription *fd;
    size_t i;
    if (font != NULL)
      for (i = 0; i < strlen(f_name); i++)
	if (f_name[i] == '-') f_name[i] = ' ';
    fd = pango_font_description_from_string(f_name);
    vte_terminal_set_font(VTE_TERMINAL(widget), fd);
    pango_font_description_free(fd);
    g_free(f_name);
  }

  gtk_widget_grab_focus(widget);
  gtk_widget_show_all(window);

  /* the socket id is available once the socket is realized */
  g_snprintf(buf, sizeof(buf), "%lu", (unsigned long) gtk_socket_get_id(GTK_SOCKET(socket_button)));
  envp = g_get_environ();
  envp = g_environ_setenv(envp, "SCIWIN", buf, TRUE);

  if (cmdindex != 0) {
    command_argv = &argv[cmdindex];
  } else {
    const char *sh = g_getenv("SHELL");
    shell_argv[0] = (char *) (sh != NULL ? sh : "/bin/sh");
    shell_argv[1] = NULL;
    command_argv = shell_argv;
  }
  vte_terminal_spawn_async(VTE_TERMINAL(widget), VTE_PTY_DEFAULT,
			   working_directory, command_argv, envp,
			   G_SPAWN_SEARCH_PATH, NULL, NULL, NULL,
			   -1, NULL, spawn_done, NULL);
  g_strfreev(envp);

  if (command == NULL)
    vte_terminal_feed_child(VTE_TERMINAL(widget), "pwd\n", -1);

  font_def_size = pango_font_description_get_size(
      vte_terminal_get_font(VTE_TERMINAL(widget))) / PANGO_SCALE;

  gtk_main();

  if (keep) {
    while (TRUE) sleep(60);
  }
  return 0;
}
