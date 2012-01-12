#*********************************************************************#
#                                                                     #
#                        SciCos compiler                              #
#                                                                     #
#            Pierre Weis                                              #
#                                                                     #
#                               INRIA Rocquencourt                    #
#                                                                     #
#  Copyright 2011 INRIA                                               #
#  Distributed only by permission.                                    #
#                                                                     #
#*********************************************************************#

# $Id$ #

GENR_BLOCK_BYT_OBJS=\
 genr_utilities.cmo\
 genr_not_yet_translated.cmo\
 genr_aliases.cmo\
 genr_abs.cmo\
 genr_compare_to_constant.cmo genr_compare_to_zero.cmo\
 genr_data_type_conversion.cmo\
 genr_digital_clock.cmo\
 genr_discrete_pulse_generator.cmo\
 genr_fcn.cmo\
 genr_from_workspace.cmo\
 genr_integrator.cmo\
 genr_lookup.cmo\
 genr_lookup2d.cmo\
 genr_merge.cmo\
 genr_relational_operator.cmo\
 genr_saturate.cmo\
 genr_scope.cmo\
 genr_signum.cmo\
 genr_unit_delay.cmo\
 genr_switch.cmo\
 genr_to_workspace.cmo\
 genr_zero_order_hold.cmo\

GENR_BLOCK_CAML_FILES=\
 genr_abs.mli\
 $(GENR_BLOCK_BYT_OBJS:.cmo=.ml)\

# Files that have been removed from objs
# genr_abs.ml\
## genr_clock.ml\
## genr_constant.ml\
# genr_compare_to_constant.ml genr_compare_to_zero.ml\
# genr_data_type_conversion.ml\
## genr_demux.ml\
## genr_derivative.ml\
# genr_digital_clock.ml\
# genr_discrete_pulse_generator.ml\
## genr_d_flip_flop.ml\
## genr_d_latch.ml\
## genr_gain.ml\
## genr_ground.ml\
## genr_in_port.ml\
## genr_jk_flip_flop.ml\
## genr_out_port.ml\
# genr_scope.ml\
## genr_split.ml\
## genr_sr_flip_flop.ml\
# genr_switch.ml\
