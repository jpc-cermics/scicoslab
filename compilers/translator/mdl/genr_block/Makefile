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

ROOT_DIR=..

include $(ROOT_DIR)/config/Config.mk

include Objs.mk

CAML_FILES=$(GENR_BLOCK_CAML_FILES)

CAMLC_INCLUDES=\
 -I $(ROOT_DIR)/basics -I $(ROOT_DIR)/configuration\
 -I $(ROOT_DIR)/parsing -I $(ROOT_DIR)/dast -I $(ROOT_DIR)/inheritance\
 -I $(ROOT_DIR)/split\
 -I $(ROOT_DIR)/translation

BYT_OBJS=$(GENR_BLOCK_BYT_OBJS:.ml=.cmo)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

all: translated_block_list byt bin

byt: $(BYT_OBJS)

bin: $(BIN_OBJS)

translated_block_list:
	ls *.ml > translated_block_list

clean::
	$(RM) translated_block_list

include $(ROOT_DIR)/config/Caml.mk
