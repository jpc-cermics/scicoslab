######################################################################
#                                                                    #
#                           Moca                                     #
#                                                                    #
#          Pierre Weis, INRIA Rocquencourt                           #
#          Frédéric Blanqui, projet Protheo, INRIA Lorraine          #
#                                                                    #
#  Copyright 2005-2008,                                              #
#  Institut National de Recherche en Informatique et en Automatique. #
#  All rights reserved.                                              #
#                                                                    #
#  This file is distributed under the terms of the Q Public License. #
#                                                                    #
######################################################################

# $Id$

# This Makefile defines generic rules to compile various kinds of Caml source
# files and to automatically handle their dependencies.

# This Makefile also defines two entries:
# - clean (to clean up the compiled files)
# - depend (to recompute the dependency order).

# This Makefile should be included at the end of the Makefile that handles a
# set of Caml files (to build a library or an application).
# Simpy write at the end of your Makefile:
# include path_to_Caml.mk/Caml.mk

.PHONY: default all bin byt clean cleandir configure depend beforedepend test

# Default target
default: $(COMPILE)

# Main targets
all byt bin:
	@if test -n "$(SUB_DIRS)"; then\
	  for i in $(SUB_DIRS); do\
	    (echo "--> $$i" &&\
	     cd $$i && $(MAKE) $@ &&\
	     echo "<-- $$i");\
	    IER=$$? &&\
	    case $$? in\
	      0) ;;\
	      *) exit $$IER;;\
	    esac;\
	  done;\
	fi

# Generic clean up
cleandir:
	$(RM) *.cm[ioxa] *.cmxa *.o *.a *.annot *.output *.obj *.lib \
	 *~ .*~ a.out .\#*

clean:: cleandir
#	($(MAKE) depend) || exit $$?

clean-all::
	$(MAKE) clean
	$(RM) $(CAML_GENERATED_FILES)
	$(MAKE) depend

configure:: cleandir

# Rebuilding dependencies
depend:: $(CAML_FILES) beforedepend
	$(CAML_DEP) $(CAML_INCLUDES) $(CAML_FILES) > .depend

beforedepend: $(CAML_GENERATED_FILES)

clean clean-all depend::
	@if test -n "$(SUB_DIRS)"; then\
	  for i in $(SUB_DIRS); do\
	    (echo "--> $$i" &&\
	     cd $$i && $(MAKE) $@ &&\
	     echo "<-- $$i");\
	    IER=$$? &&\
	    case $$? in\
	      0) ;;\
	      *) exit $$IER;;\
	    esac;\
	  done;\
	fi

# Compilation rules
.SUFFIXES:
.SUFFIXES: .cmx .cmxa .cmo .cmi .cma .ml .mli .mll .mly .mlin .mliin

.ml.cmo:
	$(CAML_BYT) -c $<
.mli.cmi:
	$(CAML_BYT) -c $<

.ml.cmx:
	$(CAML_BIN) -c $<

.mll.ml:
	$(CAML_LEX) $<

.mly.ml:
	$(CAML_YAC) $<

.mly.mli:
	$(CAML_YAC) $<

.mlin.ml:
	$(RM) $@
	$(HTMLCCONF) -i $< -o $@

.mliin.mli:
	$(RM) $@
	$(HTMLCCONF) -i $< -o $@

include .depend
