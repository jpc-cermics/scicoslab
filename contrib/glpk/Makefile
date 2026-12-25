#/* -*- Mode: Makefile -*- */
SHELL = /bin/sh
SILENT=$(findstring -s,$(MFLAGS))

# GLPK_LIBS, set by configure (empty if GLPK was not found)
# (included first: the next file gives the absolute SCIDIR)
-include src/Path.incl
include ../../Path.incl

include $(SCIDIR)/Makefile.incl

all	:: 
	@if test -n "$(GLPK_LIBS)" ; then \
	  (cd macros && $(MAKE) -s --no-print-directory all) && \
	  (cd src && $(MAKE) $(MFLAGS) all) ; \
	else \
	  echo "glpk not built: GLPK not found by configure" ; \
	fi

clean	::
	@cd src; make $(MFLAGS) clean

distclean:: clean
	@cd macros && $(MAKE) -s --no-print-directory distclean
	@cd src && $(MAKE) -s --no-print-directory distclean

message:
	@echo "------------------------------------------";
	@echo "At Scilab prompt, enter:";
	@echo "-->exec loader.sce";
	@echo "------------------------------------------";



