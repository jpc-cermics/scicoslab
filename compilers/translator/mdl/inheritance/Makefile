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
 -I $(MAIN_DIR)/basics -I $(MAIN_DIR)/configuration\
 -I $(MAIN_DIR)/parsing -I $(MAIN_DIR)/dast

CAML_FILES=$(INHERITANCE_CAML_FILES)

CAML_GENERATED_FILES=\
 mdl_basics_explicit_ast_print.ml\
 mdl_interface_explicit_ast_print.ml\
 mdl_implementation_explicit_ast_print.ml\
 mdl_explicit_ast_print.ml

BYT_OBJS=$(INHERITANCE_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

SUB_DIRS=test

.PHONY: test

all: $(CAML_GENERATED_FILES) byt bin

byt: $(BYT_OBJS)

bin: $(BIN_OBJS)

mdl_basics_explicit_ast_print.ml: mdl_basics_explicit_ast.mli
mdl_interface_explicit_ast_print.ml: mdl_interface_explicit_ast.mli
mdl_implementation_explicit_ast_print.ml: mdl_implementation_explicit_ast.mli
mdl_explicit_ast_print.ml: mdl_explicit_ast.mli

$(CAML_GENERATED_FILES):
	$(RM) $@ && \
	$(CAML_PPG) -f $(@:_print.ml=.mli) -t $@-tmp && \
	echo "open Mdl_basics;;" > $@ && \
	echo "open Mdl_basics_print;;" >> $@ && \
	echo "open Mdl_block_types;;" >> $@ && \
	echo "open Mdl_ast;;" >> $@ && \
	echo "open Mdl_block_types_print;;" >> $@ && \
	echo "open Mdl_ast_print;;" >> $@ && \
	echo "open Mdl_deep_ast;;" >> $@ && \
	echo "open Mdl_deep_ast_print;;" >> $@ && \
	echo "open Mdl_basics_explicit_ast;;" >> $@ && \
	echo "open Mdl_interface_explicit_ast;;" >> $@ && \
	echo "open Mdl_implementation_explicit_ast;;" >> $@ && \
	echo "open Mdl_explicit_ast;;" >> $@ && \
	case $@ in\
	  mdl_interface_explicit_ast_print.ml |\
	  mdl_implementation_explicit_ast_print.ml )\
	    echo "open Mdl_basics_explicit_ast_print;;" >> $@ &&\
	    echo "open Mdl_configuration;;" >> $@ &&\
	    echo "open Configuration;;" >> $@\
	    ;;\
	  mdl_explicit_ast_print.ml )\
	    echo "open Mdl_interface_explicit_ast_print;;" >> $@ &&\
	    echo "open Mdl_implementation_explicit_ast_print;;" >> $@\
	    ;;\
	esac && \
	cat $@-tmp >> $@ && \
	$(RM) $@-tmp && \
	$(CHMOD) a-w $@

include $(ROOT_DIR)/config/Caml.mk
