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

ROOT_DIR=..

include $(ROOT_DIR)/config/Config.mk
include $(ROOT_DIR)/Objs.mk

CAMLC_INCLUDES=\
 -I $(ROOT_DIR)/basics\
 -I $(ROOT_DIR)/configuration\
 -I $(ROOT_DIR)/parsing

#CAMLC_BYT_CONFIG=-annot -w A -warn-error Ae -g $(CAMLC_INCLUDES)
#CAMLC_BIN_CONFIG=-w A -warn-error Ae $(CAMLC_INCLUDES)\
# -unsafe -noassert -inline 10000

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
	$(CAMLC_PPG) -f mdl_deep_ast.mli -t $@-tmp && \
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
