#######################################################################
#                                                                     #
#                           Simport                                   #
#                                                                     #
#          Pierre Weis, INRIA Rocquencourt                            #
#                                                                     #
#  Copyright 2010-2013,                                               #
#  Institut National de Recherche en Informatique et en Automatique.  #
#  All rights reserved.                                               #
#                                                                     #
#  This file is distributed under the terms of the BSD License.       #
#                                                                     #
#######################################################################

# $Id$

# The list of all the Caml compiled objects to make in this project.
# Each source directory has its specific make variable associated
# with the relevant list of object files.
#
# This file is shared and supposed to be included by
# each make file that needs to link and build a Caml executable.
# See below for a template of make file.

CONFIG_DIR=$(MAIN_DIR)/config
DERIVE_DIR=$(MAIN_DIR)/derive
BASICS_DIR=$(MAIN_DIR)/basics
CONFIGURATION_DIR=$(MAIN_DIR)/configuration

MDL_DIR=$(MAIN_DIR)
MDL_PARSING_DIR=$(MDL_DIR)/parsing

XML_DIR=$(MAIN_DIR)/xml
XML_PARSING_DIR=$(XML_DIR)/parsing

DAST_DIR=$(MAIN_DIR)/dast
INHERITANCE_DIR=$(MAIN_DIR)/inheritance
SPLIT_DIR=$(MAIN_DIR)/split
EMBEDDED_DIR=$(MAIN_DIR)/embedded

MATLAB_DIR=$(MAIN_DIR)/matlab
MATLAB_PARSING_DIR=$(MATLAB_DIR)/parsing
MATLAB_TRANSLATING_DIR=$(MATLAB_DIR)/translating

TRANSLATION_DIR=$(MAIN_DIR)/translation
GENR_BLOCK_DIR=$(MAIN_DIR)/genr_block
COMPILER_DIR=$(MAIN_DIR)/compiler
DRIVER_DIR=$(MAIN_DIR)/driver

MDL_SUB_DIRS=\
 -I $(DERIVE_DIR)\
 -I $(BASICS_DIR)\
 -I $(CONFIGURATION_DIR)\
 -I $(MATLAB_PARSING_DIR)\
 -I $(MATLAB_TRANSLATING_DIR)\
 -I $(MDL_PARSING_DIR)\
 -I $(XML_PARSING_DIR)\
 -I $(DAST_DIR)\
 -I $(INHERITANCE_DIR)\
 -I $(SPLIT_DIR)\
 -I $(EMBEDDED_DIR)\
 -I $(TRANSLATION_DIR)\
 -I $(GENR_BLOCK_DIR)\
 -I $(COMPILER_DIR)\
 -I $(DRIVER_DIR)\

MDL_CAML_INCLUDES=\
 -I $(DERIVE_DIR) \
 -I $(BASICS_DIR)\
 -I $(CONFIGURATION_DIR)\
 -I $(MATLAB_PARSING_DIR)\
 -I $(MATLAB_TRANSLATING_DIR)\
 -I $(MDL_PARSING_DIR)\
 -I $(XML_PARSING_DIR)\
 -I $(DAST_DIR)\
 -I $(INHERITANCE_DIR)\
 -I $(SPLIT_DIR)\
 -I $(EMBEDDED_DIR)\
 -I $(TRANSLATION_DIR)\
 -I $(GENR_BLOCK_DIR)\
 -I $(COMPILER_DIR)\
 -I $(DRIVER_DIR)\

# Directory derive

DERIVE_BYT_OBJS=\
 $(DERIVE_DIR)/lib_print.cmo\
 $(DERIVE_DIR)/format_print.cmo\

DERIVE_CAML_FILES=\
 $(DERIVE_DIR)/format_printer.mli\
 $(DERIVE_DIR)/lib_print.mli\
 $(DERIVE_BYT_OBJS:.cmo=.ml)\

DERIVE_CAML_GENERATED_FILES=\

# Directory basics

BASICS_BYT_OBJS=\
 $(BASICS_DIR)/ident_print.cmo\
 $(BASICS_DIR)/name_print.cmo\
 $(BASICS_DIR)/path.cmo\
 $(BASICS_DIR)/path_print.cmo\
 $(BASICS_DIR)/hash_table.cmo\
 $(BASICS_DIR)/hash_table_print.cmo\
 $(BASICS_DIR)/ulist1.cmo\
 $(BASICS_DIR)/ulist1_print.cmo\
 $(BASICS_DIR)/umarshal.cmo\
 $(BASICS_DIR)/binding_print.cmo\
 $(BASICS_DIR)/mdl_basics_print.cmo\

BASICS_CAML_FILES=\
 $(BASICS_DIR)/ident.mli\
 $(BASICS_DIR)/name.mli\
 $(BASICS_DIR)/path.mli\
 $(BASICS_DIR)/hash_table.mli\
 $(BASICS_DIR)/ulist1.mli\
 $(BASICS_DIR)/binding.mli\
 $(BASICS_DIR)/mdl_basics.mli\
 $(BASICS_BYT_OBJS:.cmo=.ml)\

BASICS_CAML_GENERATED_FILES=\
 $(BASICS_DIR)/ulist1_print.ml\
 $(BASICS_DIR)/path_print.ml\
 $(BASICS_DIR)/ident_print.ml\
 $(BASICS_DIR)/name_print.ml\
 $(BASICS_DIR)/binding_print.ml\
 $(BASICS_DIR)/mdl_basics_print.ml\

$(BASICS_DIR)/ulist1_print.ml: $(BASICS_DIR)/ulist1.mli
	$(CAML_GEN) $(BASICS_DIR)/ulist1.mli

$(BASICS_DIR)/path_print.ml: $(BASICS_DIR)/path.mli
	$(CAML_GEN) $(BASICS_DIR)/path.mli

$(BASICS_DIR)/ident_print.ml: $(BASICS_DIR)/ident.mli
	$(CAML_GEN) $(BASICS_DIR)/ident.mli

$(BASICS_DIR)/name_print.ml: $(BASICS_DIR)/name.mli
	$(CAML_GEN) $(BASICS_DIR)/name.mli

$(BASICS_DIR)/binding_print.ml: $(BASICS_DIR)/binding.mli
	$(CAML_GEN) $(BASICS_DIR)/binding.mli

$(BASICS_DIR)/mdl_basics_print.ml: $(BASICS_DIR)/mdl_basics.mli
	$(CAML_GEN) $(BASICS_DIR)/mdl_basics.mli

# Directory configuration

CONFIGURATION_BYT_OBJS=\
 $(CONFIGURATION_DIR)/configuration.cmo\
 $(CONFIGURATION_DIR)/mdl_configuration_print.cmo\
 $(CONFIGURATION_DIR)/say.cmo\
 $(CONFIGURATION_DIR)/arguments.cmo\

CONFIGURATION_CAML_FILES=\
 $(CONFIGURATION_DIR)/configuration.mli\
 $(CONFIGURATION_DIR)/mdl_configuration.mli\
 $(CONFIGURATION_DIR)/say.mli\
 $(CONFIGURATION_DIR)/arguments.mli\
 $(CONFIGURATION_BYT_OBJS:.cmo=.ml)\

CONFIGURATION_CAML_GENERATED_FILES=\
 $(CONFIGURATION_DIR)/configuration.ml\
 $(CONFIGURATION_DIR)/mdl_configuration_print.ml\

$(CONFIGURATION_DIR)/configuration.ml:\
 $(CONFIG_DIR)/simport.env\

$(CONFIGURATION_DIR)/mdl_configuration_print.ml:\
 $(CONFIGURATION_DIR)/mdl_configuration.mli
	$(CAML_GEN) $(CONFIGURATION_DIR)/mdl_configuration.mli

# Directory mdl parsing

MDL_LEX_BYT_OBJS=\
 $(MDL_PARSING_DIR)/location.cmo\
 $(MDL_PARSING_DIR)/mdl_block_types_print.cmo\
 $(MDL_PARSING_DIR)/mdl_lexer.cmo\
 $(MDL_PARSING_DIR)/mdl_parse_error.cmo\
 $(MDL_PARSING_DIR)/mdl_lex_print.cmo\
 $(MDL_PARSING_DIR)/mdl_to_tokens.cmo\

MDL_LEX_CAML_FILES=\
 $(MDL_PARSING_DIR)/location.mli\
 $(MDL_PARSING_DIR)/mdl_to_tokens.mli\
 $(MDL_LEX_BYT_OBJS:.cmo=.ml)\

MDL_LEX_CAML_GENERATED_FILES=\
 $(MDL_PARSING_DIR)/mdl_lexer.ml\

MDL_PARSE_BYT_OBJS=\
 $(MDL_PARSING_DIR)/location_print.cmo\
 $(MDL_PARSING_DIR)/mdl_ast_print.cmo\
 $(MDL_PARSING_DIR)/mdl_ast_functions.cmo\
 $(MDL_PARSING_DIR)/mdl_parser.cmo\
 $(MDL_PARSING_DIR)/mdl_to_ast.cmo\
 $(MDL_PARSING_DIR)/main_gen.cmo\

MDL_PARSE_CAML_FILES=\
 $(MDL_PARSING_DIR)/location_print.mli\
 $(MDL_PARSING_DIR)/mdl_ast.mli\
 $(MDL_PARSING_DIR)/mdl_ast_functions.mli\
 $(MDL_PARSING_DIR)/mdl_parser.mli\
 $(MDL_PARSING_DIR)/mdl_to_ast.mli\
 $(MDL_PARSING_DIR)/main_gen.mli\
 $(MDL_PARSE_BYT_OBJS:.cmo=.ml)\

MDL_PARSE_CAML_GENERATED_FILES=\
 $(MDL_PARSING_DIR)/mdl_ast_print.ml\
 $(MDL_PARSING_DIR)/mdl_parser.mli\
 $(MDL_PARSING_DIR)/mdl_parser.ml\

$(MDL_PARSING_DIR)/mdl_ast_print.ml: $(MDL_PARSING_DIR)/mdl_ast.mli
	$(CAML_GEN) $(MDL_PARSING_DIR)/mdl_ast.mli

MDL_PARSING_BYT_OBJS=\
 $(MDL_LEX_BYT_OBJS)\
 $(MDL_PARSE_BYT_OBJS)\

MDL_PARSING_CAML_FILES=\
 $(MDL_LEX_CAML_FILES)\
 $(MDL_PARSE_CAML_FILES)\

MDL_PARSING_CAML_GENERATED_FILES=\
 $(LEX_CAML_GENERATED_FILES)\
 $(MDL_PARSE_CAML_GENERATED_FILES)\

# Directory XML/parsing

XML_LEX_BYT_OBJS=\
 $(XML_PARSING_DIR)/intercal.cmo\
 $(XML_PARSING_DIR)/intercal_print.cmo\
 $(XML_PARSING_DIR)/xml_basics_ast.cmo\
 $(XML_PARSING_DIR)/xml_basics_ast_print.cmo\
 $(XML_PARSING_DIR)/xml_lexer_types_print.cmo\
 $(XML_PARSING_DIR)/xml_lexer.cmo\
 $(XML_PARSING_DIR)/xml_parser_print.cmo\

# $(XML_PARSING_DIR)/xml_parse_error.cmo\
# $(XML_PARSING_DIR)/xml_to_tokens.cmo\

XML_LEX_CAML_FILES=\
 $(XML_PARSING_DIR)/intercal.mli\
 $(XML_PARSING_DIR)/xml_basics_ast.mli\
 $(XML_PARSING_DIR)/xml_lexer_types.mli\
 $(XML_LEX_BYT_OBJS:.cmo=.ml)\

# $(XML_PARSING_DIR)/xml_to_tokens.mli\

XML_LEX_CAML_GENERATED_FILES=\
 $(XML_PARSING_DIR)/intercal_print.ml\
 $(XML_PARSING_DIR)/xml_basics_ast_print.ml\
 $(XML_PARSING_DIR)/xml_lexer_types_print.ml\
 $(XML_PARSING_DIR)/xml_parser.mli\
 $(XML_PARSING_DIR)/xml_parser_print.ml\
 $(XML_PARSING_DIR)/xml_lexer.ml\

$(XML_PARSING_DIR)/intercal_print.ml:\
 $(XML_PARSING_DIR)/intercal.mli
	$(CAML_GEN) $(XML_PARSING_DIR)/intercal.mli

$(XML_PARSING_DIR)/xml_basics_ast_print.ml:\
 $(XML_PARSING_DIR)/xml_basics_ast.mli
	$(CAML_GEN) $(XML_PARSING_DIR)/xml_basics_ast.mli

$(XML_PARSING_DIR)/xml_lexer_types_print.ml:\
 $(XML_PARSING_DIR)/xml_basics_ast.mli\
 $(XML_PARSING_DIR)/xml_lexer_types.mli
	$(CAML_GEN) $(XML_PARSING_DIR)/xml_lexer_types.mli

$(XML_PARSING_DIR)/xml_parser_print.ml:\
 $(XML_PARSING_DIR)/xml_lexer_types.mli\
 $(XML_PARSING_DIR)/xml_basics_ast.mli\
 $(XML_PARSING_DIR)/xml_parser.mli
	$(CAML_GEN) $(XML_PARSING_DIR)/xml_parser.mli

XML_PARSE_BYT_OBJS=\
 $(XML_PARSING_DIR)/xml_parser_error.cmo\
 $(XML_PARSING_DIR)/xml_ast_print.cmo\
 $(XML_PARSING_DIR)/xml_parser.cmo\
 $(XML_PARSING_DIR)/xml_to_ast.cmo\

# $(XML_PARSING_DIR)/xml_to_ast.cmo\

XML_PARSE_CAML_FILES=\
 $(XML_PARSING_DIR)/xml_ast.mli\
 $(XML_PARSING_DIR)/xml_parser_error.mli\
 $(XML_PARSING_DIR)/xml_parser.mli\
 $(XML_PARSING_DIR)/xml_to_ast.mli\
 $(XML_PARSE_BYT_OBJS:.cmo=.ml)\

XML_PARSE_CAML_GENERATED_FILES=\
 $(XML_PARSING_DIR)/xml_ast_print.ml\
 $(XML_PARSING_DIR)/xml_parser.ml\

$(XML_PARSING_DIR)/xml_ast_print.ml: $(XML_PARSING_DIR)/xml_ast.mli
	$(CAML_GEN) $(XML_PARSING_DIR)/xml_ast.mli

XML_PARSING_BYT_OBJS=\
 $(XML_LEX_BYT_OBJS)\
 $(XML_PARSE_BYT_OBJS)\

XML_PARSING_CAML_FILES=\
 $(XML_LEX_CAML_FILES)\
 $(XML_PARSE_CAML_FILES)\

XML_PARSING_CAML_GENERATED_FILES=\
 $(XML_LEX_CAML_GENERATED_FILES)\
 $(XML_PARSE_CAML_GENERATED_FILES)\

# Directory dast

DAST_BYT_OBJS=\
 $(DAST_DIR)/mdl_deep_ast_print.cmo\
 $(DAST_DIR)/mdl_ast_to_deep_ast.cmo\
 $(DAST_DIR)/mdl_to_deep_ast.cmo\

DAST_CAML_FILES=\
 $(DAST_DIR)/mdl_deep_ast.mli\
 $(DAST_DIR)/mdl_ast_to_deep_ast.mli\
 $(DAST_DIR)/mdl_to_deep_ast.mli\
 $(DAST_BYT_OBJS:.cmo=.ml)\

DAST_CAML_GENERATED_FILES=\
 $(DAST_DIR)/mdl_deep_ast_print.ml\

$(DAST_DIR)/mdl_deep_ast_print.ml: $(DAST_DIR)/mdl_deep_ast.mli
	$(CAML_GEN) $(DAST_DIR)/mdl_deep_ast.mli

# Directory inheritance

INHERITANCE_BYT_OBJS=\
 $(INHERITANCE_DIR)/mdl_basics_to_explicit_ast.cmo\
 $(INHERITANCE_DIR)/mdl_interface_to_explicit_ast.cmo\
 $(INHERITANCE_DIR)/mdl_implementation_to_explicit_ast.cmo\
 $(INHERITANCE_DIR)/mdl_to_explicit_ast.cmo\
 $(INHERITANCE_DIR)/mdl_basics_explicit_ast_print.cmo\
 $(INHERITANCE_DIR)/mdl_interface_explicit_ast_print.cmo\
 $(INHERITANCE_DIR)/mdl_implementation_explicit_ast_print.cmo\
 $(INHERITANCE_DIR)/mdl_explicit_ast_print.cmo\

INHERITANCE_CAML_FILES=\
 $(INHERITANCE_DIR)/mdl_basics_explicit_ast.mli\
 $(INHERITANCE_DIR)/mdl_basics_to_explicit_ast.mli\
 $(INHERITANCE_DIR)/mdl_interface_explicit_ast.mli\
 $(INHERITANCE_DIR)/mdl_interface_to_explicit_ast.mli\
 $(INHERITANCE_DIR)/mdl_implementation_explicit_ast.mli\
 $(INHERITANCE_DIR)/mdl_implementation_to_explicit_ast.mli\
 $(INHERITANCE_DIR)/mdl_explicit_ast.mli\
 $(INHERITANCE_DIR)/mdl_to_explicit_ast.mli\
 $(INHERITANCE_BYT_OBJS:.cmo=.ml)\

INHERITANCE_CAML_GENERATED_FILES=\
 $(INHERITANCE_DIR)/mdl_basics_explicit_ast_print.ml\
 $(INHERITANCE_DIR)/mdl_interface_explicit_ast_print.ml\
 $(INHERITANCE_DIR)/mdl_implementation_explicit_ast_print.ml\
 $(INHERITANCE_DIR)/mdl_explicit_ast_print.ml\

$(INHERITANCE_DIR)/mdl_basics_explicit_ast_print.ml:\
 $(INHERITANCE_DIR)/mdl_basics_explicit_ast.mli
	$(CAML_GEN) $(INHERITANCE_DIR)/mdl_basics_explicit_ast.mli

$(INHERITANCE_DIR)/mdl_interface_explicit_ast_print.ml:\
 $(INHERITANCE_DIR)/mdl_interface_explicit_ast.mli
	$(CAML_GEN) $(INHERITANCE_DIR)/mdl_interface_explicit_ast.mli

$(INHERITANCE_DIR)/mdl_implementation_explicit_ast_print.ml:\
 $(INHERITANCE_DIR)/mdl_implementation_explicit_ast.mli
	$(CAML_GEN) $(INHERITANCE_DIR)/mdl_implementation_explicit_ast.mli

$(INHERITANCE_DIR)/mdl_explicit_ast_print.ml:\
 $(INHERITANCE_DIR)/mdl_explicit_ast.mli
	$(CAML_GEN) $(INHERITANCE_DIR)/mdl_explicit_ast.mli

# Directory split

SPLIT_BYT_OBJS=\
 $(SPLIT_DIR)/mdl_split.cmo\
 $(SPLIT_DIR)/mdl_to_split_ast.cmo\

SPLIT_CAML_FILES=\
 $(SPLIT_DIR)/mdl_split.mli\
 $(SPLIT_DIR)/mdl_to_split_ast.mli\
 $(SPLIT_BYT_OBJS:.cmo=.ml)\

SPLIT_CAML_GENERATED_FILES=\

# Directory embedded

EMBEDDED_BYT_OBJS=\
 $(EMBEDDED_DIR)/mbd_ast_pprint.cmo\
 $(EMBEDDED_DIR)/mbd_parser.cmo\
 $(EMBEDDED_DIR)/mbd_lexer.cmo\
 $(EMBEDDED_DIR)/mbd_scoping.cmo\
 $(EMBEDDED_DIR)/mbd_transl.cmo\
 $(EMBEDDED_DIR)/mbd_deep_ast_pprint.cmo\
 $(EMBEDDED_DIR)/mbd_treat.cmo\
 $(EMBEDDED_DIR)/mbd_to_target.cmo\

EMBEDDED_CAML_FILES=\
 $(EMBEDDED_DIR)/mbd_ast.mli\
 $(EMBEDDED_DIR)/mbd_ast_pprint.mli\
 $(EMBEDDED_DIR)/mbd_parser.mli\
 $(EMBEDDED_DIR)/mbd_scoping.mli\
 $(EMBEDDED_DIR)/mbd_deep_ast.mli\
 $(EMBEDDED_DIR)/mbd_transl.mli\
 $(EMBEDDED_DIR)/mbd_deep_ast_pprint.mli\
 $(EMBEDDED_DIR)/mbd_treat.mli\
 $(EMBEDDED_DIR)/mbd_to_target.mli\
 $(EMBEDDED_BYT_OBJS:.cmo=.ml)\

EMBEDDED_CAML_GENERATED_FILES=\
 $(EMBEDDED_DIR)/mbd_parser.mli\
 $(EMBEDDED_DIR)/mbd_parser.ml\
 $(EMBEDDED_DIR)/mbd_lexer.ml\

# Directory matlab

MATLAB_LEX_BYT_OBJS=\
 $(MATLAB_PARSING_DIR)/mtlb_location.cmo\
 $(MATLAB_PARSING_DIR)/mtlb_lexer.cmo\

MATLAB_LEX_CAML_FILES=\
 $(MATLAB_PARSING_DIR)/mtlb_location.mli\
 $(MATLAB_LEX_BYT_OBJS:.cmo=.ml)\

MATLAB_LEX_CAML_GENERATED_FILES=\
 $(MATLAB_PARSING_DIR)/mtlb_lexer.ml\

MATLAB_PARSE_BYT_OBJS=\
 $(MATLAB_PARSING_DIR)/ast_node_utils.cmo\
 $(MATLAB_PARSING_DIR)/mtlb_syntaxerr.cmo\
 $(MATLAB_PARSING_DIR)/mtlb_ppf.cmo\
 $(MATLAB_PARSING_DIR)/mtlb_ast_funs.cmo\
 $(MATLAB_PARSING_DIR)/mtlb_ast_to_source.cmo\
 $(MATLAB_PARSING_DIR)/lexing_print.cmo\
 $(MATLAB_PARSING_DIR)/mtlb_location_print.cmo\
 $(MATLAB_PARSING_DIR)/ast_node_print.cmo\
 $(MATLAB_PARSING_DIR)/mtlb_ast_print.cmo\
 $(MATLAB_PARSING_DIR)/mtlb_parser.cmo\
 $(MATLAB_PARSING_DIR)/mtlb_to_ast.cmo\

MATLAB_PARSE_CAML_FILES=\
 $(MATLAB_PARSING_DIR)/ast_node.mli\
 $(MATLAB_PARSING_DIR)/ast_node_utils.mli\
 $(MATLAB_PARSING_DIR)/mtlb_ast.mli\
 $(MATLAB_PARSING_DIR)/mtlb_ppf.mli\
 $(MATLAB_PARSING_DIR)/mtlb_ast_to_source.mli\
 $(MATLAB_PARSING_DIR)/mtlb_syntaxerr.mli\
 $(MATLAB_PARSING_DIR)/mtlb_parser.mli\
 $(MATLAB_PARSING_DIR)/mtlb_to_ast.mli\
 $(MATLAB_PARSE_BYT_OBJS:.cmo=.ml)\

MATLAB_PARSE_CAML_GENERATED_FILES=\
 $(MATLAB_PARSING_DIR)/mtlb_location_print.ml\
 $(MATLAB_PARSING_DIR)/ast_node_print.ml\
 $(MATLAB_PARSING_DIR)/mtlb_ast_print.ml\
 $(MATLAB_PARSING_DIR)/mtlb_parser.mli\
 $(MATLAB_PARSING_DIR)/mtlb_parser.ml\

$(MATLAB_PARSING_DIR)/mtlb_location_print.ml:\
  $(MATLAB_PARSING_DIR)/mtlb_location.mli
	$(CAML_GEN) $(MATLAB_PARSING_DIR)/mtlb_location.mli

$(MATLAB_PARSING_DIR)/ast_node_print.ml: $(MATLAB_PARSING_DIR)/ast_node.mli
	$(CAML_GEN) $(MATLAB_PARSING_DIR)/ast_node.mli

$(MATLAB_PARSING_DIR)/mtlb_ast_print.ml: $(MATLAB_PARSING_DIR)/mtlb_ast.mli
	$(CAML_GEN) $(MATLAB_PARSING_DIR)/mtlb_ast.mli

MATLAB_TRANSLATING_BYT_OBJS=\
 $(MATLAB_TRANSLATING_DIR)/m_transl_to_nsp.cmo\
 $(MATLAB_TRANSLATING_DIR)/m_transl_to_scicoslab.cmo\
 $(MATLAB_TRANSLATING_DIR)/m_transl_to_octave.cmo\
 $(MATLAB_TRANSLATING_DIR)/m_transl_to_matlab.cmo\
 $(MATLAB_TRANSLATING_DIR)/m_transl_to_hypermath.cmo\
 $(MATLAB_TRANSLATING_DIR)/m_to_nsp.cmo\
 $(MATLAB_TRANSLATING_DIR)/m_to_scicoslab.cmo\
 $(MATLAB_TRANSLATING_DIR)/m_to_octave.cmo\
 $(MATLAB_TRANSLATING_DIR)/m_to_matlab.cmo\
 $(MATLAB_TRANSLATING_DIR)/m_to_hypermath.cmo\
 $(MATLAB_TRANSLATING_DIR)/m_to_target.cmo\

MATLAB_TRANSLATING_CAML_FILES=\
 $(MATLAB_TRANSLATING_DIR)/m_transl_to_nsp.mli\
 $(MATLAB_TRANSLATING_DIR)/m_transl_to_scicoslab.mli\
 $(MATLAB_TRANSLATING_DIR)/m_transl_to_octave.mli\
 $(MATLAB_TRANSLATING_DIR)/m_transl_to_matlab.mli\
 $(MATLAB_TRANSLATING_DIR)/m_transl_to_hypermath.mli\
 $(MATLAB_TRANSLATING_DIR)/m_to_nsp.mli\
 $(MATLAB_TRANSLATING_DIR)/m_to_scicoslab.mli\
 $(MATLAB_TRANSLATING_DIR)/m_to_octave.mli\
 $(MATLAB_TRANSLATING_DIR)/m_to_matlab.mli\
 $(MATLAB_TRANSLATING_DIR)/m_to_hypermath.mli\
 $(MATLAB_TRANSLATING_DIR)/m_to_target.mli\
 $(MATLAB_TRANSLATING_BYT_OBJS:.cmo=.ml)\

MATLAB_TRANSLATING_CAML_GENERATED_FILES=\

MATLAB_BYT_OBJS=\
 $(MATLAB_LEX_BYT_OBJS)\
 $(MATLAB_PARSE_BYT_OBJS)\
 $(MATLAB_TRANSLATING_BYT_OBJS)\

MATLAB_CAML_FILES=\
 $(MATLAB_LEX_CAML_FILES)\
 $(MATLAB_PARSE_CAML_FILES)\
 $(MATLAB_TRANSLATING_CAML_FILES)\

MATLAB_CAML_GENERATED_FILES=\
 $(MATLAB_LEX_CAML_GENERATED_FILES)\
 $(MATLAB_PARSE_CAML_GENERATED_FILES)\
 $(MATLAB_TRANSLATING_CAML_GENERATED_FILES)\

# Directory translation

TRANSLATION_BYT_OBJS=\
 $(TRANSLATION_DIR)/concat_list.cmo\
 $(TRANSLATION_DIR)/genr_utils.cmo\
 $(TRANSLATION_DIR)/genr_block.cmo\
 $(TRANSLATION_DIR)/mdl_translation.cmo\
 $(TRANSLATION_DIR)/model_to_code.cmo\
 $(TRANSLATION_DIR)/mdl_to_code.cmo\
 $(TRANSLATION_DIR)/code_to_host.cmo\
 $(TRANSLATION_DIR)/nsp_specific_transl.cmo\
 $(TRANSLATION_DIR)/scicoslab_specific_transl.cmo\
 $(TRANSLATION_DIR)/hypermath_specific_transl.cmo\
 $(TRANSLATION_DIR)/code_to_scicoslab.cmo\
 $(TRANSLATION_DIR)/code_to_nsp.cmo\
 $(TRANSLATION_DIR)/code_to_hypermath.cmo\
 $(TRANSLATION_DIR)/code_to_target.cmo\

TRANSLATION_CAML_FILES=\
 $(TRANSLATION_DIR)/concat_list.mli\
 $(TRANSLATION_DIR)/genr_utils.mli\
 $(TRANSLATION_DIR)/genr_block.mli\
 $(TRANSLATION_DIR)/mdl_translation.mli\
 $(TRANSLATION_DIR)/model_to_code.mli\
 $(TRANSLATION_DIR)/mdl_to_code.mli\
 $(TRANSLATION_DIR)/code_to_host_spec.mli\
 $(TRANSLATION_DIR)/nsp_specific_transl.mli\
 $(TRANSLATION_DIR)/scicoslab_specific_transl.mli\
 $(TRANSLATION_DIR)/hypermath_specific_transl.mli\
 $(TRANSLATION_DIR)/code_to_scicoslab.mli\
 $(TRANSLATION_DIR)/code_to_nsp.mli\
 $(TRANSLATION_DIR)/code_to_hypermath.mli\
 $(TRANSLATION_DIR)/code_to_target.mli\
 $(TRANSLATION_BYT_OBJS:.cmo=.ml)\

TRANSLATION_CAML_GENERATED_FILES=\

# Directory genr

GENR_BLOCK_BYT_OBJS=\
 $(GENR_BLOCK_DIR)/genr_utilities.cmo\
 $(GENR_BLOCK_DIR)/genr_not_yet_translated.cmo\
 $(GENR_BLOCK_DIR)/genr_aliases.cmo\
 $(GENR_BLOCK_DIR)/genr_abs.cmo\
 $(GENR_BLOCK_DIR)/genr_backlash.cmo\
 $(GENR_BLOCK_DIR)/genr_band_limited_white_noise.cmo\
 $(GENR_BLOCK_DIR)/genr_compare_to_constant.cmo\
 $(GENR_BLOCK_DIR)/genr_compare_to_zero.cmo\
 $(GENR_BLOCK_DIR)/genr_data_type_conversion.cmo\
 $(GENR_BLOCK_DIR)/genr_digital_clock.cmo\
 $(GENR_BLOCK_DIR)/genr_discrete_pulse_generator.cmo\
 $(GENR_BLOCK_DIR)/genr_discrete_transfer_fcn.cmo\
 $(GENR_BLOCK_DIR)/genr_discrete_filter.cmo\
 $(GENR_BLOCK_DIR)/genr_discrete_state_space.cmo\
 $(GENR_BLOCK_DIR)/genr_dot_product.cmo\
 $(GENR_BLOCK_DIR)/genr_elementary_math.cmo\
 $(GENR_BLOCK_DIR)/genr_celsiustofahrenheit.cmo\
 $(GENR_BLOCK_DIR)/genr_fahrenheittocelsius.cmo\
 $(GENR_BLOCK_DIR)/genr_fcn.cmo\
 $(GENR_BLOCK_DIR)/genr_from_workspace.cmo\
 $(GENR_BLOCK_DIR)/genr_integrator.cmo\
 $(GENR_BLOCK_DIR)/genr_logic.cmo\
 $(GENR_BLOCK_DIR)/genr_lookup.cmo\
 $(GENR_BLOCK_DIR)/genr_lookup2d.cmo\
 $(GENR_BLOCK_DIR)/genr_math.cmo\
 $(GENR_BLOCK_DIR)/genr_merge.cmo\
 $(GENR_BLOCK_DIR)/genr_min_max.cmo\
 $(GENR_BLOCK_DIR)/genr_mport_switch.cmo\
 $(GENR_BLOCK_DIR)/genr_quantizer.cmo\
 $(GENR_BLOCK_DIR)/genr_random_number.cmo\
 $(GENR_BLOCK_DIR)/genr_uniform_random_number.cmo\
 $(GENR_BLOCK_DIR)/genr_relational_operator.cmo\
 $(GENR_BLOCK_DIR)/genr_repeating_table.cmo\
 $(GENR_BLOCK_DIR)/genr_repeating_sequence_interpolated.cmo\
 $(GENR_BLOCK_DIR)/genr_saturate.cmo\
 $(GENR_BLOCK_DIR)/genr_selector.cmo\
 $(GENR_BLOCK_DIR)/genr_signal_generator.cmo\
 $(GENR_BLOCK_DIR)/genr_sin.cmo\
 $(GENR_BLOCK_DIR)/genr_scope.cmo\
 $(GENR_BLOCK_DIR)/genr_stop.cmo\
 $(GENR_BLOCK_DIR)/genr_signum.cmo\
 $(GENR_BLOCK_DIR)/genr_unit_delay.cmo\
 $(GENR_BLOCK_DIR)/genr_switch.cmo\
 $(GENR_BLOCK_DIR)/genr_to_workspace.cmo\
 $(GENR_BLOCK_DIR)/genr_trigonometry.cmo\
 $(GENR_BLOCK_DIR)/genr_xy_scope.cmo\
 $(GENR_BLOCK_DIR)/genr_zero_order_hold.cmo\

GENR_BLOCK_CAML_FILES=\
 $(GENR_BLOCK_DIR)/genr_abs.mli\
 $(GENR_BLOCK_BYT_OBJS:.cmo=.ml)\

GENR_BLOCK_CAML_GENERATED_FILES=\

# Directory compiler

COMPILER_BYT_OBJS=\
 $(COMPILER_DIR)/mdl_compile.cmo\

COMPILER_CAML_FILES=\
 $(COMPILER_DIR)/mdl_compile.mli\
 $(COMPILER_BYT_OBJS:.cmo=.ml)\

COMPILER_CAML_GENERATED_FILES=\

# Directory driver

DRIVER_BYT_OBJS=\
 $(DRIVER_DIR)/driver.cmo\

DRIVER_CAML_FILES=\
 $(DRIVER_BYT_OBJS:.cmo=.ml)\

DRIVER_CAML_GENERATED_FILES=\

# Directory mdl

MDL_BYT_OBJS=\
 $(DERIVE_BYT_OBJS)\
 $(BASICS_BYT_OBJS)\
 $(CONFIGURATION_BYT_OBJS)\
 $(MATLAB_BYT_OBJS)\
 $(MDL_PARSING_BYT_OBJS)\
 $(XML_PARSING_BYT_OBJS)\
 $(DAST_BYT_OBJS)\
 $(INHERITANCE_BYT_OBJS)\
 $(SPLIT_BYT_OBJS)\
 $(EMBEDDED_BYT_OBJS)\
 $(TRANSLATION_BYT_OBJS)\
 $(GENR_BLOCK_BYT_OBJS)\
 $(COMPILER_BYT_OBJS)\
 $(DRIVER_BYT_OBJS)\

MDL_CAML_FILES=\
 $(DERIVE_CAML_FILES)\
 $(BASICS_CAML_FILES)\
 $(CONFIGURATION_CAML_FILES)\
 $(MATLAB_CAML_FILES)\
 $(MDL_PARSING_CAML_FILES)\
 $(XML_PARSING_CAML_FILES)\
 $(DAST_CAML_FILES)\
 $(INHERITANCE_CAML_FILES)\
 $(SPLIT_CAML_FILES)\
 $(EMBEDDED_CAML_FILES)\
 $(TRANSLATION_CAML_FILES)\
 $(GENR_BLOCK_CAML_FILES)\
 $(COMPILER_CAML_FILES)\
 $(DRIVER_CAML_FILES)\

MDL_CAML_GENERATED_FILES=\
 $(DERIVE_CAML_GENERATED_FILES)\
 $(BASICS_CAML_GENERATED_FILES)\
 $(CONFIGURATION_CAML_GENERATED_FILES)\
 $(MATLAB_CAML_GENERATED_FILES)\
 $(MDL_PARSING_CAML_GENERATED_FILES)\
 $(XML_PARSING_CAML_GENERATED_FILES)\
 $(DAST_CAML_GENERATED_FILES)\
 $(INHERITANCE_CAML_GENERATED_FILES)\
 $(SPLIT_CAML_GENERATED_FILES)\
 $(EMBEDDED_CAML_GENERATED_FILES)\
 $(TRANSLATION_CAML_GENERATED_FILES)\
 $(GENR_BLOCK_CAML_GENERATED_FILES)\
 $(COMPILER_CAML_GENERATED_FILES)\
 $(DRIVER_CAML_GENERATED_FILES)\

MDL_FILES_TO_BANNERIZE=\
 $(DERIVE_CAML_FILES)\
 $(BASICS_CAML_FILES)\
 $(CONFIGURATION_CAML_FILES)\
 $(MDL_PARSING_CAML_FILES)\
 $(XML_PARSING_CAML_FILES)\
 $(DAST_CAML_FILES)\
 $(INHERITANCE_CAML_FILES)\
 $(SPLIT_CAML_FILES)\
 $(EMBEDDED_CAML_FILES)\
 $(TRANSLATION_CAML_FILES)\
 $(GENR_BLOCK_CAML_FILES)\
 $(COMPILER_CAML_FILES)\
 $(DRIVER_CAML_FILES)\

MATLAB_FILES_TO_BANNERIZE=\
  $(MATLAB_CAML_FILES)\

$(CONFIG_DIR)/banner: $(CONFIG_DIR)/banner.in
	$(HTMLC) -f $< -o $@

$(MATLAB_DIR)/banner: $(MATLAB_DIR)/banner.in
	$(HTMLC) -f $< -o $@

############################################################
#
# The following is just a template to inspire new make files
# using the above technology ...
#
# To get the working template remove the string "## " at each
# beginning of line.
############################################################

## # $Id$
## 
## MAIN_DIR=..
## 
## include $(MAIN_DIR)/config/Config.mk
## include $(MAIN_DIR)/Objs.mk
## 
## #CAMLBYTCONFIG=-annot -w A -warn-error Ae -g $(CAMLBYTINCLUDES)
## #CAMLBINCONFIG=-w A -warn-error Ae $(CAMLBININCLUDES)\
## # -unsafe -noassert -inline 10000
## 
## CAML_SOURCES=\
##  mdl_compile.mli mdl_compile.ml
## 
## CAML_FILES=$(CAML_SOURCES)
## 
## CAML_FILES=$(CAMLFILES:.ml=.cmo)
## BIN_OBJS=$(BYT_OBJS:.cmo=.cmx)
## 
## OTHER_BYT_OBJS=\
##  $(BASICS_BYT_OBJS) $(CONF_BYT_OBJS)\
##  $(LEX_BYT_OBJS) $(PARSE_BYT_OBJS)\
##  $(DAST_BYT_OBJS) $(INHERITANCE_BYT_OBJS)\
##  $(SPLIT_BYT_OBJS) $(TRANSLATION_BYT_OBJS)\
##  $(GENR_BLOCK_BYT_OBJS)\
##  $(COMPILER_BYT_OBJS) $(DRIVER_BYT_OBJS)
## 
## OTHER_BIN_OBJS=$(OTHER_BYT_OBJS:.cmo=.cmx)
## 
## LINK_BYT_OBJS=$(OTHER_BYT_OBJS) $(BYT_OBJS)
## LINK_BIN_OBJS=$(LINK_BYT_OBJS:.cmo=.cmx)
## 
## EXE=mdl_compile
## 
## SUB_DIRS=test
## 
## default: $(EXE)
## 
## all: byt bin default
## 
## byt: $(EXE).byt
## 
## $(EXE).byt: $(BYT_OBJS)
## 	$(CAMLC_BYT) -o $(EXE).byt $(LINK_BYT_OBJS)
## 
## bin: $(EXE).bin
## 
## $(EXE).bin: $(BIN_OBJS)
## 	$(CAMLC_BIN) -o $(EXE).bin $(LINK_BIN_OBJS)
## 
## $(EXE): $(EXE).bin
## 	$(CPC) $(EXE).bin $(EXE)
## 
## test:: $(MDL_FILES)
## 	@for i in `cat $(MDL_FILES)`; do \
## 	  echo "--> Test explicit \`\`$$i''" && \
## 	  ./$(EXE) -I $(TEST_DATA_DIR) $(TEST_DATA_DIR)/$$i > $$i.output; \
## 	  IER=$$? && \
## 	  if test $$IER -ne 0; then exit $$IER; fi && \
## 	  echo "<-- Test explicit \`\`$$i'' passed"; \
## 	done
## 
## clean::
## 	$(RM) $(EXE) $(EXE).b* *.output
## 	$(RM) explicit/*.output
## 
## include $(MAIN_DIR)/config/Caml.mk
