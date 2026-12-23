SHELL = /bin/sh

include ../../Path.incl
include ../../Makefile.incl

MACROS = auxi main  util  xmltotex

all clean distclean release::
	@case '${MFLAGS}' in *[ik]*) set +e;; esac; \
	for i in $(MACROS) ;\
	do \
		(cd $$i && \
		$(MAKE) $(MFLAGS) $@ ); \
	   	IER=$$? &&\
	   	case $$IER in\
	    	0) ;;\
	    	*) echo "Cannot make $@ in sub directory $$d";\
	       	  exit $$IER;;\
	   	esac;\
	done
