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

default: all

include Objs.mk

PREREQUISITE_DIRS=\
 simulinklibs\
 test_data\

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
 matlab\
 translation\
 genr_block\
 compiler\
 driver\

CAML_FILES=$(MDL_CAML_FILES)
CAML_INCLUDES=$(MDL_CAML_INCLUDES)
CAML_GENERATED_FILES=$(MDL_CAML_GENERATED_FILES)

BYT_OBJS=$(MDL_BYT_OBJS)
BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)

LINK_BYT_OBJS=$(BYT_OBJS)
LINK_BIN_OBJS=$(BIN_OBJS)

EXE=simport

.PHONY: exebyt exebin

byt: $(CAML_FILES) exebyt

bin: $(CAML_FILES) $(BIN_OBJS) $(EXE).bin exebin

prerequisites:
	for i in $(PREREQUISITE_DIRS); do\
	  (cd $$i && $(MAKE) all);\
	done

exebyt: $(EXE).byt
	$(CPC) $(EXE).byt $(EXE)

exebin: $(EXE).bin
	$(CPC) $(EXE).bin $(EXE)

$(EXE).byt: $(LINK_BYT_OBJS)
	$(CAML_BYT) -o $(EXE).byt $(LINK_BYT_OBJS)

$(EXE).bin: $(LINK_BIN_OBJS)
	$(CAML_BIN) -o $(EXE).bin $(LINK_BIN_OBJS)

clean::
	$(RM) $(EXE) $(EXE).b*

clean-all::
	(cd test_data && $(MAKE) clean-all)

info:
	@echo &&\
	echo "CAML_FILES are" &&\
	echo $(CAML_FILES) &&\
	echo &&\
	echo "BYT_OBJS are" &&\
	echo $(BYT_OBJS) &&\
	echo &&\
	echo "CAML_INCLUDES are" &&\
	echo $(CAML_INCLUDES) &&\
	echo &&\
	echo "CAML_GENERATED_FILES are" &&\
	echo $(CAML_GENERATED_FILES) &&\
	echo

test: prerequisites
	(cd test_data && $(MAKE) all compile)

include $(ROOT_DIR)/config/Caml.mk
