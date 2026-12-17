/*------------------------------------------------------------------------
 *    Scilab Gtk menus 
 *    Copyright (C) 2001 Enpc/Jean-Philippe Chancelier
 *    jpc@cermics.enpc.fr 
 --------------------------------------------------------------------------*/

#include <gtk/gtk.h>
#include "men_scilab.h"

static int num_item_selected = -1 ;
static GtkWidget *window = NULL; 
static void choose_menu_to_utf8(ChooseMenu *PCh);

static void item_selected(GtkWidget *widget,
			  int selected)
{
  GtkWidget *w = window;
  /* the destroy signal calls this function again: window is reset 
   * first so that the second call (and a second gtk_main_quit) is ignored */
  if ( w == NULL ) return;
  window = NULL;
  num_item_selected = selected ;
  gtk_widget_destroy(w);
  gtk_main_quit();
}

/* the list of choices is a GtkTreeView (one text column) in a GtkListStore.
 * The selection of a row closes the window.
 */
static void row_selected(GtkTreeView *tree, GtkTreePath *path,
			 GtkTreeViewColumn *column, gpointer data)
{
  gint *indices = gtk_tree_path_get_indices(path);
  int selected = ( indices != NULL ) ? indices[0] : -1;
  if ( selected >= 0 ) item_selected(NULL, selected);
}

static GtkWidget *choose_list_new(ChooseMenu *PCh)
{
  int i;
  GtkListStore *store = gtk_list_store_new(1, G_TYPE_STRING);
  GtkWidget *list = gtk_tree_view_new_with_model(GTK_TREE_MODEL(store));
  GtkCellRenderer *renderer = gtk_cell_renderer_text_new();
  GtkTreeViewColumn *column = gtk_tree_view_column_new_with_attributes("", renderer, "text", 0, NULL);
  GtkTreeSelection *selection;
  gtk_tree_view_append_column(GTK_TREE_VIEW(list), column);
  gtk_tree_view_set_headers_visible(GTK_TREE_VIEW(list), FALSE);
  for (i = 0; i < PCh->nstrings ; i++)
    {
      GtkTreeIter iter;
      gtk_list_store_append(store, &iter);
      gtk_list_store_set(store, &iter, 0, PCh->strings[i], -1);
    }
  g_object_unref(store);
  selection = gtk_tree_view_get_selection(GTK_TREE_VIEW(list));
  gtk_tree_selection_set_mode(selection, GTK_SELECTION_SINGLE);
  /* one click on a row selects it (a plain "changed" on the selection 
   * would also fire for the automatic selection of the first row) */
  gtk_tree_view_set_activate_on_single_click(GTK_TREE_VIEW(list), TRUE);
  g_signal_connect(G_OBJECT(list), "row-activated", G_CALLBACK(row_selected), NULL);
  return list;
}

int ExposeChooseWindow(ChooseMenu *PCh)
{
  guint destroy_id;
  int i,maxl;
  GtkWidget *cbox;
  GtkWidget *vbox;
  GtkWidget *label;
  GtkWidget *scrolled_win;
  GtkWidget *list;
  GtkWidget *button;
  GtkWidget *separator;

  start_sci_gtk(); /* in case gtk was not initialized */

  /* do not accept a reenter mode */ 
  if ( window != NULL) return FALSE ; 
  /* initialize */

  choose_menu_to_utf8(PCh);

  num_item_selected = -1; 
  
  /* the window */
  window = gtk_window_new (GTK_WINDOW_TOPLEVEL);
  destroy_id = g_signal_connect(G_OBJECT(window), "destroy",
				   G_CALLBACK(item_selected),
				   GINT_TO_POINTER(-3));
  gtk_window_set_title (GTK_WINDOW (window), SCILAB_NAME" Choose");
  gtk_container_set_border_width (GTK_CONTAINER (window),5);
  
  /* a vbox */
  vbox = gtk_box_new (GTK_ORIENTATION_VERTICAL, 0);
  gtk_container_add (GTK_CONTAINER (window), vbox);

  /* label */

  cbox = gtk_box_new (GTK_ORIENTATION_HORIZONTAL, 0);
  gtk_container_set_border_width (GTK_CONTAINER (cbox), 10);
  gtk_box_pack_start (GTK_BOX (vbox), cbox, FALSE, TRUE, 0);

  label = gtk_label_new (PCh->description);
  gtk_box_pack_start (GTK_BOX (cbox), label, FALSE, FALSE, 0);

  /* the list */
#if GTK_MAJOR_VERSION == 2 
  maxl = g_utf8_strlen(PCh->strings[0],-1);
  for (i = 0; i < PCh->nstrings ; i++) maxl = Max(maxl,g_utf8_strlen(PCh->strings[i],-1));
#else 
  maxl = strlen(PCh->strings[0]);
  for (i = 0; i < PCh->nstrings ; i++) maxl = Max(maxl,strlen(PCh->strings[i]));
#endif 

  if ( maxl > 50 || PCh->nstrings > 30) 
    {
      /* here we need a scrolled window */ 
      scrolled_win = gtk_scrolled_window_new (NULL, NULL);
      gtk_container_set_border_width (GTK_CONTAINER (scrolled_win), 1);
      gtk_widget_set_size_request (scrolled_win,200,300);
      gtk_box_pack_start (GTK_BOX (vbox), scrolled_win, TRUE, TRUE, 0);
      gtk_scrolled_window_set_policy (GTK_SCROLLED_WINDOW (scrolled_win),
				      GTK_POLICY_AUTOMATIC,
				      GTK_POLICY_AUTOMATIC);
      list = choose_list_new(PCh);
      gtk_container_add (GTK_CONTAINER (scrolled_win), list);
      gtk_widget_show(scrolled_win);
    }
  else 
    { 
      /* no need to add a viewport */
      GtkWidget *frame = gtk_frame_new(NULL);
      GtkWidget *fvbox  = gtk_box_new (GTK_ORIENTATION_VERTICAL, 0);
      gtk_box_pack_start (GTK_BOX (vbox),frame, TRUE, TRUE, 0);
      gtk_container_set_border_width (GTK_CONTAINER (frame),2);
      gtk_widget_show(frame);

      gtk_container_set_border_width (GTK_CONTAINER(fvbox),2);
      gtk_container_add (GTK_CONTAINER (frame),fvbox);
      gtk_widget_show(fvbox);
      list = choose_list_new(PCh);
      gtk_container_add (GTK_CONTAINER (fvbox),list);
      gtk_widget_show(list);
    }


  separator = gtk_separator_new (GTK_ORIENTATION_HORIZONTAL);
  gtk_box_pack_start (GTK_BOX (vbox), separator, FALSE, TRUE, 0);
  cbox = gtk_box_new (GTK_ORIENTATION_HORIZONTAL, 0);
  gtk_box_pack_start (GTK_BOX (vbox), cbox, FALSE, TRUE, 0);
  button = gtk_button_new_with_label (PCh->buttonname[0]);
  gtk_container_set_border_width (GTK_CONTAINER (button), 10);
  gtk_box_pack_start (GTK_BOX (cbox), button, TRUE, TRUE, 0);
  g_signal_connect(G_OBJECT(button), "clicked",
		      G_CALLBACK(item_selected),
		      GINT_TO_POINTER(-2));
  gtk_widget_set_can_default(button, TRUE);
  gtk_widget_grab_default (button);
  gtk_widget_show_all (window);
  while ( 1) 
    {
      gtk_main();
      /* want to quit the gtk_main only when this 
       * list menu is achieved 
       */
      if ( num_item_selected != -1 ) break; 
    }
  window = NULL;
  PCh->choice = num_item_selected;
  return (  PCh->choice >= 0) ? TRUE : FALSE;
}


extern char *sci_convert_to_utf8(char *str, int *alloc);

/* note that since the strings were allocated 
 * if we reallocate them or not they have to be freed 
 * at the end in all cases thus alloc is not used. 
 */

static void choose_menu_to_utf8(ChooseMenu *PCh)
{
  int alloc,i;
  PCh->description = sci_convert_to_utf8(PCh->description,&alloc);
  for (i = 0; i < PCh->nstrings ; i++)
    PCh->strings[i] = sci_convert_to_utf8(PCh->strings[i],&alloc);
  for (i = 0; i < PCh->nb ; i++)
    PCh->buttonname[i] = sci_convert_to_utf8(PCh->buttonname[i],&alloc);
}
