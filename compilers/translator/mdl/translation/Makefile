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

CAML_FILES=$(TRANSLATION_CAML_FILES)

BYT_OBJS=$(TRANSLATION_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

all: byt bin

byt: $(BYT_OBJS)

bin: $(BIN_OBJS)

test:
	(cd ./test && $(MAKE) $@)

clean::
	(cd ./test && $(MAKE) $@)

include $(ROOT_DIR)/config/Caml.mk
