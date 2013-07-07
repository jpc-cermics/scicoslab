SHELL=/bin/sh

# test matlab parser with octave examples !
#
PROG=../../simport
PROG_PARAMS=-tl octave 
ALL=$(patsubst %.m,%.res,$(wildcard */*.m) $(wildcard */*/*.m))

all	: $(ALL)

# special target 

%.res : %.m
	@echo $(PROG) $(PROG_PARAMS) $< 
	@$(PROG) $(PROG_PARAMS) $< 
	@diff -riwB $< $*.oct > $<.diff; $$status
	@cp $*.oct /tmp/poo.m 
	@$(PROG) $(PROG_PARAMS) /tmp/poo.m
	@diff -riwB /tmp/poo.m /tmp/poo.oct > $<.diff1; $$status
	@$(RM) -f /tmp/poo.m /tmp/poo.oct

clean	:
	@find . -name '*.diff' -exec rm -f  {} \;
	@find . -name '*.diff1' -exec rm -f  {} \;

clean-all: clean 
	@find . -name '*.oct' -exec rm -f  {} \;

distclean: clean-all 

check	:
	find . -name '*.diff1' -exec wc -l {} \; | grep -v "0" ;\
	$$status 

