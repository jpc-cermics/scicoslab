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

ROOT_DIR=../../../../..
MAIN_DIR=../..

include $(ROOT_DIR)/config/Config.mk

include $(MAIN_DIR)/Objs.mk

TEST_DATA_DIR=$(MAIN_DIR)/test_data
MDI_LIST=$(TEST_DATA_DIR)/mdi_list
MDL_LIST=$(TEST_DATA_DIR)/mdl_list

MDL_FILES=$(MDI_LIST) $(MDL_LIST)

CAML_FILES=main.ml

BYT_OBJS=$(CAML_FILES:.ml=.cmo)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

OTHER_BYT_OBJS=\
 $(BASICS_BYT_OBJS) $(CONFIGURATION_BYT_OBJS)\
 $(LEX_BYT_OBJS) $(PARSE_BYT_OBJS)\
 $(DAST_BYT_OBJS) $(INHERITANCE_BYT_OBJS) $(SPLIT_BYT_OBJS)\
 $(TRANSLATION_BYT_OBJS)\
 $(GENR_BLOCK_BYT_OBJS)\
 main_gen.cmo

OTHER_BIN_OBJS=$(OTHER_BYT_OBJS:.cmo=.cmx)

LINK_BYT_OBJS=$(OTHER_BYT_OBJS) $(BYT_OBJS)
LINK_BIN_OBJS=$(LINK_BYT_OBJS:.cmo=.cmx)

EXE=mdl_translate_file

SUB_DIRS=$(MAIN_DIR)/genr_block

.PHONY: genr_block

default: $(EXE)

all: genr_block byt bin default

genr_block:
	(cd $(MAIN_DIR)/genr_block; \
	 $(MAKE))

byt: $(BYT_OBJS) $(EXE).byt

$(EXE).byt: $(BYT_OBJS)
	$(CAML_BYT) -o $(EXE).byt $(LINK_BYT_OBJS)

bin: $(BIN_OBJS) $(EXE).bin

$(EXE).bin: $(BIN_OBJS)
	$(CAML_BIN) -o $(EXE).bin $(LINK_BIN_OBJS)

$(EXE): $(EXE).bin
	$(CPC) $(EXE).bin $(EXE)

test:: $(MDL_FILES) $(EXE)
	@for i in `cat $(MDL_LIST)`; do\
	  echo "--> Test translate \`\`$$i''" &&\
	  ./$(EXE) -I $(TEST_DATA_DIR) $(TEST_DATA_DIR)/$$i > $$i.output;\
	  IER=$$? &&\
	  if test $$IER -ne 0; then exit $$IER; fi &&\
	  echo "<-- Test translate \`\`$$i'' passed";\
	done

clean::
	$(RM) $(EXE) $(EXE).b* *.output
	$(RM) explicit/*.output

include $(ROOT_DIR)/config/Caml.mk
