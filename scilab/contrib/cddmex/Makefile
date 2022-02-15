#/* -*- Mode: Makefile -*- */

include ../../Path.incl

include $(SCIDIR)/Makefile.incl

all	:: 
	@echo running builder 
	@$(SCIDIR)/bin/scilab -nw -e "exec('builder.sce');quit" 

clean	::
	@cd src; make clean
	@cd src/libcdd; make clean

distclean::
	clean

message:
	@echo "------------------------------------------";
	@echo "At Scilab prompt, enter:";
	@echo "-->exec loader.sce";
	@echo "------------------------------------------";



