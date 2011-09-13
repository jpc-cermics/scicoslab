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

# $Id: Caml.mk,v 1.29 2011-06-21 15:45:36 weis Exp $

# This Makefile defines generic rules to compile various kinds of Caml source
# files and to automatically handle their dependencies.

# This Makefile also defines two entries:
# - clean (to clean up the compiled files)
# - depend (to recompute the dependency order).

# This Makefile should be included at the end of the Makefile that handles a
# set of Caml files (to build a library or an application).
# Simpy write at the end of your Makefile:
# include path_to_Caml.mk/Caml.mk

.PHONY: all bin byt clean cleandir configure depend beforedepend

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

# Generic clean up
cleandir::
	$(RM) *.cm[ioxa] *.cmxa *.o *.a *.annot *.output *.obj *.lib *~ .*~ a.out .\#*

clean:: cleandir
#	($(MAKE) depend) || exit $$?

configure:: cleandir

# Rebuilding dependencies
depend: $(CAML_FILES)
	$(CAML_DEP) $(CAML_INCLUDES) $(CAML_FILES) > .depend

include .depend
