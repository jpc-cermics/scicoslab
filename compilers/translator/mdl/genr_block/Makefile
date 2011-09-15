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
include Objs.mk

CAML_FILES=$(GENR_BLOCK_CAML_FILES)

CAML_INCLUDES=\
 -I $(MAIN_DIR)/basics -I $(MAIN_DIR)/configuration\
 -I $(MAIN_DIR)/parsing -I $(MAIN_DIR)/dast -I $(MAIN_DIR)/inheritance\
 -I $(MAIN_DIR)/split\
 -I $(MAIN_DIR)/translation

BYT_OBJS=$(GENR_BLOCK_BYT_OBJS:.ml=.cmo)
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
