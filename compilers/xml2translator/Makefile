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

CAML_FLAGS=-w A -warn-error Ae

ML_FILES=\
 xMLTree.ml linenum.ml stringParser.ml stringLexer.ml xMLParser.ml xMLLexer.ml\
 modelicaCodeGenerator.ml xML2Modelica.ml
MLI_FILES=

EXE=XML2Modelica

EXE_BYT=$(EXE)_byt$(EXE_EXT)
EXE_BIN=$(EXE)_bin$(EXE_EXT)

all: byt bin

byt: $(CMIS) $(CMOS) $(EXE_BYT)

$(EXE_BYT):
	$(CAML_BYT) -o $(EXE_BYT) $(CMOS)

bin: $(CMIS) $(CMXS) $(EXE_BIN)

$(EXE_BIN):
	$(CAML_BIN) -o $(EXE_BIN) $(CMXS)

clean::
	$(RM) $(EXE_BYT) $(EXE_BIN)

include $(ROOT_DIR)/config/Caml.mk
