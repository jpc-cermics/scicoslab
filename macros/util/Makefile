SHELL = /bin/sh

include ../../Path.incl
include ../../Makefile.incl

all:: lib

lib: $(SCI_FILES) buildmacros.sce
	@echo -n Building macros
	@../../bin/scilab -nwni -ns -nb -e "exec('buildmacros.sce');quit;"
	@echo "... done"

release :: all

distclean::
	$(RM) *.bin lib  names


