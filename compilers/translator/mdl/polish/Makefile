#*********************************************************************#
#                                                                     #
#                        SciCos compiler                              #
#                                                                     #
#            Pierre Weis                                              #
#                                                                     #
#                               INRIA Rocquencourt                    #
#                                                                     #
#  Copyright 2011 INRIA                                               #
#  Distributed only by permission.                                    #
#                                                                     #
#*********************************************************************#

# $Id$

ROOT_DIR=../../../..
MAIN_DIR=.

include $(ROOT_DIR)/config/Config.mk
include $(MAIN_DIR)/Objs.mk

include $(MAIN_DIR)/Objs.mk

CAML_BYT_CONFIG=-w A -warn-error Ae -g $(CAML_INCLUDES)
CAML_BIN_CONFIG=-w A -warn-error Ae $(CAML_INCLUDES)\
 -unsafe -noassert -inline 10000

CAML_FILES=\
 $(POLISH_CAML_FILES)\

CAML_GENERATED_FILES=\
 parser.mli parser.ml\
 lexer.ml\
 ast_print.ml deep_ast_print.ml splice_ast_print.ml machine_print.ml\

BYT_OBJS=$(POLISH_BYT_OBJS)
OTHER_BYT_OBJS=\
 $(BASICS_BYT_OBJS)\

BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

OTHER_BIN_OBJS=$(OTHER_BYT_OBJS:.cmo=.cmx)

LINK_BYT_OBJS=$(OTHER_BYT_OBJS) $(BYT_OBJS)
LINK_BIN_OBJS=$(LINK_BYT_OBJS:.cmo=.cmx)

EXE=polish

.PHONY: exebyt exebin

default: $(EXE)

all: byt bin

byt: $(EXE).byt exebyt

bin: $(EXE).bin exebin

$(EXE).byt: $(CAML_GENERATED_FILES) $(BYT_OBJS)
	$(CAML_BYT) -o $(EXE).byt $(LINK_BYT_OBJS)

$(EXE).bin: $(CAML_GENERATED_FILES) $(BIN_OBJS)
	$(CAML_BIN) -o $(EXE).bin $(LINK_BIN_OBJS)

exebyt: $(EXE).byt
	$(CPC) $(EXE).byt $(EXE)

exebin: $(EXE).bin
	$(CPC) $(EXE).bin $(EXE)

$(EXE): $(COMPILE)

lexer.ml: lexer.mll

parser.ml: parser.mly
parser.mli: parser.mly

ast_print.ml: ast.mli
	$(RM) $@ && \
	$(CAML_GEN) -f ast.mli -t $@-tmp && \
	echo "open Ast;;" >> $@ && \
	cat $@-tmp >> $@ && \
	$(RM) $@-tmp && \
	$(CHMOD) a-w $@

deep_ast_print.ml: deep_ast.mli
	$(RM) $@ && \
	$(CAML_GEN) -f deep_ast.mli -t $@-tmp && \
	echo "open Ast;;" >> $@ && \
	echo "open Ast_print;;" >> $@ && \
	echo "open Deep_ast;;" >> $@ && \
	cat $@-tmp >> $@ && \
	$(RM) $@-tmp && \
	$(CHMOD) a-w $@

splice_ast_print.ml: splice_ast.mli
	$(RM) $@ && \
	$(CAML_GEN) -f splice_ast.mli -t $@-tmp && \
	echo "open Splice_ast;;" >> $@ && \
	echo "open Ast;;" >> $@ && \
	echo "open Ast_print;;" >> $@ && \
	echo "open Deep_ast;;" >> $@ && \
	echo "open Deep_ast_print;;" >> $@ && \
	cat $@-tmp >> $@ && \
	$(RM) $@-tmp && \
	$(CHMOD) a-w $@

machine_print.ml: machine.mli
	$(RM) $@ && \
	$(CAML_GEN) -f machine.mli -t $@-tmp && \
	echo "open Machine;;" >> $@ && \
	echo "open Deep_ast;;" >> $@ && \
	echo "open Deep_ast_print;;" >> $@ && \
	cat $@-tmp >> $@ && \
	$(RM) $@-tmp && \
	$(CHMOD) a-w $@

test::

clean::
	$(RM) $(EXE) $(EXE).b* *.output

include $(ROOT_DIR)/config/Caml.mk
