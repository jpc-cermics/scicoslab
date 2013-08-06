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
include .mdi_list
include .mdl_explicit_list
include .simulink_mbd_list
include .mtlb_list
include .oct_list

SIMPORT=../simport
SIMPORT_FLAGS=-no-warnings

NSP=nsp

MDL_EXPLICIT_STEPS=\
 simport\
 extras\
 P\
 NCS\

simport_OBJS=$(simport_MDL_SRC_FILES:.mdl=.sci) $(simport_MDL_SRC_FILES:.mdl=.nsp)
extras_OBJS=$(extras_MDL_SRC_FILES:.mdl=.sci) $(extras_MDL_SRC_FILES:.mdl=.nsp)
P_OBJS=$(P_MDL_SRC_FILES:.mdl=.sci) $(P_MDL_SRC_FILES:.mdl=.nsp)
NCS_OBJS=$(NCS_MDL_SRC_FILES:.mdl=.sci) $(NCS_MDL_SRC_FILES:.mdl=.nsp)

# Simulink embedded expressions
SIMULINK_MBD_STEPS=\
 simport\

SIMULINK_MBD_OBJS=$(simport_SIMULINK_MBD_SRC_FILES:.sime=.cose)

# Matlab source files
MTLB_STEPS=\
 simport\

MTLB_OBJS=$(simport_MTLB_SRC_FILES:.m=.sci) $(simport_MTLB_SRC_FILES:.m=.nsp)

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

00jpc_OCT_OBJS=$(00jpc_OCT_SRC_FILES:.m=.sci) $(00jpc_OCT_SRC_FILES:.m=.nsp)
audio_OCT_OBJS=$(audio_OCT_SRC_FILES:.m=.sci) $(audio_OCT_SRC_FILES:.m=.nsp)
elfun_OCT_OBJS=$(elfun_OCT_SRC_FILES:.m=.sci) $(elfun_OCT_SRC_FILES:.m=.nsp)
general_OCT_OBJS=$(general_OCT_SRC_FILES:.m=.sci) $(general_OCT_SRC_FILES:.m=.nsp)
geometry_OCT_OBJS=$(geometry_OCT_SRC_FILES:.m=.sci) $(geometry_OCT_SRC_FILES:.m=.nsp)
io_OCT_OBJS=$(io_OCT_SRC_FILES:.m=.sci) $(io_OCT_SRC_FILES:.m=.nsp)
miscellaneous_OCT_OBJS=$(miscellaneous_OCT_SRC_FILES:.m=.sci) $(miscellaneous_OCT_SRC_FILES:.m=.nsp)
polynomial_OCT_OBJS=$(polynomial_OCT_SRC_FILES:.m=.sci) $(polynomial_OCT_SRC_FILES:.m=.nsp)
sedumi_OCT_OBJS=$(sedumi_OCT_SRC_FILES:.m=.sci) $(sedumi_OCT_SRC_FILES:.m=.nsp)
Solver_OCT_OBJS=$(Solver_OCT_SRC_FILES:.m=.sci) $(Solver_OCT_SRC_FILES:.m=.nsp)
statistics_OCT_OBJS=$(statistics_OCT_SRC_FILES:.m=.sci) $(statistics_OCT_SRC_FILES:.m=.nsp)
time_OCT_OBJS=$(time_OCT_SRC_FILES:.m=.sci) $(time_OCT_SRC_FILES:.m=.nsp)

INCLUDE_FILES=mdi_list mdl_explicit_list simulink_mbd_list mtlb_list oct_list depend

.PHONY: all byt bin
.PHONY: compile
.PHONY: compile-mdl-explicit compile-simport compile-extras compile-P compile-NCS
.PHONY: compile-matlab compile-simulink_mbd compile-oct
.PHONY: compile-simulink_mbd
.PHONY: mdi_list mdl_explicit_list simulink_mbd_list mtlb_list oct_list

all: byt bin

byt bin: compile

compile: compile-mdl-explicit compile-matlab compile-simulink_mbd compile-oct

compile-mdl-explicit: compile-simport compile-extras compile-P compile-NCS
compile-simport: $(simport_OBJS)
compile-extras: $(extras_OBJS)
compile-P: $(P_OBJS)
compile-NCS: $(NCS_OBJS)

compile-matlab: $(MTLB_OBJS)

compile-simulink_mbd: $(SIMULINK_MBD_OBJS)

compile-oct: $(00jpc_OCT_OBJS) \
 $(audio_OCT_OBJS) \
 $(elfun_OCT_OBJS) \
 $(general_OCT_OBJS) \
 $(geometry_OCT_OBJS) \
 $(io_OCT_OBJS) \
 $(miscellaneous_OCT_OBJS) \
 $(polynomial_OCT_OBJS) \
 $(sedumi_OCT_OBJS) \
 $(Solver_OCT_OBJS) \
 $(statistics_OCT_OBJS) \
 $(time_OCT_OBJS)

cosify:
	@for dir in $(MDL_DIRS); do \
	  for file in `ls $$dir/*.nsp`; do \
	    $(MAKE) $$dir/$$(basename $${file} .nsp).cosf; \
	  done; \
	done

clean:
	$(RM) $(simport_OBJS) $(simport_MDL_SRC_FILES:.mdl=.mdlo)  $(simport_MDL_SRC_FILES:.mdl=.cosf)
	$(RM) $(extras_OBJS) $(extras_MDL_SRC_FILES:.mdl=.mdlo)  $(extras_MDL_SRC_FILES:.mdl=.cosf)
	$(RM) $(P_OBJS) $(P_MDL_SRC_FILES:.mdl=.mdlo)  $(P_MDL_SRC_FILES:.mdl=.cosf)
	$(RM) $(NCS_OBJS) $(NCS_MDL_SRC_FILES:.mdl=.mdlo)  $(NCS_MDL_SRC_FILES:.mdl=.cosf)
	$(RM) $(SIMULINK_MBD_OBJS)
	$(RM) $(MTLB_OBJS)
	$(RM) $(00jpc_OCT_OBJS)
	$(RM) $(audio_OCT_OBJS)
	$(RM) $(elfun_OCT_OBJS)
	$(RM) $(general_OCT_OBJS)
	$(RM) $(geometry_OCT_OBJS)
	$(RM) $(io_OCT_OBJS)
	$(RM) $(miscellaneous_OCT_OBJS)
	$(RM) $(polynomial_OCT_OBJS)
	$(RM) $(sedumi_OCT_OBJS)
	$(RM) $(Solver_OCT_OBJS)
	$(RM) $(statistics_OCT_OBJS)
	$(RM) $(time_OCT_OBJS)

clean-all: clean
	(cd oct && $(MAKE) clean-all) && \
	for i in $(INCLUDE_FILES); do \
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

.mdl.mdlo:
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

source_lists: mdi_list mdl_explicit_list simulink_mbd_list mtlb_list oct_list

mdi_list:
	@$(RM) .$@ && $(TOUCH) .$@ && \
	echo "MDL_INTERFACE_FILES=\\" > .$@ && \
	for file in `ls *.mdi`; do \
	  echo " $${file}\\" >> .$@; \
	done; \
	echo >> .$@

mdl_explicit_list:
	@$(RM) .$@ && $(TOUCH) .$@ && \
	for step in $(MDL_EXPLICIT_STEPS); do \
	  echo "$${step}_MDL_SRC_FILES=\\" >> .$@ && \
	  find mdl/explicit/$${step} -name '*.mdl' -exec echo " {}\\" >> .$@ \; ;\
	  echo >> .$@; \
	done

simulink_mbd_list:
	@$(RM) .$@&& $(TOUCH) .$@ && \
	for step in $(SIMULINK_MBD_STEPS); do \
	  echo "$${step}_SIMULINK_MBD_SRC_FILES=\\" >> .$@ && \
	  find simulink_mbd/$${step} -name '*.sime' -exec echo " {}\\" >> .$@ \; ;\
	  echo >> .$@; \
	done

mtlb_list:
	@$(RM) .$@ && $(TOUCH) .$@ && \
	for step in $(MTLB_STEPS); do \
	  echo "$${step}_MTLB_SRC_FILES=\\" >> .$@ && \
	  find mtlb/$${step} -name '*.m' -exec echo " {}\\" >> .$@ \; ;\
	  echo >> .$@; \
	done

oct_list:
	@$(RM) .$@ && $(TOUCH) .$@ && \
	for step in $(OCT_STEPS); do \
	  echo "$${step}_OCT_SRC_FILES=\\" >> .$@ && \
	  find oct/$${step} -name '*.m' -exec echo " {}\\" >> .$@ \; ;\
	  echo >> .$@; \
	done

depend:
	@$(RM) .depend && $(TOUCH) .depend

include .depend
