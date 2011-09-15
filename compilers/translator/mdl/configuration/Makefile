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

ROOT_DIR=..

include $(ROOT_DIR)/config/Config.mk

include $(ROOT_DIR)/Objs.mk

CAML_FILES=$(CONFIGURATION_CAML_FILES)

BYT_OBJS=$(CONFIGURATION_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

CAMLC_INCLUDES=\
 -I $(ROOT_DIR)/basics

default: byt bin

all: default

byt: $(BYT_OBJS)

bin: $(BIN_OBJS)

include $(ROOT_DIR)/config/Caml.mk
