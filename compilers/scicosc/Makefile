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

ROOT_DIR=../../../..
MAIN_DIR=../..

include $(ROOT_DIR)/config/Params.mk
include $(MAIN_DIR)/config/Commands.mk

ML_FILES=paksazi.ml
MLI_FILES=

EXE=paksazi

BYT_EXE=$(EXE)_byt$(EXE_EXT)
BIN_EXE=$(EXE)_bin$(EXE_EXT)

CAML_BYT_CONFIG=-g -annot $(CAML_BYT_INCLUDES)
CAML_BIN_CONFIG=$(CAML_BYT_INCLUDES)

all:  $(COMPILE)

byt: $(CMIS) $(CMOS) $(BYT_EXE)

$(BYT_EXE):
	$(CAML_BYT) -o $(BYT_EXE) $(CMOS)

bin: $(CMIS) $(CMXS) $(BIN_EXE)

$(BIN_EXE):
	$(CAML_BIN) -o $(BIN_EXE) $(CMXS)

clean::
	$(RM) $(BYT_EXE) $(BIN_EXE)

include $(ROOT_DIR)/config/Caml.mk
