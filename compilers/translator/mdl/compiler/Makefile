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

ROOT_DIR=..

include $(ROOT_DIR)/config/Config.mk
include $(ROOT_DIR)/Objs.mk

#CAMLBYTCONFIG=-annot -w A -warn-error Ae -g $(CAMLBYTINCLUDES)
#CAMLBINCONFIG=-w A -warn-error Ae $(CAMLBININCLUDES)\
# -unsafe -noassert -inline 10000

CAML_FILES=\
 $(COMPILER_CAML_FILES)

CAML_SOURCES=

CAMLC_INCLUDES=\
 -I $(ROOT_DIR)/basics -I $(ROOT_DIR)/configuration\
 -I $(ROOT_DIR)/parsing -I $(ROOT_DIR)/dast\
 -I $(ROOT_DIR)/inheritance -I $(ROOT_DIR)/split\
 -I $(ROOT_DIR)/translation -I $(ROOT_DIR)/genr_block

BYT_OBJS=$(COMPILER_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

OTHER_BYT_OBJS=\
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
	$(CAMLC_BYT) -o $(EXE).byt $(LINK_BYT_OBJS)

bin: $(EXE).bin

$(EXE).bin: $(BIN_OBJS)
	$(CAMLC_BIN) -o $(EXE).bin $(LINK_BIN_OBJS)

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
