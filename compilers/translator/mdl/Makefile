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

ROOT_DIR=../../..
MAIN_DIR=.

include $(ROOT_DIR)/config/Config.mk

STEPS=\
 simulinklibs\
 test_data\
 derive\
 basics\
 configuration\
 parsing\
 dast\
 inheritance\
 split\
 translation\
 genr_block\
 compiler\
 driver\

include Objs.mk

CAML_FILES=$(MDL_CAML_FILES)
CAML_INCLUDES=$(MDL_CAML_INCLUDES)
CAML_GENERATED_FILES=$(MDL_CAML_GENERATED_FILES)

BYT_OBJS=$(MDL_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

COMPILE=byt

default: $(COMPILE)

byt: $(CAML_FILES) $(BYT_OBJS)

bin: $(CAML_FILES) $(BIN_OBJS)

info:
	@echo &&\
	echo "CAML_FILES are" &&\
	echo $(CAML_FILES) &&\
	echo "BYT_OBJS are" &&\
	echo $(BYT_OBJS) &&\
	echo

include $(ROOT_DIR)/config/Caml.mk
