SHELL = /bin/sh

include  ../../../Path.incl
include  ../../../Makefile.incl

MACROS = cos  html  lang  main  sci  spec  str  tex

all clean distclean release::
	@case '${MFLAGS}' in *[ik]*) set +e;; esac; \
	for i in $(MACROS) ;\
	do \
		(cd $$i && echo "making $@ in $$i " && \
		$(MAKE) $(MFLAGS) $@ ); \
	   	IER=$$? &&\
	   	case $$IER in\
	    	0) ;;\
	    	*) echo "Cannot make $@ in sub directory $$d";\
	       	  exit $$IER;;\
	   	esac;\
	done
