#/* -*- Mode: Makefile -*- */
SHELL = /bin/sh

all	::
	@cd macros && $(MAKE) -s --no-print-directory all
	@cd metanet && $(MAKE) -s --no-print-directory all
	@cd src && $(MAKE) all

clean	::
	@cd src && $(MAKE) clean

distclean::
	@cd src && $(MAKE) distclean
	@cd macros && $(MAKE) -s --no-print-directory distclean
	@cd metanet && $(MAKE) -s --no-print-directory distclean

message:
	@echo "------------------------------------------";
	@echo "At Scilab prompt, enter:";
	@echo "-->exec loader.sce";
	@echo "------------------------------------------";
