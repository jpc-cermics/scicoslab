SHELL = /bin/sh

SUBDIRS = cs5 Coselica cddmex lpsolve Qhull glpk

all clean distclean::
	@for i in $(SUBDIRS) ;\
	do \
		echo "making $@ in contrib/$$i..."; \
		$(MAKE) -C $$i $@ || exit 1; \
	done
