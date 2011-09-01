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

# $Id: Makefile,v 1.23 2011-02-21 19:14:35 weis Exp $

ROOT_DIR=../../..

include $(ROOT_DIR)/config/Params.mk
include $(ROOT_DIR)/config/Commands.mk

CAML_FLAGS=-w A -warn-error Ae
CAML_INCLUDES=-I ../parsing -I ../compilation -I ../instantiation

ML_FILES=errorDico.ml msgDico.ml exceptHandler.ml
MLI_FILES=errorDico.mli msgDico.mli exceptHandler.mli

BYT_LIB=exceptionHandling.cma
BIN_LIB=$(BYT_LIB:.cma=.cmxa)

all: byt bin

byt: $(CMOS) $(BYT_LIB)

$(BYT_LIB):
	$(CAML_BYT) -a -o $(BYT_LIB) $(CMOS)

bin: $(CMXS) $(BIN_LIB)

$(BIN_LIB):
	$(CAML_BIN) -a -o $(BIN_LIB) $(CMXS)

include $(ROOT_DIR)/config/Caml.mk
