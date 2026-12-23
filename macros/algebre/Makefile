SHELL = /bin/sh
# à placer avant tout "include"
MKDIR := $(patsubst %/,%,$(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
# chemin absolu complet : /home/jpc/projet/macros
DIR := $(CURDIR)
# seulement le nom : macros
NAME := $(notdir $(CURDIR))
UP=.

include ../../Path.incl
include ../../Makefile.incl

all:: lib

SCI_FILES = $(wildcard *.sci)

lib: $(SCI_FILES) buildmacros.sce
	@echo -n Building macros in $(NAME)
	@../../bin/scilab -nwni -nb -ns -e "load('SCI/macros/util/lib');load('SCI/macros/percent/lib');exec('buildmacros.sce');quit;"
	@echo "... done"

release :: all

distclean::
	@$(RM) *.bin lib names 


