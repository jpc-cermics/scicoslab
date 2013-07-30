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

MDL_DIRS=\
 mdl/explicit/simport\
 mdl/explicit/extras\
 mdl/explicit/P/various\
 mdl/explicit/P/blocks/Abs\
 mdl/explicit/P/blocks/BitwiseOperator\
 mdl/explicit/P/blocks/CompareToConstant\
 mdl/explicit/P/blocks/CompareToZero\
 mdl/explicit/P/blocks/Concatenate\
 mdl/explicit/P/blocks/Constant\
 mdl/explicit/P/blocks/DataStore\
 mdl/explicit/P/blocks/DataTypeConversion\
 mdl/explicit/P/blocks/DiscreteTimeIntegrator\
 mdl/explicit/P/blocks/DiscreteTransferFcn\
 mdl/explicit/P/blocks/Divide\
 mdl/explicit/P/blocks/ForIterator\
 mdl/explicit/P/blocks/FunctionBlock\
 mdl/explicit/P/blocks/Gain\
 mdl/explicit/P/blocks/GotoFrom\
 mdl/explicit/P/blocks/Inport\
 mdl/explicit/P/blocks/LogicalOperator\
 mdl/explicit/P/blocks/Lookup\
 mdl/explicit/P/blocks/Math\
 mdl/explicit/P/blocks/Merge\
 mdl/explicit/P/blocks/MinMax\
 mdl/explicit/P/blocks/MultiportSwitch\
 mdl/explicit/P/blocks/Mux\
 mdl/explicit/P/blocks/Outport\
 mdl/explicit/P/blocks/Product\
 mdl/explicit/P/blocks/RelationalOp\
 mdl/explicit/P/blocks/Rounding\
 mdl/explicit/P/blocks/Saturate\
 mdl/explicit/P/blocks/Selector\
 mdl/explicit/P/blocks/Signum\
 mdl/explicit/P/blocks/SubSystem\
 mdl/explicit/P/blocks/Sum\
 mdl/explicit/P/blocks/Switch\
 mdl/explicit/P/blocks/Trigonometry\
 mdl/explicit/P/blocks/UnitDelay\
 mdl/explicit/P/blocks/ZeroOrderHold\
 mdl/explicit/P/features/Enabled\
 mdl/explicit/P/features/functioncall\
 mdl/explicit/P/features/masks\
 mdl/explicit/P/features/optimisation\
 mdl/explicit/P/features/sequencing\
 mdl/explicit/P/features/SubSystems\
 mdl/explicit/P/features/Triggered\
 mdl/explicit/P/various\
 mdl/explicit/P/libs\
 mdl/explicit/NCS/Chapter1\
 mdl/explicit/NCS/Chapter2\
 mdl/explicit/NCS/Chapter3\
 mdl/explicit/NCS/Chapter4\
 mdl/explicit/NCS/Chapter5\
 mdl/explicit/NCS/Chapter6\
 mdl/explicit/NCS/Chapter7\
 mdl/explicit/NCS/Chapter8\
 mdl/explicit/NCS/Chapter9\

MDL_SCI_OBJS=$(MDL_SRC_FILES:.mdl=.sci)
MDL_NSP_OBJS=$(MDL_SRC_FILES:.mdl=.nsp)
MDL_OBJS=\
 $(MDL_SCI_OBJS)\
 $(MDL_NSP_OBJS)\


# Simulink embedded expressions
SIMULINK_MBD_DIRS=simulink_mbd

SIMULINK_MBD_OBJS=$(SIMULINK_MBD_SRC_FILES:.sime=.cose)

# Matlab source files
MTLB_DIRS=\
 mtlb\

MTLB_OBJS=$(MTLB_SRC_FILES:.m=.sci) $(MTLB_SRC_FILES:.m=.nsp)

# Octave source files
OCT_DIRS=\
 oct/00jpc\
 oct/audio\
 oct/elfun\
 oct/general\
 oct/geometry\
 oct/io\
 oct/miscellaneous\
 oct/polynomial\
 oct/sedumi\
 oct/Solver\
 oct/statistics/tests\
 oct/statistics/base\
 oct/statistics/models\
 oct/statistics/distributions\
 oct/time\

OCT_OBJS=$(OCT_SRC_FILES:.oct=.sci) $(OCT_SRC_FILES:.oct=.nsp)

ALL_OBJS=\
 $(MDL_OBJS)\
 $(SIMULINK_MBD_OBJS)\
 $(MTLB_OBJS)\
 $(OCT_OBJS)\

.PHONY: all byt bin
.PHONY: compile compile-matlab compile-nsp compile-sci
.PHONY: compile-simulink_mbd
#.PHONY: mdi_list mdl_explicit_list simulink_mbd_list mtlb_list oct_list

SRC_LISTS=mdi_list mdl_explicit_list simulink_mbd_list mtlb_list oct_list

all byt bin: $(MDL_SCI_OBJS)
	@echo DONE!

# $(ALL_OBJS)

mdi_list:
	echo "MDL_INTERFACE_FILES=\\" > $@ && \
	for file in `ls *.mdi`; do \
	  echo " $${file}\\" >> $@; \
	done

mdl_explicit_list:
	echo "MDL_SRC_FILES=\\" > $@ && \
	for dir in $(MDL_DIRS); do \
	  for file in `ls $$dir/*.mdl`; do \
	    echo " $${file}\\" >> $@; \
	  done; \
	done

simulink_mbd_list:
	echo "SIMULINK_MBD_SRC_FILES=\\" > $@ && \
	for dir in $(SIMULINK_MBD_DIRS); do \
	  for file in `ls $$dir/*.sime`; do \
	    echo " $${file}\\" >> $@; \
	  done; \
	done

mtlb_list:
	echo "MTLB_SRC_FILES=\\" > $@ && \
	for dir in $(MTLB_DIRS); do \
	  for file in `ls $$dir/*.m`; do \
	    echo " $${file}\\" >> $@; \
	  done; \
	done

oct_list:
	echo "OCT_SRC_FILES=\\" > $@ && \
	for dir in $(OCT_DIRS); do \
	  for file in `ls $$dir/*.oct`; do \
	    echo " $${file}\\" >> $@; \
	  done; \
	done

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
	@for dir in $(MDL_DIRS); do \
	  $(RM) $$dir/*.sci $$dir/*.nsp $$dir/*.cosf $$dir/*.mdlo; \
	done && \
	for dir in $(MTLB_DIRS); do \
	  $(RM) $$dir/*.sci $$dir/*.nsp; \
	done && \
	$(RM) $(SIMULINK_MBD_OBJS) && \
	(cd oct && $(MAKE) clean-all) && \
	$(RM) $(SRC_LISTS) && \
	$(MAKE) $(SRC_LISTS) && \
	$(RM) .depend && $(TOUCH) .depend && \
	$(MAKE) depend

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

include mdi_list mdl_explicit_list simulink_mbd_list mtlb_list oct_list .depend
