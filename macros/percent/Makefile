SHELL = /bin/sh

include ../../Path.incl
include ../../Makefile.incl

all:: lib

SCI_FILES = $(wildcard *.sci)

lib: $(SCI_FILES) buildmacros.sce
	@echo -n Building macros
	@../../bin/scilab -nwni -nb -ns -e "load('SCI/macros/util/lib');load('SCI/macros/percent/lib');exec('%c_a_c.sci');exec('buildmacros.sce');quit;"
	@echo "... done"

release :: all

distclean::
	@$(RM) *.bin lib names 


