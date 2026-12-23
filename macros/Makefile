SHELL = /bin/sh
# à placer avant tout "include"
# MKDIR := $(patsubst %/,%,$(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
# chemin absolu complet : /home/jpc/projet/macros
# DIR := $(CURDIR)
# seulement le nom : macros
NAME := $(notdir $(CURDIR))
UP=.

# percent and util must be done firsts 
.NOTPARALLEL:

include ../Path.incl
include ../Makefile.incl

MAKEFLAGS += -s --no-print-directory
CFLAGS = $(CC_OPTIONS) 

all:: Progs 

release:: Progs

distclean::
	@$(RM) Lib Name Gengatsce Gensosce Gensomex Tomake Forwin
	@$(RM) Lib.o Name.o Gengatsce.o Gensosce.o Gesomex.o Tomake.o Forwin.o

Progs : Lib Name Gengatsce Gensosce Gensomex Tomake Forwin

Lib:  Lib.c 
	@$(RM) $@
	@echo compiling $?
	@$(CC) $(CFLAGS) -o $@ $?  $(CC_LDFLAGS) 

Name:  Name.c 
	@$(RM) $@
	@echo compiling $?
	@$(CC) $(CFLAGS) -o $@ $?  $(CC_LDFLAGS) 

Gengatsce:  Gengatsce.c 
	@$(RM) $@
	@echo compiling $?
	@$(CC) $(CFLAGS) -o $@ $?  $(CC_LDFLAGS) 

Gensosce:  Gensosce.c 
	@$(RM) $@
	@echo compiling $?
	@$(CC) $(CFLAGS) -o $@ $?  $(CC_LDFLAGS) 

Gensomex:  Gensomex.c 
	@$(RM) $@
	@echo compiling $?
	@$(CC) $(CFLAGS) -o $@ $?  $(CC_LDFLAGS) 

Tomake:  Tomake.c 
	@$(RM) $@
	@echo compiling $?
	@$(CC) $(CFLAGS) -o $@ $?  $(CC_LDFLAGS) 

Forwin:  Forwin.c 
	@$(RM) $@
	@echo compiling $?
	@$(CC) $(CFLAGS) -o $@ $?  $(CC_LDFLAGS) 


MACROS = util  \
	     percent \
	     algebre \
	     arma \
	     auto \
	     calpol \
	     elem \
	     int \
	     metanet \
	     mtlb \
	     optim \
	     robust \
	     sci2for \
	     signal \
	     sound \
	     statistics \
	     tdcs \
	     texmacs \
	     tksci \
	     xdess \
	     sparse \
	     scicos \
	     scicos_blocks \
	     m2sci \
	     gui \
	     maxplus \
	     scitexgendoc \
	     scicosapi \

all clean distclean release::
	@echo "building macros in macros/*"
	@case '${MFLAGS}' in *[ik]*) set +e;; esac; \
	for i in $(MACROS) ;\
	do \
		(cd $$i && \
		$(MAKE) UP=$(NAME) $(MFLAGS) $@ ); \
	   	IER=$$? &&\
	   	case $$IER in\
	    	0) ;;\
	    	*) echo "Cannot make $@ in sub directory $$d";\
	       	  exit $$IER;;\
	   	esac;\
	done
