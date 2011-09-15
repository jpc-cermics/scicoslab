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

# $Id$ #

ROOT_DIR=../../../..
MAIN_DIR=..

include $(ROOT_DIR)/config/Config.mk
include $(MAIN_DIR)/Objs.mk

CAML_FILES=$(GENR_BLOCK_CAML_FILES)

BYT_OBJS=$(GENR_BLOCK_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

SUB_DIRS=test

all: translated_block_list byt bin

byt: $(BYT_OBJS)

bin: $(BIN_OBJS)

translated_block_list:
	ls *.ml > translated_block_list

clean::
	$(RM) translated_block_list

include $(ROOT_DIR)/config/Caml.mk
