#/* -*- Mode: Makefile -*- */
SHELL = /bin/sh
SILENT=$(findstring -s,$(MFLAGS))

include ../../Path.incl

include $(SCIDIR)/Makefile.incl

all	:: 
	@cd macros && $(MAKE) -s --no-print-directory all
	@echo running builder 
	@$(SCIDIR)/bin/scilab -nb -nw -e "exec('builder.sce');quit" 

clean	::
	@cd src; make $(MFLAGS) clean

distclean:: clean
	@cd macros && $(MAKE) -s --no-print-directory distclean

message:
	@echo "------------------------------------------";
	@echo "At Scilab prompt, enter:";
	@echo "-->exec loader.sce";
	@echo "------------------------------------------";



