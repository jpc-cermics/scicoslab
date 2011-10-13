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

default: $(COMPILE)

all: byt bin

byt: translated_block_list $(BYT_OBJS)

bin: translated_block_list $(BIN_OBJS)

translated_block_list:
	ls *.ml > translated_block_list

clean::
	$(RM) translated_block_list

include $(ROOT_DIR)/config/Caml.mk

toto: crane_backup.sci

crane_backup.sci:
	../driver/simport -I ../test_data ../test_data/explicit/crane_backup.mdl

clean::
	rm -f crane_backup.sci
