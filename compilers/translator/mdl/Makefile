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

STEPS=\
 simulinklibs\
 test_data\
 basics configuration\
 parsing dast inheritance split\
 translation genr_block\
 compiler\
 driver

SUB_DIRS=$(STEPS)

.PHONY: identity

all:

test_lex:
	(cd parsing/test/lex && \
	 $(MAKE) test)

test_parse:
	(cd parsing/test/parse && \
	 $(MAKE) test)

test_dast:
	(cd dast && \
	 $(MAKE) test)

test_inheritance:
	(cd inheritance && \
	 $(MAKE) test)

test_split:
	(cd split && \
	 $(MAKE) test)

test_translation:
	(cd translation && \
	 $(MAKE) test)

identity:
	find . -name '*.ml' -exec svn propset svn:keywords Id {} \;
	find . -name '*.ml[ily]' -exec svn propset svn:keywords Id {} \;
	find . -name 'Makefile' -exec svn propset svn:keywords Id {} \;
	find . -name '*.mk' -exec svn propset svn:keywords Id {} \;
	find . -name '*.mk.in' -exec svn propset svn:keywords Id {} \;

include $(ROOT_DIR)/config/Caml.mk
