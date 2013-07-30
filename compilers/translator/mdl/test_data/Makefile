#*********************************************************************#
#                                                                     #
#                        SciCos compiler                              #
#                                                                     #
#            Pierre Weis                                              #
#                                                                     #
#                               INRIA Rocquencourt                    #
#                                                                     #
#  Copyright 2010 INRIA                                               #
#  Distributed only by permission.                                    #
#                                                                     #
#*********************************************************************#

# $Id$ #

ROOT_DIR=../../../..
MAIN_DIR=..

include $(ROOT_DIR)/config/Config.mk

SIMPORT=../simport
SIMPORT_FLAGS=-no-warnings

NSP=nsp

MDL_EXPLICIT_STEPS=\
 simport\
 extras\
 P\
 NCS\

# Simulink embedded expressions
SIMULINK_MBD_STEPS=\
 .\

SIMULINK_MBD_OBJS=$(SIMULINK_MBD_SRC_FILES:.sime=.cose)

# Matlab source files
MTLB_STEPS=\
 .\

# Octave source files
OCT_STEPS=\
 00jpc\
 audio\
 elfun\
 general\
 geometry\
 io\
 miscellaneous\
 polynomial\
 sedumi\
 Solver\
 statistics\
 time\

INCLUDES=mdi_list mdl_explicit_list simulink_mbd_list mtlb_list oct_list depend

MDL_SCI_OBJS=$(MDL_SRC_FILES:.mdl=.sci)
MDL_NSP_OBJS=$(MDL_SRC_FILES:.mdl=.nsp)
MDL_OBJS=\
 $(MDL_SCI_OBJS)\
 $(MDL_NSP_OBJS)\



MTLB_OBJS=$(MTLB_SRC_FILES:.m=.sci) $(MTLB_SRC_FILES:.m=.nsp)

OCT_OBJS=$(OCT_SRC_FILES:.oct=.sci) $(OCT_SRC_FILES:.oct=.nsp)

ALL_OBJS=\
 $(MDL_OBJS)\
 $(SIMULINK_MBD_OBJS)\
 $(MTLB_OBJS)\
 $(OCT_OBJS)\

.PHONY: all byt bin
.PHONY: compile compile-matlab compile-nsp compile-sci
.PHONY: compile-simulink_mbd
.PHONY: mdi_list mdl_explicit_list simulink_mbd_list mtlb_list oct_list

all byt bin:

compile: compile-oct compile-mdl compile-matlab compile-simulink_mbd

compile-oct:
	(cd oct && $(MAKE))

compile-mdl:
	@for dir in $(MDL_DIRS); do \
	  for file in `ls $$dir/*.mdl`; do \
	    $(MAKE) $$dir/$$(basename $${file} .mdl).sci \
		    $$dir/$$(basename $${file} .mdl).nsp; \
	  done; \
	done

compile-matlab:
	for dir in $(MTLB_DIRS); do \
	  for file in `ls $$dir/*.m`; do \
	    $(MAKE) \
	      SIMPORT_FLAGS="$(SIMPORT_FLAGS) -target-language scicoslab" \
	      $$dir/$$(basename $${file} .m).sci && \
	    $(MAKE) \
	      SIMPORT_FLAGS="$(SIMPORT_FLAGS) -target-language nsp" \
	      $$dir/$$(basename $${file} .m).nsp; \
	  done; \
	done

compile-simulink_mbd: $(SIMULINK_MBD_OBJS)

cosify:
	@for dir in $(MDL_DIRS); do \
	  for file in `ls $$dir/*.nsp`; do \
	    $(MAKE) $$dir/$$(basename $${file} .nsp).cosf; \
	  done; \
	done

clean::
	$(RM) $(MDL_OBJS)
	$(RM) $(MDL_SRC_FILES:.mdl=.mdlo)
	$(RM) $(MDL_SRC_FILES:.mdl=.cosf)
	$(RM) $(OCT_OBJS)
	$(RM) $(MTLB_OBJS)

clean-all::
	(cd oct && $(MAKE) clean-all) && \
	for i in $(INCLUDES); do \
	  $(RM) .$${i} && $(TOUCH) .$${i} && \
	  $(MAKE) $${i}; \
	done

info:
#	@echo "MDL_DIRS = $(MDL_DIRS)"
#	@echo "MDL_SRC_FILES = $(MDL_SRC_FILES)"
	@echo "MDL_SCI_OBJS = $(MDL_SCI_OBJS)"
#	@echo "MDL_OBJS = $(MDL_OBJS)"
#	@echo "SIMULINK_MBD_DIRS = $(SIMULINK_MBD_DIRS)"
#	@echo "SIMULINK_MBD_SRC_FILES = $(SIMULINK_MBD_SRC_FILES)"
#	@echo "SIMULINK_MBD_OBJS = $(SIMULINK_MBD_OBJS)"
#	@echo "ALL_OBJS = $(ALL_OBJS)"


.SUFFIXES:
.SUFFIXES: .mdl .mdlo .m .sci .nsp .cosf .oct
.SUFFIXES: .sime .cose

.mdlo.mdl:
	$(SIMPORT) $(SIMPORT_FLAGS) $<

.mdl.sci:
	$(SIMPORT) $(SIMPORT_FLAGS) -tl scicoslab $<

.mdl.nsp:
	  $(SIMPORT) $(SIMPORT_FLAGS) -tl nsp $<

.nsp.cosf:
	  $(NSP)\
	    -e "ok=exec('$<',errcatch=%t);if ok then scicos_save_in_file('$@',scsm);end;quit;"

.m.sci:
	  $(SIMPORT) $(SIMPORT_FLAGS) -target-language scicoslab $<

.m.nsp:
	  $(SIMPORT) $(SIMPORT_FLAGS) -target-language nsp $<

.m.oct:
	  $(SIMPORT) $(SIMPORT_FLAGS) -target-language octave $<

.sime.cose:
	  $(SIMPORT) $(SIMPORT_FLAGS) -target-language scicos-expression $<

depend:
	@$(RM) .depend && $(TOUCH) .depend

source_lists: mdi_list mdl_explicit_list simulink_mbd_list mtlb_list oct_list

mdi_list:
	@$(RM) $@ && $(TOUCH) $@ && \
	echo "MDL_INTERFACE_FILES=\\" > $@ && \
	for file in `ls *.mdi`; do \
	  echo " $${file}\\" >> $@; \
	done; \
	echo >> $@

mdl_explicit_list:
	@$(RM) $@ && $(TOUCH) $@ && \
	for step in $(MDL_EXPLICIT_STEPS); do \
	  echo "$${step}_MDL_SRC_FILES=\\" >> $@ && \
	  find mdl/explicit/$${step} -name '*.mdl' -exec echo " {}\\" >> $@ \; ;\
	  echo >> $@; \
	done

simulink_mbd_list:
	@$(RM) $@&& $(TOUCH) $@ && \
	for step in $(SIMULINK_MBD_STEPS); do \
	  echo "$${step}_SIMULINK_MBD_SRC_FILES=\\" >> $@ && \
	  find simulink_mbd/$${step} -name '*.mdl' -exec echo " {}\\" >> $@ \; ;\
	  echo >> $@; \
	done

mtlb_list:
	@$(RM) $@ && $(TOUCH) $@ && \
	for step in $(MTLB_STEPS); do \
	  echo "$${step}_MTLB_SRC_FILES=\\" >> $@ && \
	  find mtlb/$${step} -name '*.mdl' -exec echo " {}\\" >> $@ \; ;\
	  echo >> $@; \
	done

oct_list:
	@$(RM) $@ && $(TOUCH) $@ && \
	for step in $(OCT_STEPS); do \
	  echo "$${step}_OCT_SRC_FILES=\\" >> $@ && \
	  find oct/$${step} -name '*.mdl' -exec echo " {}\\" >> $@ \; ;\
	  echo >> $@; \
	done

include .mdi_list
include .mdl_explicit_list
include .simulink_mbd_list
include .mtlb_list
include .oct_list
include .depend
