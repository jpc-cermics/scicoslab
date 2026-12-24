#/* -*- Mode: Makefile -*- */

include ../../Path.incl

include $(SCIDIR)/Makefile.incl

all	::
	@cd macros && $(MAKE) -s --no-print-directory all
	@echo running builder 
	@$(SCIDIR)/bin/scilab -nb -nw -e "exec('builder.sce');quit" 

clean	::
	@cd src; make $(MFLAGS) clean
	@cd ..
	@rm -rf bin
	@rm -f loader.sce
	@rm -f macros/*.bin macros/names
	@rm -rf macros/lib

distclean:: clean

message:
	@echo "------------------------------------------";
	@echo "At Scilab prompt, enter:";
	@echo "-->exec loader.sce";
	@echo "------------------------------------------";

ignore:
	svn propset svn:ignore -F .cvsignore .


