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

CAML_FILES=driver.ml

BYT_OBJS=$(CAML_FILES:.ml=.cmo)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

OTHER_BYT_OBJS=\
 $(BASICS_BYT_OBJS) $(CONFIGURATION_BYT_OBJS)\
 $(LEX_BYT_OBJS) $(PARSE_BYT_OBJS)\
 $(DAST_BYT_OBJS) $(INHERITANCE_BYT_OBJS) $(SPLIT_BYT_OBJS)\
 $(TRANSLATION_BYT_OBJS) $(GENR_BLOCK_BYT_OBJS)\
 main_gen.cmo

OTHER_BIN_OBJS=$(OTHER_BYT_OBJS:.cmo=.cmx)

LINK_BYT_OBJS=$(OTHER_BYT_OBJS) $(BYT_OBJS)
LINK_BIN_OBJS=$(LINK_BYT_OBJS:.cmo=.cmx)

EXE=simport

SUB_DIRS=

default: $(EXE)

all: byt bin default

byt: $(BYT_OBJS) $(EXE).byt

$(EXE).byt: $(BYT_OBJS)
	$(CAML_BYT) -o $(EXE).byt $(LINK_BYT_OBJS)

bin: $(BIN_OBJS) $(EXE).bin

$(EXE).bin: $(BIN_OBJS)
	$(CAML_BIN) -o $(EXE).bin $(LINK_BIN_OBJS)

$(EXE): $(EXE).bin
	$(CPC) $(EXE).bin $(EXE)

clean::
	$(RM) $(EXE) $(EXE).b* *.output

include $(ROOT_DIR)/config/Caml.mk
