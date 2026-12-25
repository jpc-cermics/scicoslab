SHELL = /bin/sh

SUBDIRS = Interfaces Routing Math Sources Continuous Nonlinear

all clean distclean release::
	@for i in $(SUBDIRS) ;\
	do \
		(cd $$i && \
		$(MAKE) $@ ); \
		IER=$$? &&\
		case $$IER in\
			0) ;;\
			*) echo "Cannot make $@ in sub directory $$i";\
			  exit $$IER;;\
		esac;\
	done
