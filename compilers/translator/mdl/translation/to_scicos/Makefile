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

ROOT_DIR=../..

include $(ROOT_DIR)/config/Config.mk

CAML_FILES=\
 lib_pp.mli lib_pp.ml\
 print_mdl_value.ml

#  mdl_to_scicos.ml

CAMLFILES=$(CAML_FILES)
CAML_SOURCES=$(CAML_FILES)

CAMLINCLUDES = -I $(ROOT_DIR)/conf -I $(ROOT_DIR)/basics -I $(ROOT_DIR)/parsing

BYT_OBJS=\
  $(CAML_FILES:.ml=.cmo)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

SUB_DIRS=\
  scicoslab

.PHONY: test clean-generated

all: byt bin

byt: $(BYT_OBJS)

bin: $(BIN_OBJS)

include $(ROOT_DIR)/config/Caml.mk
