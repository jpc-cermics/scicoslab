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

MDL_SUBDIRS=\
 explicit\
 explicit_extras\
 explicit_P/various\
 explicit_P/blocks/Abs\
 explicit_P/blocks/BitwiseOperator\
 explicit_P/blocks/CompareToConstant\
 explicit_P/blocks/CompareToZero\
 explicit_P/blocks/Concatenate\
 explicit_P/blocks/Constant\
 explicit_P/blocks/DataStore\
 explicit_P/blocks/DataTypeConversion\
 explicit_P/blocks/DiscreteTimeIntegrator\
 explicit_P/blocks/DiscreteTransferFcn\
 explicit_P/blocks/Divide\
 explicit_P/blocks/ForIterator\
 explicit_P/blocks/FunctionBlock\
 explicit_P/blocks/Gain\
 explicit_P/blocks/GotoFrom\
 explicit_P/blocks/Inport\
 explicit_P/blocks/LogicalOperator\
 explicit_P/blocks/Lookup\
 explicit_P/blocks/Math\
 explicit_P/blocks/Merge\
 explicit_P/blocks/MinMax\
 explicit_P/blocks/MultiportSwitch\
 explicit_P/blocks/Mux\
 explicit_P/blocks/Outport\
 explicit_P/blocks/Product\
 explicit_P/blocks/RelationalOp\
 explicit_P/blocks/Rounding\
 explicit_P/blocks/Saturate\
 explicit_P/blocks/Selector\
 explicit_P/blocks/Signum\
 explicit_P/blocks/SubSystem\
 explicit_P/blocks/Sum\
 explicit_P/blocks/Switch\
 explicit_P/blocks/Trigonometry\
 explicit_P/blocks/UnitDelay\
 explicit_P/blocks/ZeroOrderHold\
 explicit_P/features/Enabled\
 explicit_P/features/functioncall\
 explicit_P/features/masks\
 explicit_P/features/optimisation\
 explicit_P/features/sequencing\
 explicit_P/features/SubSystems\
 explicit_P/features/Triggered\
 explicit_P/various\
 NCS/Chapter1\
 NCS/Chapter2\
 NCS/Chapter3\
 NCS/Chapter4\
 NCS/Chapter5\
 NCS/Chapter6\
 NCS/Chapter7\
 NCS/Chapter8\
 NCS/Chapter9\

MTLB_SUBDIRS=\
 mtlb\

SIMULINK_MBD_DIR=simulink_mbd
SIMULINK_MBD_SRCS=`$(ls $(SIMULINK_MBD_DIR)/*.sime)`
SIMULINK_MBD_OBJS=$(SIMULINK_MBD_SRCS:.sime=.cose)

.PHONY: mdl_list mdl_explicit_list mdl_implicit_list mdi_list
.PHONY: compile compile-matlab compile-nsp compile-sci
.PHONY: compile-simulink_mbd

all bin byt: mdi_list mdl_list

mdl_list: mdl_explicit_list mdl_implicit_list
	$(CPC) mdl_explicit_list mdl_list

mdl_explicit_list:
	$(RM) $@ && $(TOUCH) $@; \
	for dir in $(MDL_SUBDIRS); do \
	echo $$dir; \
	  for file in `ls $$dir/*.mdl`; do \
	    echo $$file >> $@; \
	  done; \
	done

mdl_implicit_list:
	ls implicit/*.mdl > $@

mdi_list:
	ls *.mdi > $@

compile: compile-oct compile-mdl compile-matlab compile-simulink_mbd

compile-oct:
	(cd oct && $(MAKE))

compile-mdl:
	@for dir in $(MDL_SUBDIRS); do \
	  for file in `ls $$dir/*.mdl`; do \
	    $(MAKE) $$dir/$$(basename $${file} .mdl).sci \
	            $$dir/$$(basename $${file} .mdl).nsp; \
	  done; \
	done

compile-matlab:
	for dir in $(MTLB_SUBDIRS); do \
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
	@for dir in $(MDL_SUBDIRS); do \
	  for file in `ls $$dir/*.nsp`; do \
	    $(MAKE) $$dir/$$(basename $${file} .nsp).cosf; \
	  done; \
	done

clean::
	$(RM) mdl_list mdi_list && \
	$(RM) mdl_implicit_list mdl_explicit_list && \
	(cd oct; $(MAKE) clean)

clean-all::
	@for dir in $(MDL_SUBDIRS); do \
	  $(RM) $$dir/*.sci $$dir/*.nsp $$dir/*.cosf $$dir/*.mdlo; \
	done && \
	for dir in $(MTLB_SUBDIRS); do \
	  $(RM) $$dir/*.sci $$dir/*.nsp; \
	done && \
	$(RM) $(SIMULINK_MBD_OBJS) && \
	(cd oct && $(MAKE) clean-all) && \
	$(RM) .depend && $(TOUCH) .depend && \
	$(MAKE) depend

info:
	@echo "SIMULINK_MBD_DIR = $(SIMULINK_MBD_DIR)"
	@echo "SIMULINK_MBD_SRCS = $(SIMULINK_MBD_SRCS)"
	@echo "SIMULINK_MBD_OBJS = $(SIMULINK_MBD_OBJS)"

.SUFFIXES:
.SUFFIXES: .mdl .mdlo .m .sci .nsp .cosf .oct
.SUFFIXES: .sime .cose

.mdl.sci:
	@echo "--> Processing $< with SIMPORT_FLAGS=$(SIMPORT_FLAGS)"  && \
	  $(SIMPORT) $(SIMPORT_FLAGS) -tl scicoslab $< && \
	echo "<-- $@ done"

.mdl.nsp:
	@echo "--> Processing $< with SIMPORT_FLAGS=$(SIMPORT_FLAGS)"  && \
	  $(SIMPORT) $(SIMPORT_FLAGS) -tl nsp $< && \
	echo "<-- $@ done"

.nsp.cosf:
	@echo "--> Processing $< "  && \
	  $(NSP)\
	    -e "ok=exec('$<',errcatch=%t);if ok then scicos_save_in_file('$@',scsm);end;quit;" && \
	echo "<-- $@ done"

.m.sci:
	@-echo "--> Processing $< with SIMPORT_FLAGS=$(SIMPORT_FLAGS)"  && \
	  $(SIMPORT) $(SIMPORT_FLAGS) -target-language scicoslab $< && \
	echo "<-- $@ done"

.m.nsp:
	@-echo "--> Processing $< with SIMPORT_FLAGS=$(SIMPORT_FLAGS)"  && \
	  $(SIMPORT) $(SIMPORT_FLAGS) -target-language nsp $< && \
	echo "<-- $@ done"

.m.oct:
	@-echo "--> Processing $< with SIMPORT_FLAGS=$(SIMPORT_FLAGS)"  && \
	  $(SIMPORT) $(SIMPORT_FLAGS) -target-language octave $< && \
	echo "<-- $@ done"

.sime.cose:
	@echo "--> Processing $< with SIMPORT_FLAGS=$(SIMPORT_FLAGS)"  && \
	  $(SIMPORT) $(SIMPORT_FLAGS) -target-language scicos-expression $< && \
	echo "<-- $@ done"

depend:
	@$(RM) .depend && $(TOUCH) .depend && \
	for dir in $(MDL_SUBDIRS); do \
	  for file in `ls $$dir/*.mdl`; do \
	    echo $$dir/$$(basename $${file} .mdl).sci: $${file} >> .depend; \
	  done; \
	done && \
	for dir in $(MTLB_SUBDIRS); do \
	  for file in `ls $$dir/*.m`; do \
	    echo $$dir/$$(basename $${file} .m).sci: $${file} >> .depend && \
	    echo $$dir/$$(basename $${file} .m).nsp: $${file} >> .depend; \
	  done; \
	done && \
	for file in `ls $(SIMULINK_MBD_DIR)/*.sime`; do \
	  echo $(SIMULINK_MBD_DIR)/$$(basename $${file} .sime).cose: $${file} >> .depend; \
	done

include .depend
