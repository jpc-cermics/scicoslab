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

ROOT_DIR=../../..

include $(ROOT_DIR)/config/Params.mk
include $(ROOT_DIR)/config/Commands.mk

SUB_DIRS=parsing compilation instantiation exceptionHandling translation

all: $(COMPILE)

clean depend byt bin:
	@for d in $(SUB_DIRS); do\
	   (cd $$d && $(MAKE) $@);\
	   IER=$$? &&\
	   case $$IER in\
	    0) ;;\
	    *) echo "Cannot make $@ in sub directory $$d";\
	       exit $$IER;;\
	   esac;\
	done

