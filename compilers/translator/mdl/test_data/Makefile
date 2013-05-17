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

all bin byt: mdi_list mdl_list

mdl_list: mdl_explicit_list mdl_implicit_list
	$(CPC) mdl_explicit_list mdl_list

mdl_explicit_list:
	ls explicit/*.mdl > $@
	ls explicitextras/*.mdl >> $@

mdl_implicit_list:
	ls implicit/*.mdl > $@

mdi_list:
	ls *.mdi > $@

compile:
	for file in `ls explicit/*.mdl`; do \
	  echo "--> Processing $$file" && \
	  $(SIMPORT) $$file && \
	  echo "<-- $$file done"; \
	done
	for file in `ls explicitextras/*.mdl`; do \
	  echo "--> Processing $$file" && \
	  $(SIMPORT) $$file && \
	  echo "<-- $$file done"; \
	done

clean::
	$(RM) mdl_list mdi_list
	$(RM) mdl_implicit_list mdl_explicit_list

clean-all::
	$(RM) explicit/*.sci
