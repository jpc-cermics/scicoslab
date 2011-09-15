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

#CAMLBYTCONFIG=-annot -w A -warn-error Az -g $(CAMLC_BYT_INCLUDES)
#CAMLBINCONFIG=-w A -warn-error Az $(CAMLC_BIN_INCLUDES)\
# -unsafe -noassert -inline 10000

CAML_FILES=$(TRANSLATION_CAML_FILES)

BYT_OBJS=$(TRANSLATION_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

SUB_DIRS=test

all: byt bin

byt: $(BYT_OBJS)

bin: $(BIN_OBJS)

include $(ROOT_DIR)/config/Caml.mk
