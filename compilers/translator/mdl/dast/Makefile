#*********************************************************************#
#                                                                     #
#                        SciCos compiler                              #
#                                                                     #
#            Pierre Weis                                              #
#                                                                     #
#                               INRIA Rocquencourt                    #
#                                                                     #
#  Copyright 2010 INRIA                                               #
#  Distributed only by permission.                                    #
#                                                                     #
#*********************************************************************#

# $Id$

ROOT_DIR=../../../..
MAIN_DIR=..

include $(ROOT_DIR)/config/Config.mk
include $(MAIN_DIR)/Objs.mk

CAML_FILES=$(DAST_CAML_FILES)

CAML_GENERATED_FILES=\
 mdl_deep_ast_print.ml

BYT_OBJS=$(DAST_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

SUB_DIRS=test

.PHONY: test

default: $(COMPILE)

all: byt bin

byt: $(CAML_GENERATED) $(BYT_OBJS)

bin: $(CAML_GENERATED) $(BIN_OBJS)

mdl_deep_ast_print.ml: mdl_deep_ast.mli

$(CAML_GENERATED_FILES):
	$(RM) $@ && \
	$(CAML_GEN) $(@:_print.ml=.mli) && \
	$(CHMOD) a-w $@

include $(ROOT_DIR)/config/Caml.mk
