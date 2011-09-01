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

CAML_BYT_LIBS=nums.cma
CAML_BIN_LIBS=$(CAML_BYT_LIBS:.cma=.cmxa)

ML_FILES=\
	 parseTree.ml linenum.ml parser.ml lexer.ml parse.ml\
	 precompilation.ml compilation.ml instantiation.ml\
	 graphNodeSet.ml symbolicExpression.ml\
	 squareSparseMatrix.ml bipartiteGraph.ml hungarianMethod.ml\
	 causalityGraph.ml\
	 optimization.ml xMLCodeGeneration.ml optimizingCompiler.ml\
	 scicosCodeGeneration.ml scicosOptimizingCompiler.ml

MLI_FILES=\
	 parseTree.mli\
	 precompilation.mli compilation.mli instantiation.mli\
	 graphNodeSet.mli symbolicExpression.mli\
	 squareSparseMatrix.mli bipartiteGraph.mli hungarianMethod.mli\
	 causalityGraph.mli\
	 optimization.mli\
	 xMLCodeGeneration.mli\
	 optimizingCompiler.mli\
	 scicosCodeGeneration.mli

EXE=modelicac
BYT_EXE=$(EXE)_byt$(EXE_EXT)
BIN_EXE=$(EXE)_bin$(EXE_EXT)

all: byt bin

byt: $(BYT_EXE)

bin: $(BIN_EXE)

$(BYT_EXE): $(CMIS) $(CMOS)
	$(CAML_BYT) -o $(BYT_EXE) $(CAML_BYT_LIBS) $(CMOS)

$(BIN_EXE): $(CMIS) $(CMXS)
	$(CAML_BIN) -o $(BIN_EXE) $(CAML_BIN_LIBS) $(CMXS)

clean::
	$(RM) $(BYT_EXE) $(BIN_EXE)

include $(ROOT_DIR)/config/Caml.mk


PLATFORM=$(shell uname -s)
