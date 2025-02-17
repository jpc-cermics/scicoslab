SHELL = /bin/sh
SILENT=$(findstring -s,$(MFLAGS))

include ../../../../Path.incl

include $(SCIDIR)/Makefile.incl

all	:: Makelib job 
	make -f Makelib

Makelib : builder.sce
	@echo running builder 
	@$(SCIDIR)/bin/scilab -nw -e "exec('builder.sce');quit"

job	: 
	make -f Makelib

clean	::
	@if test "x$(SILENT)" != "x-s"; then echo "cleaning";fi
	@$(RM) -f -r *.o *.lo *.la *.so *.sl *.a *.dia *~
	@$(RM) -f -r .libs
	@$(RM) -f loader.sce Makelib

distclean:: clean 









