SHELL = /bin/sh

SUBDIRS = Translational Rotational Planar

all clean distclean release::
	@case '${MFLAGS}' in *[ik]*) set +e;; esac; \
	for i in $(SUBDIRS) ;\
	do \
		(cd $$i && \
		$(MAKE) $(MFLAGS) $@ ); \
		IER=$$? &&\
		case $$IER in\
			0) ;;\
			*) echo "Cannot make $@ in sub directory $$i";\
			  exit $$IER;;\
		esac;\
	done
