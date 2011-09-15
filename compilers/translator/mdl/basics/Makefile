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

CAML_FILES=$(BASICS_CAML_FILES)

BYT_OBJS=$(BASICS_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

all: byt bin

byt: $(BYT_OBJS)

bin: $(BIN_OBJS)

mdl_basics_print.ml: mdl_basics.mli
	$(CAML_PPG) -f mdl_basics.mli -t $@-tmp
	echo "open Mdl_basics;;" > $@
	echo "open Hash_table;;" >> $@
	cat $@-tmp >> $@
	$(RM) $@-tmp

include $(ROOT_DIR)/config/Caml.mk
