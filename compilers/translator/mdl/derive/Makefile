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

# $Id: Makefile 4943 2011-09-20 21:21:18Z weis $

ROOT_DIR=../../../..
MAIN_DIR=..

include $(ROOT_DIR)/config/Config.mk
include $(MAIN_DIR)/Objs.mk

CAML_FILES=$(DERIVE_CAML_FILES)

BYT_OBJS=$(DERIVE_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

default: $(COMPILE)

all: byt bin

byt: $(BYT_OBJS)

bin: $(BIN_OBJS)

include $(ROOT_DIR)/config/Caml.mk
