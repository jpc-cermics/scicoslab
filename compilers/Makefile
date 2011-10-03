######################################################################
#                                                                    #
#                           ScicosLab                                #
#                                                                    #
#          Pierre Weis, INRIA Rocquencourt                           #
#                                                                    #
#  Copyright 2010-2011,                                              #
#  Institut National de Recherche en Informatique et en Automatique. #
#  All rights reserved.                                              #
#                                                                    #
#  This file is distributed under the terms of the Q Public License. #
#                                                                    #
######################################################################

# $Id$

ROOT_DIR=..

include $(ROOT_DIR)/config/Config.mk

SUB_DIRS=xml2translator translator/modelica translator/mdl scicosc modelicac

EXECUTABLES=\
 xml2translator/XML2Modelica\
 translator/modelica/translation/translator\
 scicosc/paksazi\
 modelicac/modelicac

IN_PROGRESS=translator/mdl/driver/simport\

SRC_INSTALL_DIR=$(SRC_ROOT_DIR)/scilab

.PHONY: all byt bin install clean distclean

.PHONY: all byt bin install install_src clean distclean

default: $(COMPILE)

all: byt bin

byt bin:
	@for d in $(SUB_DIRS); do\
	   (cd $$d && $(MAKE) $@);\
	   IER=$$? &&\
	   case $$IER in\
	    0) ;;\
	    *) echo "Cannot make $@ in sub directory $$d";\
	       exit $$IER;;\
	   esac;\
	done &&\
	$(MAKE) install_src

install:
	@if ! test -d $(PREFIX_INSTALL_DIR); then\
	 (mkdir $(PREFIX_INSTALL_DIR); \
	  mkdir $(PREFIX_INSTALL_DIR)/bin);\
	fi;
	@for file in $(EXECUTABLES); do\
	  command=$$(basename $$file) &&\
	  $(CPC) $${file}_$(COMPILE)$(EXE_EXT) $(PREFIX_INSTALL_DIR)/bin/$${command}$(EXE_EXT);\
	   IER=$$? &&\
	   case $$IER in\
	    0) ;;\
	    *) echo "Cannot make $@ in sub directory $$d";\
	       exit $$IER;;\
	   esac;\
	done

install_src:
	@for file in $(EXECUTABLES); do\
	  command=$$(basename $$file) &&\
	  $(CPC) $${file}_$(COMPILE)$(EXE_EXT) $(SRC_INSTALL_DIR)/bin/$${command}$(EXE_EXT);\
	   IER=$$? &&\
	   case $$IER in\
	    0) ;;\
	    *) echo "Cannot make $@";\
	       exit $$IER;;\
	   esac;\
	done

clean_src:
	@for file in $(EXECUTABLES); do\
	  command=$$(basename $$file) &&\
	  $(RM) $(SRC_INSTALL_DIR)/bin/$${command}$(EXE_EXT);\
	   IER=$$? &&\
	   case $$IER in\
	    0) ;;\
	    *) echo "Cannot make $@";\
	       exit $$IER;;\
	   esac;\
	done

clean: clean_src
	@for d in $(SUB_DIRS); do\
	  (cd $$d && $(MAKE) clean);\
	  IER=$$? &&\
	  case $$IER in\
	   0) ;;\
	   *) echo "Cannot make $@ in sub directory $$d";\
	      exit $$IER;;\
	  esac;\
	done &&\
	for file in $(EXECUTABLES); do\
	  command=$$(basename $$file) &&\
	  $(RM) $(SRC_INSTALL_DIR)/$${command}$(EXE_EXT);\
	  IER=$$? &&\
	  case $$IER in\
	   0) ;;\
	   *) echo "Cannot make $@";\
	      exit $$IER;;\
	  esac;\
	done

distclean: clean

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
