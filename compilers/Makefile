######################################################################
#                                                                    #
#                           Moca                                     #
#                                                                    #
#          Pierre Weis, INRIA Rocquencourt                           #
#          Frédéric Blanqui, projet Protheo, INRIA Lorraine          #
#                                                                    #
#  Copyright 2005-2008,                                              #
#  Institut National de Recherche en Informatique et en Automatique. #
#  All rights reserved.                                              #
#                                                                    #
#  This file is distributed under the terms of the Q Public License. #
#                                                                    #
######################################################################

# $Id: Caml.mk,v 1.29 2011-06-21 15:45:36 weis Exp $

ROOT_DIR=.

include $(ROOT_DIR)/config/Params.mk
include $(ROOT_DIR)/config/Commands.mk

INSTALL_DIR=$(ROOT_DIR)/../scilab/bin

SUB_DIRS=xml2translator translator/modelica scicosc modelicac

EXECUTABLES=\
 xml2translator/XML2Modelica\
 translator/modelica/translation/translator\
 scicosc/paksazi\
 modelicac/modelicac

.PHONY: all byt bin copy clean distclean

all: $(COMPILE) copy

byt bin:
	for i in $(SUB_DIRS); do\
	  (cd $$i && $(MAKE) $@);\
	done

copy:
	for file in $(EXECUTABLES); do\
	  command=$$(basename $$file);\
	  $(CPC) $${file}_$(COMPILE)$(EXE_EXT) $(INSTALL_DIR)/$${command}$(EXE_EXT);\
	done

clean:
	for i in $(SUB_DIRS); do\
	  (cd $$i && $(MAKE) clean);\
	done;\
	for file in $(EXECUTABLES); do\
	  command=$$(basename $$file);\
	  $(RM) $(INSTALL_DIR)/$${command}$(EXE_EXT);\
	done

distclean: clean
