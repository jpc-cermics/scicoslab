#/* -*- Mode: Makefile -*- */
SHELL = /bin/sh

all	::
	@cd macros && $(MAKE) -s --no-print-directory all
	@cd metanet && $(MAKE) -s --no-print-directory all
	@cd src && $(MAKE) $(MFLAGS) all

clean	::
	@cd src && $(MAKE) $(MFLAGS) clean

distclean::
	@cd src && $(MAKE) $(MFLAGS) distclean
	@cd macros && $(MAKE) -s --no-print-directory distclean
	@cd metanet && $(MAKE) -s --no-print-directory distclean

message:
	@echo "------------------------------------------";
	@echo "At Scilab prompt, enter:";
	@echo "-->exec loader.sce";
	@echo "------------------------------------------";
