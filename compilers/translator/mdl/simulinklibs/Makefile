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

ROOT_DIR=..

include $(ROOT_DIR)/config/Config.mk

MATLAB=matlab
MATLAB_GENERATOR=exportall.m

GENERATED_BUILTIN_FILES=pervasives.mdi

SUB_DIRS=

all: $(ROOT_DIR)/test_data/$(GENERATED_BUILTIN_FILES)

$(GENERATED_BUILTIN_FILES): $(MATLAB_GENERATOR)
	$(MATLAB) < $(MATLAB_GENERATOR)

$(ROOT_DIR)/test_data/$(GENERATED_BUILTIN_FILES): $(GENERATED_BUILTIN_FILES)
	$(CPC) $(GENERATED_BUILTIN_FILES) $(ROOT_DIR)/test_data

clean::
	$(RM) *~

clean_generated:
	$(RM) $(GENERATED_BUILTIN_FILES)

include $(ROOT_DIR)/config/Caml.mk
