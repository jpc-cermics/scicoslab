SHELL = /bin/sh
SILENT=$(findstring -s,$(MFLAGS))

ROOT_DIR=../../..

include $(ROOT_DIR)/Path.incl 
include $(SCIDIR)/Makefile.incl

all	:: Makelib job 
	make -f Makelib

Makelib : builder.sce
	@echo running builder 
	@$(SCIDIR)/bin/scilab -nw -e "exec('builder.sce');quit"

job	: 
	make -f Makelib
	@$(RM) -f -r .libs

tests	: all
	make -f Makelib tests 

clean	::
	@if test "x$(SILENT)" != "x-s"; then echo "cleaning";fi
	@$(RM) -f -r *.o *.lo *.la *.so .libs

distclean:: clean 
	@$(RM) -f Makelib 
	@$(RM) -f *.dia  *_gateway.c 










