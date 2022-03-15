#/* -*- Mode: Makefile -*- */

include ../../Path.incl

include $(SCIDIR)/Makefile.incl

all	::
	@echo running builder 
	@$(SCIDIR)/bin/scilab -nw -e "exec('builder.sce');quit" 

clean	::
	@cd src; make clean
	@rm -f -r bin

distclean:: clean


message:
	@echo "------------------------------------------";
	@echo "At Scilab prompt, enter:";
	@echo "-->exec loader.sce";
	@echo "------------------------------------------";

ignore:
	svn propset svn:ignore -F .cvsignore .


