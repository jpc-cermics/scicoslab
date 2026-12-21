SHELL = /bin/sh

include ../../Path.incl
include ../../Makefile.incl

MACROS = kernel \
	percent \
	sci_files \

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
