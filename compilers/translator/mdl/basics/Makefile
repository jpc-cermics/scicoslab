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

CAML_FILES=$(BASICS_CAML_FILES)

BYT_OBJS=$(BASICS_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

default: $(COMPILE)

all: byt bin

byt: $(BYT_OBJS)

bin: $(BIN_OBJS)

ident_print.ml: ident.mli
	$(CAML_GEN) ident.mli
name_print.ml: name.mli
	$(CAML_GEN) name.mli
# FIXME: $(CAML_GEN) should be able to generate this one!
#path_print.ml: path.mli
#	$(CAML_GEN) path.mli
mdl_basics_print.ml: mdl_basics.mli
	$(CAML_GEN) mdl_basics.mli

include $(ROOT_DIR)/config/Caml.mk
