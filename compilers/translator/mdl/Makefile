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

BYT_OBJS=$(MLDL_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

default: $(COMPILE)

byt: $(CAML_FILES) $(BYT_OBJS)

bin: $(CAML_FILES) $(BIN_OBJS)

include $(ROOT_DIR)/config/Caml.mk

.SUFFIX:_print.ml

_print.ml.mli:
	$(RM) $@ &&\
	$(CAML_GEN) -f $< -t $@ &&\
	$(CHMOD) a-w $@

