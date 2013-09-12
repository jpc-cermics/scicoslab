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

# $Id: Makefile 5878 2013-09-09 18:24:14Z weis $ #

# This Makefile should be included at the end of the Makefile that handles a
# set of Simulink files (to translate them to nsp or scicoslab).
# Simpy write at the end of your Makefile:
# include path_to_Simport.mk/Simport.mk

.SUFFIXES: .mdl .mdlo .mdli .mdlio .mtlb .m .oct .sci .nsp .hml
.SUFFIXES: .sime .cose

.mdl.mdlo:
	$(SIMPORT) $(SIMPORT_FLAGS) $<

.mdli.mdlio:
	$(SIMPORT) $(SIMPORT_FLAGS) $<

.mdl.sci:
	$(SIMPORT) $(SIMPORT_FLAGS) -tl scicoslab $<

.mdl.nsp:
	$(SIMPORT) $(SIMPORT_FLAGS) -tl nsp $<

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
