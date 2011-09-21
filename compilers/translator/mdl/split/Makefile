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

CAML_FILES=$(SPLIT_CAML_FILES)

BYT_OBJS=$(SPLIT_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

SUB_DIRS=test

default: $(COMPILE)

all: byt bin

byt: $(BYT_OBJS)

bin: $(BIN_OBJS)

include $(ROOT_DIR)/config/Caml.mk
