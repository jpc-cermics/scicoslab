SHELL = /bin/sh
SILENT=$(findstring -s,$(MFLAGS))

all	:

clean	::
	@if test "x$(SILENT)" != "x-s"; then echo "cleaning";fi
	@$(RM) -f -r *.o *.lo *.la *.so *.sl *.a *.dia *~
	@$(RM) -f -r .libs
	@$(RM) -f loader.sce Makelib mexscilab.c

distclean:: clean 

ignore:
	svn propset svn:ignore -F .cvsignore .





