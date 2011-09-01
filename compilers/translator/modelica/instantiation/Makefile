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
CAML_INCLUDES=-I ../parsing -I ../compilation

ML_FILES=instantiation.ml
MLI_FILES=instantiation.mli

BYT_LIB=instantiation.cma
BIN_LIB=$(BYT_LIB:.cma=.cmxa)

all: byt bin

byt: $(CMOS) $(BYT_LIB)

bin: $(CMXS) $(BIN_LIB)

$(BYT_LIB):
	$(CAML_BYT) -a -o $(BYT_LIB) $(CMOS)

$(BIN_LIB):
	$(CAML_BIN) -a -o $(BIN_LIB) $(CMXS)

include $(ROOT_DIR)/config/Caml.mk
