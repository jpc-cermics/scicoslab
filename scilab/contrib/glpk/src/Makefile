SHELL = /bin/sh

include ../../../Path.incl 

include $(SCIDIR)/Makefile.incl

all	:: builder.sce 
	@echo "running builder (be patient)"
	@$(SCIDIR)/bin/scilab -nw -e "exec('builder.sce');quit"
	@echo "At prompt, enter:";
	@echo "-->exec loader.sce";
	@echo "----------------------------------------------------";

clean	::
	@echo Cleaning 
	@$(RM) -f -r *.o *.lo *.la *.so *.sl *.a *.dia *~
	@$(RM) -f -r .libs
	@$(RM) -f loader.sce Makelib libglpkmex.c

distclean:: clean 





