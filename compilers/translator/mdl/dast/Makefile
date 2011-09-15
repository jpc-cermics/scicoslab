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

CAML_INCLUDES=\
 -I $(MAIN_DIR)/basics\
 -I $(MAIN_DIR)/configuration\
 -I $(MAIN_DIR)/parsing

CAML_FILES=$(DAST_CAML_FILES)

CAML_GENERATED_FILES=\
 mdl_deep_ast_print.ml

BYT_OBJS=$(DAST_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

SUB_DIRS=test

.PHONY: test

all: $(CAML_GENERATED) byt bin

byt: $(BYT_OBJS)

bin: $(BIN_OBJS)

mdl_deep_ast_print.ml: mdl_deep_ast.mli
	$(RM) $@ && \
	$(CAML_PPG) -f mdl_deep_ast.mli -t $@-tmp && \
	echo "open Hash_table;;" > $@ && \
	echo "open Mdl_basics_print;;" >> $@ && \
	echo "open Mdl_block_types;;" >> $@ && \
	echo "open Mdl_ast;;" >> $@ && \
	echo "open Mdl_block_types_print;;" >> $@ && \
	echo "open Mdl_ast_print;;" >> $@ && \
	echo "open Mdl_deep_ast;;" >> $@ && \
	cat $@-tmp >> $@ && \
	$(RM) $@-tmp && \
	$(CHMOD) a-w $@

include $(ROOT_DIR)/config/Caml.mk
