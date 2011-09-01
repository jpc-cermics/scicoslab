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

ROOT_DIR=..

include $(ROOT_DIR)/config/Params.mk

include $(ROOT_DIR)/config/Commands.mk

ML_FILES=paksazi.ml
MLI_FILES=

EXE=paksazi

BYT_EXE=$(EXE)_byt$(EXE_EXT)
BIN_EXE=$(EXE)_bin$(EXE_EXT)

CAML_BYT_CONFIG=-g -annot $(CAML_BYT_INCLUDES)
CAML_BIN_CONFIG=$(CAML_BYT_INCLUDES)

all: byt bin

byt: $(CMIS) $(CMOS) $(BYT_EXE)

$(BYT_EXE):
	$(CAML_BYT) -o $(BYT_EXE) $(CMOS)

bin: $(CMIS) $(CMXS) $(BIN_EXE)

$(BIN_EXE):
	$(CAML_BIN) -o $(BIN_EXE) $(CMXS)

clean::
	$(RM) $(BYT_EXE) $(BIN_EXE)

include $(ROOT_DIR)/config/Caml.mk
