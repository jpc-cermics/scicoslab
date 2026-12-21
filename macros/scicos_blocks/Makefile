SHELL = /bin/sh

include ../../Path.incl
include ../../Makefile.incl

MACROS = Branching \
	Iterators \
	MatrixOp \
	ModHydraulics \
	PDE \
	Threshold \
	Events \
	Linear \
	Misc \
	ModLinear \
	Sinks \
	IntegerOp \
	ModElectrical \
	NonLinear \
	Sources \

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
