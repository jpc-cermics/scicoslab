#*********************************************************************#
#                                                                     #
#                        SciCos compiler                              #
#                                                                     #
#            Pierre Weis                                              #
#                                                                     #
#                               INRIA Rocquencourt                    #
#                                                                     #
#  Copyright 2010 INRIA                                               #
#  Distributed only by permission.                                    #
#                                                                     #
#*********************************************************************#

# $Id$ #

ROOT_DIR=../../../..
MAIN_DIR=..

include $(ROOT_DIR)/config/Config.mk

all bin byt: mdi_list mdl_list

mdl_list: mdl_explicit_list mdl_implicit_list
	$(CPC) mdl_explicit_list mdl_list

mdl_explicit_list:
	ls explicit/*.mdl > $@
mdl_implicit_list:
	ls implicit/*.mdl > $@

mdi_list:
	ls *.mdi > $@

clean::
	$(RM) mdl_list mdi_list
	$(RM) mdl_implicit_list mdl_explicit_list

include $(ROOT_DIR)/config/Caml.mk
