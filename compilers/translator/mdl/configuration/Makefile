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

# $Id$ #

ROOT_DIR=../../../..
MAIN_DIR=..

include $(ROOT_DIR)/config/Config.mk

include $(MAIN_DIR)/Objs.mk

CAML_FILES=$(CONFIGURATION_CAML_FILES)

BYT_OBJS=$(CONFIGURATION_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

CAML_GENERATED_FILES=\
 mdl_configuration_print.ml

default: $(COMPILE)

all: byt bin

byt: $(CAML_GENERATED_FILES) $(BYT_OBJS)

bin: $(CAML_GENERATED_FILES) $(BIN_OBJS)

mdl_configuration_print.ml: mdl_configuration.mli
	$(RM) $@ && \
	$(CAML_GEN) mdl_configuration.mli && \
	chmod -w $@

include $(ROOT_DIR)/config/Caml.mk
