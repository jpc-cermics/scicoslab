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

#ROOT_DIR=../../..
MAIN_DIR=.
ROOT_DIR=.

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

.PHONY: exebyt exebin info identity ignore bannerize
.PHONY: test test-no-warnings test-nw

byt: $(CAML_FILES) exebyt

bin: $(CAML_FILES) $(BIN_OBJS) $(EXE).bin exebin

prerequisites:
	for i in $(PREREQUISITE_DIRS); do\
	  (\cd $$i && $(MAKE) all);\
	done

prerequisites-no-warnings:
	for i in $(PREREQUISITE_DIRS); do\
	  (\cd $$i && env SIMPORT_FLAGS=-no-warnings $(MAKE) all);\
	done

exebyt: $(EXE).byt
	$(CPC) $(EXE).byt $(EXE)

exebin: $(EXE).bin
	$(CPC) $(EXE).bin $(EXE)

$(EXE).byt: $(LINK_BYT_OBJS)
	$(CAML_BYT) -o $(EXE).byt $(LINK_BYT_OBJS)

$(EXE).bin: $(LINK_BIN_OBJS)
	$(CAML_BIN) -o $(EXE).bin $(LINK_BIN_OBJS)

test: prerequisites
	(cd test_data && $(MAKE) all compile)

test-no-warnings: prerequisites-no-warnings
        (cd test_data && env SIMPORT_FLAGS=-no-warnings $(MAKE) all compile)

test-nw: test-no-warnings

test-nsp: prerequisites
	(cd test_data && $(MAKE) all compile-nsp)

clean-test:
	@(cd test_data && $(MAKE) clean-all)

clean-all::
	@$(MAKE) clean-test

clean::
	$(RM) $(EXE) $(EXE).b*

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
	echo "CAML_BYT_INCLUDES are" &&\
	echo $(CAML_BYT_INCLUDES) &&\
	echo "CAML_COMP_FLAGS are" &&\
	echo $(CAML_COMP_FLAGS) &&\
	echo "CAML_BYT_FLAGS are" &&\
	echo $(CAML_BYT_FLAGS) &&\
	echo "CAML_BIN_FLAGS are" &&\
	echo $(CAML_BIN_FLAGS) &&\
	echo "CAML_BYT is" &&\
	echo $(CAML_BYT) &&\
	echo "CAML_BIN is" &&\
	echo $(CAML_BIN) &&\
	echo &&\
	echo "CAML_GENERATED_FILES are" &&\
	echo $(CAML_GENERATED_FILES) &&\
	echo

identity:
	FILES=`find . -type f -a -exec grep -l '$$Id:' {} \; | grep -v .svn` &&\
	for file in $$FILES; do\
	  svn propset svn:keywords "Id" $$file;\
	  IER=$$? &&\
	  case $$IER in\
	    0) ;;\
	    *) echo "Cannot make $@ for file $$file" &&\
	       exit $$IER;;\
	  esac;\
	done

ignore:
	DIRS=`find . -type d | grep -v .svn` &&\
	for dir in $$DIRS; do\
	  echo $$dir &&\
	  if test -d $$dir/.svn; then\
	    if test -r $$dir/.cvsignore; then\
	      (cd $$dir &&\
	       svn propset svn:ignore -F ./.cvsignore .);\
	    fi;\
	  fi;\
	  IER=$$? &&\
	  case $$IER in\
	    0) ;;\
	    *) echo "Cannot make $@ in directory $$dir" &&\
	       exit $$IER;;\
	  esac;\
	done

bannerize: $(FILE_TO_BANNERIZE)

include $(ROOT_DIR)/config/Caml.mk
