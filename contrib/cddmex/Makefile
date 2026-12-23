#/* -*- Mode: Makefile -*- */

include ../../Path.incl

include $(SCIDIR)/Makefile.incl

all	:: 
	@echo running builder 
	@$(SCIDIR)/bin/scilab -nb -nw -e "exec('builder.sce');quit" 

clean	::
	@cd src; make $(MFLAGS) clean
	@cd src/libcdd; make  $(MFLAGS) clean

distclean:: clean

message:
	@echo "------------------------------------------";
	@echo "At Scilab prompt, enter:";
	@echo "-->exec loader.sce";
	@echo "------------------------------------------";



