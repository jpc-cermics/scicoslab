SHELL=/bin/sh
SCIDIR=..
.SUFFIXES: .dia .tst .vl

include $(SCIDIR)/Makefile.incl

all:: info

info:
	@echo "Type \"make tests\" in tests directory"
	@echo "  to test the  distribution"
	@echo " SEE THE README FILE (IMPORTANT) "

tests: 
	$(SCIDIR)/bin/scilab -nwni -nb -f maketests.sce

clean ::
	@echo "Cleaning in tests"
	@$(RM) *.dia tmp.* get_examples.log *.graph so_locations 
	@$(RM) foo* test.wav one_man.tst test_macro_exec asave results *.bin
	@$(RM) -r .libs libintertest.o libintertest.s* libintertest.la 
	@$(RM) -r *.so *.la libintertest.lo addinter.o addinter.lo
	@$(RM) -f externals.o

distclean:: clean 

FFLAGS = $(FC_OPTIONS) $(FC_PICFLAGS)

OBJSF = externals.o

linktest : $(OBJSF)

externals.o: externals.f
	$(FC) $(FFLAGS) -c externals.f  -o externals.o

.tst.dia:
	@echo "running test $<  "
	$(SCIDIR)/bin/scilab -nwni -nb -e "scitest('$<',%f,%t);quit"


.tst.vl :
	@echo -n "valgrind $*: "
	@setenv G_DEBUG gc-friendly; setenv G_SLICE always-malloc;valgrind \
		--suppressions=valgrind.supp --leak-check=full \
		../bin/scilex -nw -e "exec('$*.tst');quit" >& $*.vl
	@echo  " $*.vl"
