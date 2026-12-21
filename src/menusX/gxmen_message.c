/*------------------------------------------------------------------------
 *    Scilab Gtk menus 
 *    Copyright (C) 2001 Enpc/Jean-Philippe Chancelier
 *    jpc@cermics.enpc.fr 
 --------------------------------------------------------------------------*/

#include "men_scilab.h"

extern SciMess ScilabMessage;

typedef enum { pOK, pCANCEL , RESET } state; 

int ExposeMessageWindow(void);
int ExposeMessageWindow1(void);

#include <gtk/gtk.h>

static GtkWidget *window = NULL; 


/*  
 * message with just an OK button 
 */  

#define DEBUG_STR(x) 
/* #define DEBUG_STR(x) sciprint(x) */


/* convert str to utf8 
 * str can be utf8, locale or assumed to be ISO-8859-15
 */
  
char *sci_convert_to_utf8(char *str, int *alloc)
{ 
  gchar *str_utf8 = str;
  *alloc = FALSE;
  if ( g_utf8_validate(str,-1,NULL) == TRUE ) 
    {
      DEBUG_STR("xname: str is utf8\r\n");
    }
  else
    {
      if (g_get_charset (NULL)) 
	{
	  DEBUG_STR("xname: non utf8 string and your locale is UTF8\r\n");
	  DEBUG_STR("       assuming that your string is ISO-8859-15\r\n");
	  str_utf8 = g_convert (str, -1,"UTF8","ISO-8859-15", NULL, NULL, NULL);
	  if ( str_utf8 != NULL) 
	    {
	      *alloc = TRUE; 
	    }
	  else 
	    {
	      DEBUG_STR("xname: convertion to UTF-8 failed\r\n");
	      str_utf8 = str;
	    }
	}
      else 
	{
	  str_utf8 =g_locale_to_utf8 (str, -1, NULL, NULL, NULL);
	  DEBUG_STR("xname: from locale to UTF8\r\n");
	  if ( str_utf8 != NULL)
	    {
	      *alloc = TRUE; 
	    }
	  else 
	    {
	      DEBUG_STR("xname: convertion to UTF-8 failed\r\n");
	      str_utf8 = str;
	    }
	}
    }
  return str_utf8;
}


/* if str is utf8 converts str to locale or ISO-8859-15 if (code == NULL)
 *                             to code if ( code != NULL)
 */

char *sci_convert_from_utf8(char *str, int *alloc,char *code)
{ 
  gchar *str_res = str;
  *alloc = FALSE;
  if ( g_utf8_validate(str,-1,NULL) == TRUE ) 
    {
      if ( code == NULL) 
	{
	  if (g_get_charset (NULL)) 
	    {
	      DEBUG_STR("xname: utf8 string and your locale is UTF8\r\n");
	      DEBUG_STR("       assuming conversion to ISO-8859-15\r\n");
	      str_res = g_convert (str, -1,"ISO-8859-15","UTF8", NULL, NULL, NULL);
	      if ( str_res != NULL) 
		{
		  *alloc = TRUE; 
		}
	      else 
		{
		  DEBUG_STR("xname: convertion to UTF-8 failed\r\n");
		  str_res = str;
		}
	    }
	  else 
	    {
	      str_res =g_locale_from_utf8 (str, -1, NULL, NULL, NULL);
	      DEBUG_STR("xname: from locale to UTF8\r\n");
	      if ( str_res != NULL)
		{
		  *alloc = TRUE; 
		}
	      else 
		{
		  DEBUG_STR("xname: convertion to UTF-8 failed\r\n");
		  str_res = str;
		}
	    }
	}
      else
	{
	  str_res = g_convert (str, -1,code,"UTF8", NULL, NULL, NULL);
	  if ( str_res != NULL) 
	    {
	      *alloc = TRUE; 
	    }
	  else 
	    {
	      DEBUG_STR("xname: convertion to UTF-8 failed\r\n");
	      str_res = str;
	    }
	}
    }

  return str_res;
}





int ExposeMessageWindow1(void)
{
  int alloc; 
  GtkWidget *dialog;
  gchar *msg_utf8;

  start_sci_gtk(); /* in case gtk was not initialized */
  msg_utf8 = sci_convert_to_utf8(ScilabMessage.string,&alloc);

  dialog = gtk_message_dialog_new (GTK_WINDOW (window),
				   GTK_DIALOG_MODAL | GTK_DIALOG_DESTROY_WITH_PARENT,
				   GTK_MESSAGE_INFO,
				   GTK_BUTTONS_OK,
				   "%s",msg_utf8);
  g_signal_connect (dialog, "response",  G_CALLBACK (gtk_widget_destroy),  NULL);
  gtk_widget_show (dialog);
  if ( alloc == TRUE) g_free (msg_utf8);
  return 1;
}


int ExposeMessageWindow(void)
{
  int alloc =FALSE;
  GtkWidget *dialog;
  GtkWidget *hbox;
  GtkWidget *stock;
  GtkWidget *label;
  gint response;
  char *ok_mess, *cancel_mess;
  char *msg_utf8;

  start_sci_gtk(); /* in case gtk was not initialized */
  msg_utf8 = sci_convert_to_utf8(ScilabMessage.string,&alloc);

  ok_mess = ScilabMessage.pButName[0]; 
  if ( strcasecmp(ok_mess,"Ok")==0 ) ok_mess = GTK_STOCK_OK; 
  
  switch ( ScilabMessage.nb ) 
    {
    case 0: return 1 ; break;
    case 1 : 
      dialog = gtk_dialog_new_with_buttons (SCILAB_NAME" Dialog", GTK_WINDOW (window),
					    GTK_DIALOG_MODAL| GTK_DIALOG_DESTROY_WITH_PARENT,
					    ok_mess, GTK_RESPONSE_OK,
					    NULL);
      break;
    case 2:
    default: 
      cancel_mess = ScilabMessage.pButName[1]; 
      if ( strcasecmp(cancel_mess,"Cancel")==0 ) cancel_mess = GTK_STOCK_CANCEL; 
      dialog = gtk_dialog_new_with_buttons (SCILAB_NAME" Dialog",
					    GTK_WINDOW (window),
					    GTK_DIALOG_MODAL| GTK_DIALOG_DESTROY_WITH_PARENT,
					    ok_mess, GTK_RESPONSE_OK,
					    cancel_mess,  GTK_RESPONSE_CANCEL,
					    NULL);
      break;
    }

  hbox = gtk_box_new (GTK_ORIENTATION_HORIZONTAL, 8);
  gtk_container_set_border_width (GTK_CONTAINER (hbox), 8);
  gtk_box_pack_start (GTK_BOX (gtk_dialog_get_content_area (GTK_DIALOG (dialog))), hbox, FALSE, FALSE, 0);
  gtk_widget_show (hbox);
  
  if ( ScilabMessage.nb >= 2) 
    stock = gtk_image_new_from_stock (GTK_STOCK_DIALOG_QUESTION, GTK_ICON_SIZE_DIALOG);
  else
    stock = gtk_image_new_from_stock (GTK_STOCK_DIALOG_INFO, GTK_ICON_SIZE_DIALOG);
  gtk_box_pack_start (GTK_BOX (hbox), stock, FALSE, FALSE, 0);
  gtk_widget_show (stock);
  label = gtk_label_new (msg_utf8);
  gtk_box_pack_start (GTK_BOX (hbox),label, TRUE, TRUE, 0);
  gtk_widget_show (label);
  response = gtk_dialog_run (GTK_DIALOG (dialog));
  gtk_widget_destroy (dialog);
  if ( alloc == TRUE) g_free (msg_utf8);
  if (response == GTK_RESPONSE_OK)
    return 1; 
  else 
    return 2; 
}


