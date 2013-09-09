#*********************************************************************#
#                                                                     #
#                        SciCos compiler                              #
#                                                                     #
#            Pierre Weis                                              #
#                                                                     #
#                               INRIA Rocquencourt                    #
#                                                                     #
#  Copyright 2010-2013 INRIA                                          #
#  Distributed only by permission.                                    #
#                                                                     #
#*********************************************************************#

# $Id$ #

ROOT_DIR=../../../..
MAIN_DIR=..

include $(ROOT_DIR)/config/Config.mk
include .mdli_list
include .mdl_explicit_list
include .simulink_mbd_list
include .mtlb_list

SIMPORT=$(MAIN_DIR)/simport
SIMPORT_FLAGS=

NSP=nsp

SCHEMA=mdl/explicit/simport/aaa.mdl


# MDL object files
MDL_EXPLICIT_STEPS=\
 simport\
 extras\
 P\
 NCS\

simport_OBJS=\
 $(simport_MDL_SRC_FILES:.mdl=.sci)\
 $(simport_MDL_SRC_FILES:.mdl=.nsp)

extras_OBJS=\
 $(extras_MDL_SRC_FILES:.mdl=.sci)\
 $(extras_MDL_SRC_FILES:.mdl=.nsp)

P_OBJS=\
 $(P_MDL_SRC_FILES:.mdl=.sci)\
 $(P_MDL_SRC_FILES:.mdl=.nsp)

NCS_OBJS=\
 $(NCS_MDL_SRC_FILES:.mdl=.sci)\
 $(NCS_MDL_SRC_FILES:.mdl=.nsp)

# Simulink embedded expressions
SIMULINK_MBD_STEPS=\
 simport\

SIMULINK_MBD_OBJS=\
 $(simport_SIMULINK_MBD_SRC_FILES:.sime=.cose)

# Matlab object files
MTLB_STEPS=\
 simport\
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

simport_MTLB_OBJS=\
 $(simport_MTLB_SRC_FILES:.mtlb=.sci)\
 $(simport_MTLB_SRC_FILES:.mtlb=.nsp)\
 $(simport_MTLB_SRC_FILES:.mtlb=.m)

00jpc_MTLB_OBJS=\
 $(00jpc_MTLB_SRC_FILES:.mtlb=.sci)\
 $(00jpc_MTLB_SRC_FILES:.mtlb=.nsp)\
 $(00jpc_MTLB_SRC_FILES:.mtlb=.m)

audio_MTLB_OBJS=\
 $(audio_MTLB_SRC_FILES:.mtlb=.sci)\
 $(audio_MTLB_SRC_FILES:.mtlb=.nsp)\
 $(audio_MTLB_SRC_FILES:.mtlb=.m)

elfun_MTLB_OBJS=\
 $(elfun_MTLB_SRC_FILES:.mtlb=.sci)\
 $(elfun_MTLB_SRC_FILES:.mtlb=.nsp)\
 $(elfun_MTLB_SRC_FILES:.mtlb=.m)

general_MTLB_OBJS=\
 $(general_MTLB_SRC_FILES:.mtlb=.sci)\
 $(general_MTLB_SRC_FILES:.mtlb=.nsp)\
 $(general_MTLB_SRC_FILES:.mtlb=.m)

geometry_MTLB_OBJS=\
 $(geometry_MTLB_SRC_FILES:.mtlb=.sci)\
  $(geometry_MTLB_SRC_FILES:.mtlb=.nsp)\
 $(geometry_MTLB_SRC_FILES:.mtlb=.m)

io_MTLB_OBJS=\
 $(io_MTLB_SRC_FILES:.mtlb=.sci)\
 $(io_MTLB_SRC_FILES:.mtlb=.nsp)\
 $(io_MTLB_SRC_FILES:.mtlb=.m)

miscellaneous_MTLB_OBJS=\
 $(miscellaneous_MTLB_SRC_FILES:.mtlb=.sci)\
 $(miscellaneous_MTLB_SRC_FILES:.mtlb=.nsp)\
 $(miscellaneous_MTLB_SRC_FILES:.mtlb=.m)

polynomial_MTLB_OBJS=\
 $(polynomial_MTLB_SRC_FILES:.mtlb=.sci)\
 $(polynomial_MTLB_SRC_FILES:.mtlb=.nsp)\
 $(polynomial_MTLB_SRC_FILES:.mtlb=.m)

sedumi_MTLB_OBJS=\
 $(sedumi_MTLB_SRC_FILES:.mtlb=.sci)\
 $(sedumi_MTLB_SRC_FILES:.mtlb=.nsp)\
 $(sedumi_MTLB_SRC_FILES:.mtlb=.m)

Solver_MTLB_OBJS=\
 $(Solver_MTLB_SRC_FILES:.mtlb=.sci)\
 $(Solver_MTLB_SRC_FILES:.mtlb=.nsp)\
 $(Solver_MTLB_SRC_FILES:.mtlb=.m)

statistics_MTLB_OBJS=\
 $(statistics_MTLB_SRC_FILES:.mtlb=.sci)\
 $(statistics_MTLB_SRC_FILES:.mtlb=.nsp)\
 $(statistics_MTLB_SRC_FILES:.mtlb=.m)

time_MTLB_OBJS=\
 $(time_MTLB_SRC_FILES:.mtlb=.sci)\
 $(time_MTLB_SRC_FILES:.mtlb=.nsp)\
 $(time_MTLB_SRC_FILES:.mtlb=.m)

INCLUDE_FILES=mdli_list mdl_explicit_list simulink_mbd_list mtlb_list depend

.PHONY: all byt bin
.PHONY: compile
.PHONY: compile-mdl-explicit compile-simport
.PHONY: compile-extras compile-P compile-NCS
.PHONY: compile-simulink_mbd compile-mtlb
.PHONY: compile-simulink_mbd
.PHONY: mdli_list mdl_explicit_list simulink_mbd_list mtlb_list

all: byt bin

byt bin: compile

compile: compile-mdl-explicit compile-simulink_mbd compile-mtlb

compile-mdl-explicit: compile-simport compile-extras compile-P compile-NCS
compile-simport: $(simport_OBJS)
compile-extras: $(extras_OBJS)
compile-P: $(P_OBJS)
compile-NCS: $(NCS_OBJS)

compile-simulink_mbd: $(SIMULINK_MBD_OBJS)

compile-mtlb:\
 $(00jpc_MTLB_OBJS) \
 $(audio_MTLB_OBJS) \
 $(elfun_MTLB_OBJS) \
 $(general_MTLB_OBJS) \
 $(geometry_MTLB_OBJS) \
 $(io_MTLB_OBJS) \
 $(miscellaneous_MTLB_OBJS) \
 $(polynomial_MTLB_OBJS) \
 $(sedumi_MTLB_OBJS) \
 $(Solver_MTLB_OBJS) \
 $(statistics_MTLB_OBJS) \
 $(time_MTLB_OBJS)

cosify:
	@for dir in $(MDL_DIRS); do\
	  for file in `ls $$dir/*.nsp`; do\
	    $(MAKE) $$dir/$$(basename $${file} .nsp).cosf;\
	  done;\
	done

show: $(SCHEMA:.mdl=.nsp)
	$(NSP) -e\
	  "ok=exec('$<',errcatch=%t);\
	   if ok then scicos(scsm); quit; end"

clean:
	$(RM) $(simport_OBJS) $(simport_MDL_SRC_FILES:.mdl=.mdlo)\
	  $(simport_MDL_SRC_FILES:.mdl=.cosf)
	$(RM) $(extras_OBJS) $(extras_MDL_SRC_FILES:.mdl=.mdlo)\
	  $(extras_MDL_SRC_FILES:.mdl=.cosf)
	$(RM) $(P_OBJS) $(P_MDL_SRC_FILES:.mdl=.mdlo)\
	  $(P_MDL_SRC_FILES:.mdl=.cosf)
	$(RM) $(NCS_OBJS) $(NCS_MDL_SRC_FILES:.mdl=.mdlo)\
	   $(NCS_MDL_SRC_FILES:.mdl=.cosf)
	$(RM) $(SIMULINK_MBD_OBJS)
	$(RM) $(00jpc_MTLB_OBJS) $(audio_MTLB_OBJS) $(elfun_MTLB_OBJS)
	$(RM) $(general_MTLB_OBJS) $(geometry_MTLB_OBJS) $(io_MTLB_OBJS)
	$(RM) $(miscellaneous_MTLB_OBJS) $(polynomial_MTLB_OBJS)
	$(RM) $(sedumi_MTLB_OBJS) $(Solver_MTLB_OBJS)
	$(RM) $(statistics_MTLB_OBJS) $(time_MTLB_OBJS)

clean-all: clean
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
.SUFFIXES: .mdl .mdlo .mdli .mdlio .mtlb .m .oct .sci .nsp .hml
.SUFFIXES: .sime .cose .cosf .cos

.mdl.mdlo:
	$(SIMPORT) $(SIMPORT_FLAGS) $<

.mdli.mdlio:
	$(SIMPORT) $(SIMPORT_FLAGS) $<

.mdl.sci:
	$(SIMPORT) $(SIMPORT_FLAGS) -tl scicoslab $<

.mdl.nsp:
	$(SIMPORT) $(SIMPORT_FLAGS) -tl nsp $<

.nsp.cosf:
	$(NSP) -e\
	  "ok=exec('$<',errcatch=%t);\
	   if ok then scicos_save_in_file('$@',scsm);end;quit;"

.nsp.cos:
	$(NSP) -e\
	  "ok=exec('$<',errcatch=%t);\
	   if ok then scicos_save_in_file('$@',scsm);end;quit;"

.mtlb.sci:
	$(SIMPORT) $(SIMPORT_FLAGS) -target-language scicoslab $<

.mtlb.nsp:
	$(SIMPORT) $(SIMPORT_FLAGS) -target-language nsp $<

.mtlb.oct:
	$(SIMPORT) $(SIMPORT_FLAGS) -target-language octave $<

.mtlb.m:
	$(SIMPORT) $(SIMPORT_FLAGS) -target-language matlab $<

.mtlb.hml:
	$(SIMPORT) $(SIMPORT_FLAGS) -target-language hypermath $<

.sime.cose:
	$(SIMPORT) $(SIMPORT_FLAGS) -target-language e-scicos $<

source_lists: mdli_list mdl_explicit_list simulink_mbd_list mtlb_list

mdli_list:
	@$(RM) .$@ && $(TOUCH) .$@ && \
	echo "MDL_INTERFACE_FILES=\\" > .$@ && \
	for file in `ls *.mdli`; do \
	  echo " $${file}\\" >> .$@; \
	done; \
	echo >> .$@

mdl_explicit_list:
	@$(RM) .$@ && $(TOUCH) .$@ && \
	for step in $(MDL_EXPLICIT_STEPS); do \
	  echo "$${step}_MDL_SRC_FILES=\\" >> .$@ && \
	  find mdl/explicit/$${step} -name '*.mdl'\
	    -exec echo " {}\\" >> .$@ \; ;\
	  echo >> .$@; \
	done

simulink_mbd_list:
	@$(RM) .$@&& $(TOUCH) .$@ && \
	for step in $(SIMULINK_MBD_STEPS); do \
	  echo "$${step}_SIMULINK_MBD_SRC_FILES=\\" >> .$@ && \
	  find simulink_mbd/$${step} -name '*.sime'\
	    -exec echo " {}\\" >> .$@ \; ;\
	  echo >> .$@; \
	done

mtlb_list:
	@$(RM) .$@ && $(TOUCH) .$@ && \
	for step in $(MTLB_STEPS); do \
	  echo "$${step}_MTLB_SRC_FILES=\\" >> .$@ && \
	  find mtlb/$${step} -name '*.mtlb' -exec echo " {}\\" >> .$@ \; ;\
	  echo >> .$@; \
	done

depend:
	@$(RM) .depend && $(TOUCH) .depend

include .depend
