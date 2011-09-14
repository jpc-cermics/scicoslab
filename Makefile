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

# $Id: Makefile weis Exp $

ROOT_DIR=.

include $(ROOT_DIR)/config/Params.mk
include $(ROOT_DIR)/config/Commands.mk

INSTALL_DIR=$(ROOT_DIR)/scilab/bin

SUB_DIRS=compilers scilab

.PHONY: default all byt bin install clean distclean

default: all

all byt bin install clean distclean:
	@for d in $(SUB_DIRS); do\
	   (cd $$d && $(MAKE) $@);\
	   IER=$$? &&\
	   case $$IER in\
	    0) ;;\
	    *) echo "Cannot make $@ in sub directory $$d";\
	      exit $$IER;;\
	   esac;\
	done

distclean: clean


