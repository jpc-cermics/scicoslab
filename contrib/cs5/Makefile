SHELL=/bin/sh

SCIDIR=../../

include $(SCIDIR)/Makefile.incl

all	:: builder.sce 
	@cd macros && $(MAKE) -s --no-print-directory all
	@cd metanet && $(MAKE) -s --no-print-directory all
	@echo "running builder (be patient)"
	@$(SCIDIR)/bin/scilab -nw -e "exec('builder.sce');quit"> /dev/null
	@echo "At prompt, enter:";
	@echo "-->exec loader.sce";
	@echo "----------------------------------------------------";
	@$(RM) -r -f src/.libs

clean	::
	cd src; make $(MFLAGS) clean 
	cd macros ; make $(MFLAGS) clean 
	cd metanet ; make $(MFLAGS) clean 

distclean:: clean 
	cd src; make  $(MFLAGS) distclean 
	cd macros ; make  $(MFLAGS) distclean 
	cd metanet ; make  $(MFLAGS) distclean 




