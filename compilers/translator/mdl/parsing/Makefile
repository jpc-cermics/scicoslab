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

CAML_INCLUDES=-I $(MAIN_DIR)/basics -I $(MAIN_DIR)/configuration

BYT_OBJS=$(LEX_BYT_OBJS) $(PARSE_BYT_OBJS) main_gen.cmo

BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

SUB_DIRS=test

.PHONY: test

all: $(CAML_GENERATED_FILES) byt bin

byt: $(BYT_OBJS)

bin: $(BIN_OBJS)

mdl_ast_print.ml: mdl_ast.mli
	$(RM) $@ && \
	$(CAML_PPG) -f mdl_ast.mli -t $@-tmp && \
	echo "open Mdl_basics_print;;" > $@ && \
	echo "open Hash_table;;" >> $@ && \
	echo "open Mdl_block_types_print;;" >> $@ && \
	echo "open Mdl_ast;;" >> $@ && \
	cat $@-tmp >> $@ && \
	$(RM) $@-tmp && \
	$(CHMOD) a-w $@

mdl_parser.mli: mdl_parser.mly
mdl_parser.ml: mdl_parser.mly

mdl_lexer.ml: mdl_lexer.mll

include $(ROOT_DIR)/config/Caml.mk
