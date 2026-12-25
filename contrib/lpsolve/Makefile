#/* -*- Mode: Makefile -*- */
SHELL = /bin/sh

# LPSOLVE_LIBDIR, set by configure (empty if liblpsolve55 was not found)
-include src/Path.incl

all	::
	@if test -n "$(LPSOLVE_LIBDIR)" ; then \
	  (cd macros && $(MAKE) -s --no-print-directory all) && \
	  (cd src && $(MAKE) all) ; \
	else \
	  echo "lpsolve not built: liblpsolve55 not found by configure" ; \
	fi

clean	::
	@cd src && $(MAKE) clean

distclean:: 
	@cd src && $(MAKE) distclean
	@cd macros && $(MAKE) -s --no-print-directory distclean

message:
	@echo "------------------------------------------";
	@echo "At Scilab prompt, enter:";
	@echo "-->exec loader.sce";
	@echo "------------------------------------------";
