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

CAML_FILES=$(LEX_CAML_FILES) $(PARSE_CAML_FILES)

LEX_PARSE_GENERATED_FILES=\
 mdl_parser.mli mdl_parser.ml\
 mdl_lexer.ml

CAML_GENERATED_FILES=\
 $(LEX_PARSE_GENERATED_FILES)\
 mdl_ast_print.ml

BYT_OBJS=$(LEX_BYT_OBJS) $(PARSE_BYT_OBJS)

BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

SUB_DIRS=test

.PHONY: test

default: $(COMPILE)

all: byt bin

byt: $(CAML_GENERATED_FILES) $(BYT_OBJS)

bin: $(CAML_GENERATED_FILES) $(BIN_OBJS)

location_print.ml: location.mli
	$(RM) $@ &&\
	$(CAML_GEN) -f mdl_ast.mli -t $@ &&\
	$(CHMOD) a-w $@

mdl_ast_print.ml: mdl_ast.mli
	$(RM) $@ &&\
	$(CAML_GEN) -f mdl_ast.mli -t $@ &&\
	$(CHMOD) a-w $@

mdl_parser.mli: mdl_parser.mly
mdl_parser.ml: mdl_parser.mly

mdl_lexer.ml: mdl_lexer.mll

include $(ROOT_DIR)/config/Caml.mk
