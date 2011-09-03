######################################################################
#                                                                    #
#                           ScicosLab                                #
#                                                                    #
#          Pierre Weis, INRIA Rocquencourt                           #
#                                                                    #
#  Copyright 2010-2011,                                              #
#  Institut National de Recherche en Informatique et en Automatique. #
#  All rights reserved.                                              #
#                                                                    #
#  This file is distributed under the terms of the Q Public License. #
#                                                                    #
######################################################################

# $Id: Makefile Exp $

ROOT_DIR=..

include $(ROOT_DIR)/config/Params.mk
include $(ROOT_DIR)/config/Commands.mk

SUB_DIRS=xml2translator translator/modelica scicosc modelicac

EXECUTABLES=\
 xml2translator/XML2Modelica\
 translator/modelica/translation/translator\
 scicosc/paksazi\
 modelicac/modelicac

.PHONY: all byt bin install clean distclean

all: $(COMPILE) install

byt bin:
	for i in $(SUB_DIRS); do\
	  (cd $$i && $(MAKE) $@);\
	done

install:
	for file in $(EXECUTABLES); do\
	  command=$$(basename $$file) &&\
	  $(CPC) $${file}_$(COMPILE)$(EXE_EXT) $(INSTALL_DIR)/$${command}$(EXE_EXT);\
	done

clean:
	for i in $(SUB_DIRS); do\
	  (cd $$i && $(MAKE) clean);\
	done;\
	for file in $(EXECUTABLES); do\
	  command=$$(basename $$file) &&\
	  $(RM) $(INSTALL_DIR)/$${command}$(EXE_EXT);\
	done

distclean: clean
