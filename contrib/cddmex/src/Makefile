SHELL = /bin/sh
SILENT=$(findstring -s,$(MFLAGS))

include ../../../Path.incl 

include $(SCIDIR)/Makefile.incl

all	:: builder.sce
	@echo "running builder (be patient)"
	@$(SCIDIR)/bin/scilab -nw -nb -e "exec('builder.sce');quit"
	@echo "At prompt, enter:";
	@echo "-->exec loader.sce";
	@echo "----------------------------------------------------";

clean	::
	@if test "x$(SILENT)" != "x-s"; then echo "cleaning";fi
	@$(RM) -f -r *.o *.lo *.la *.so *.sl *.a *.dia *~
	@$(RM) -f -r .libs
	@$(RM) -f loader.sce Makelib libcddmex.c

distclean:: clean 





