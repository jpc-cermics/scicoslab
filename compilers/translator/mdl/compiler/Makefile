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

# $Id$

ROOT_DIR=../../../..
MAIN_DIR=..

include $(ROOT_DIR)/config/Config.mk
include $(MAIN_DIR)/Objs.mk

CAML_FILES=\
 $(COMPILER_CAML_FILES)

CAML_SOURCES=

CAML_INCLUDES=\
 -I +ocamlderive\
 -I $(MAIN_DIR)/basics -I $(MAIN_DIR)/configuration\
 -I $(MAIN_DIR)/parsing -I $(MAIN_DIR)/dast\
 -I $(MAIN_DIR)/inheritance -I $(MAIN_DIR)/split\
 -I $(MAIN_DIR)/translation -I $(MAIN_DIR)/genr_block

BYT_OBJS=$(COMPILER_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

OTHER_BYT_OBJS=\
 lib_print.cmo\
 $(BASICS_BYT_OBJS) $(CONFIGURATION_BYT_OBJS)\
 $(LEX_BYT_OBJS) $(PARSE_BYT_OBJS)\
 $(DAST_BYT_OBJS) $(INHERITANCE_BYT_OBJS)\
 $(SPLIT_BYT_OBJS) $(TRANSLATION_BYT_OBJS)\
 $(GENR_BLOCK_BYT_OBJS)

OTHER_BIN_OBJS=$(OTHER_BYT_OBJS:.cmo=.cmx)

LINK_BYT_OBJS=$(OTHER_BYT_OBJS) $(BYT_OBJS)
LINK_BIN_OBJS=$(LINK_BYT_OBJS:.cmo=.cmx)

EXE=mdl_compile

SUB_DIRS=

default: $(EXE)

all: byt bin default

byt: $(EXE).byt

$(EXE).byt: $(BYT_OBJS)
	$(CAML_BYT) -o $(EXE).byt $(LINK_BYT_OBJS)

bin: $(EXE).bin

$(EXE).bin: $(BIN_OBJS)
	$(CAML_BIN) -o $(EXE).bin $(LINK_BIN_OBJS)

$(EXE): $(EXE).bin
	$(CPC) $(EXE).bin $(EXE)

test:: $(MDL_FILES)
	@for i in `cat $(MDL_FILES)`; do \
	  echo "--> Test explicit \`\`$$i''" && \
	  ./$(EXE) -I $(TEST_DATA_DIR) $(TEST_DATA_DIR)/$$i > $$i.output; \
	  IER=$$? && \
	  if test $$IER -ne 0; then exit $$IER; fi && \
	  echo "<-- Test explicit \`\`$$i'' passed"; \
	done

clean::
	$(RM) $(EXE) $(EXE).b* *.output
	$(RM) explicit/*.output

include $(ROOT_DIR)/config/Caml.mk
