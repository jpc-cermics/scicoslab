/*
 *------------------------------------------------------------------------
 *    Scilab Gtk menus
 *    Copyright (C) 2001-2009 Enpc/Jean-Philippe Chancelier
 *    jpc@cermics.enpc.fr
 *--------------------------------------------------------------------------
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>
#include <gtk/gtk.h>

#include "men_scilab.h"

extern void C2F(cvstr)();

/*
 * Gtk version for scilab file selection
 * GtkFileChooserDialog (gtk >= 2.4, replaces the removed GtkFileSelection)
 *
 * When action == 1 a combo box is added to the dialog to choose an
 * action ("getf", "exec", ...) and the returned string is "action('file');"
 * Otherwise the returned string is the selected file name.
 */

/* XXXX reste a rajouter un bouton home et un bouton SCI
 * Il faut aussi expanser les dirname ? SCI HOME etc....
 */

int GetFileWindow(char *filemask,char **file,char *dirname,
		  int flag,int *ierr,char *title)
{
 return  sci_get_file_window(filemask,file,dirname,flag,0,ierr,title);
}

extern char *sci_convert_to_utf8(char *str, int *alloc);

static int get_file_window(char **file,char *dirname,int action,int *ierr,
			   char *title,const char **actions,int n_actions,
			   GtkFileChooserAction chooser_action)
{
  char *title_utf8;
  int title_alloc;
  GtkWidget *combo = NULL;
  GtkWidget *window;
  int ok;

  start_sci_gtk(); /* in case gtk was not initialized */

  title_utf8 = sci_convert_to_utf8(title,&title_alloc);
  window = gtk_file_chooser_dialog_new (title_utf8, NULL, chooser_action,
					"_Cancel", GTK_RESPONSE_CANCEL,
					"_OK", GTK_RESPONSE_ACCEPT,
					NULL);
  if ( title_alloc == TRUE) g_free (title_utf8);

  if ( strcmp(dirname,".") == 0)
    {
      gchar *cwd = g_get_current_dir();
      gtk_file_chooser_set_current_folder (GTK_FILE_CHOOSER (window), cwd);
      g_free(cwd);
    }
  else
    gtk_file_chooser_set_current_folder (GTK_FILE_CHOOSER (window), dirname);
  gtk_window_set_position (GTK_WINDOW (window), GTK_WIN_POS_MOUSE);
  gtk_dialog_set_default_response (GTK_DIALOG (window), GTK_RESPONSE_ACCEPT);

  if ( action == 1 )
    {
      int j;
      combo = gtk_combo_box_text_new ();
      for (j = 0; j < n_actions ; ++j)
	gtk_combo_box_text_append_text (GTK_COMBO_BOX_TEXT (combo), actions[j]);
      gtk_combo_box_set_active (GTK_COMBO_BOX (combo), 0);
      gtk_file_chooser_set_extra_widget (GTK_FILE_CHOOSER (window), combo);
      gtk_widget_show (combo);
    }

  ok = ( gtk_dialog_run (GTK_DIALOG (window)) == GTK_RESPONSE_ACCEPT );

  if ( ok )
    {
      gchar *loc = gtk_file_chooser_get_filename (GTK_FILE_CHOOSER (window));
      const char *act = actions[0];
      if ( loc == NULL )
	{
	  ok = FALSE;
	}
      else
	{
	  if ( action == 1 )
	    {
	      gchar *text = gtk_combo_box_text_get_active_text (GTK_COMBO_BOX_TEXT (combo));
	      int j;
	      for (j = 0; j < n_actions ; ++j)
		if ( text != NULL && strcmp(text, actions[j]) == 0)
		  {
		    act = actions[j];
		    break;
		  }
	      g_free(text);
	    }
	  /* the size must be enough for "%s('%s');" */
	  if (( *file = (char *) MALLOC((strlen(loc)+strlen(act)+6)*sizeof(char))) == NULL)
	    {
	      Scistring("Malloc : running out of memory");
	      *ierr = 1;
	    }
	  else
	    {
	      if ( action == 1)
		sprintf(*file,"%s('%s');",act,loc);
	      else
		strcpy(*file,loc);
	      *ierr=0;
	    }
	  g_free(loc);
	}
    }
  gtk_widget_destroy(window);
  return ok ? TRUE : FALSE ;
}

int  sci_get_file_window_exec(char *filemask,char **file,char *dirname,
			      int flag,int action,int *ierr,char *title)
{
  static const char *actions[]={ "exec", NULL };
  return get_file_window(file,dirname,action,ierr,title,actions,1,
			 GTK_FILE_CHOOSER_ACTION_SAVE);
}

int  sci_get_file_window_load(char *filemask,char **file,char *dirname,
			      int flag,int action,int *ierr,char *title)
{
  static const char *actions[]={ "load", NULL };
  return get_file_window(file,dirname,action,ierr,title,actions,1,
			 GTK_FILE_CHOOSER_ACTION_SAVE);
}

int  sci_get_file_window_chdir(char *filemask,char **file,char *dirname,
			       int flag,int action,int *ierr,char *title)
{
  static const char *actions[]={ "chdir", NULL };
  return get_file_window(file,dirname,action,ierr,title,actions,1,
			 GTK_FILE_CHOOSER_ACTION_SELECT_FOLDER);
}

int  sci_get_file_window(char *filemask,char **file,char *dirname,
			 int flag,int action,int *ierr,char *title)
{
  static const char *actions[]={ "getf","exec","load","chdir",NULL };
  return get_file_window(file,dirname,action,ierr,title,actions,4,
			 GTK_FILE_CHOOSER_ACTION_SAVE);
}
