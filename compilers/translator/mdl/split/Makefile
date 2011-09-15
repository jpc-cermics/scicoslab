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

#CAMLC_BYT_CONFIG=-annot -w A -warn-error Ae -g $(CAMLC_BYT_INCLUDES)
#CAMLC_BIN_CONFIG=-w A -warn-error Ae $(CAMLC_BIN_INCLUDES)\
# -unsafe -noassert -inline 10000

CAML_FILES=$(SPLIT_CAML_FILES)

BYT_OBJS=$(SPLIT_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

SUB_DIRS=test

all: byt bin

byt: $(BYT_OBJS)

bin: $(BIN_OBJS)

include $(ROOT_DIR)/config/Caml.mk
